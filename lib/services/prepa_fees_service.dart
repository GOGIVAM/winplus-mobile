import 'package:dio/dio.dart';

import '../l10n/l10n.dart';
import 'api_client.dart';

/// Prépa, lot 3 étape 12 (comme le site : /api/institution/prepa-fees) : frais
/// de session en une ou plusieurs tranches datées. Le candidat ou un parent
/// relié paie en Mobile Money dans WinPlus (crédité au portefeuille de
/// l'établissement, sans commission) ; l'établissement note les paiements
/// reçus hors ligne, rembourse un paiement en ligne et retire les frais
/// encaissés en ligne (seuls ces frais peuvent sortir de son portefeuille).

class PrepaFeesException implements Exception {
  final String message;
  const PrepaFeesException(this.message);
  @override
  String toString() => message;
}

double _d(Object? v) => (v as num?)?.toDouble() ?? 0;
int? _i(Object? v) => (v as num?)?.toInt();
DateTime? _dt(Object? v) => v is String ? DateTime.tryParse(v) : null;
List<Map<String, dynamic>> _maps(Object? v) =>
    v is List ? v.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList() : const [];
Map<String, dynamic>? _map(Object? v) => v is Map ? Map<String, dynamic>.from(v) : null;

/// Modes de paiement hors ligne (codes du serveur).
const offlineMethods = ['cash', 'momo_direct', 'other'];

/// Numéro camerounais : 9 chiffres commençant par 6, préfixe 237 accepté.
String momoDigits(String raw) {
  final d = raw.replaceAll(RegExp(r'\D'), '');
  return d.length == 12 && d.startsWith('237') ? d.substring(3) : d;
}

bool isMomo(String raw) => RegExp(r'^6\d{8}$').hasMatch(momoDigits(raw));

class FeeTranche {
  final int id;
  final String label;
  final double amount;
  final DateTime? dueDate;
  final double covered;
  final bool paid;
  final bool late;
  const FeeTranche(this.id, this.label, this.amount, this.dueDate,
      {this.covered = 0, this.paid = false, this.late = false});

  factory FeeTranche.fromJson(Map<String, dynamic> j) => FeeTranche(
      _i(j['id']) ?? 0, j['label'] as String? ?? '', _d(j['amountXaf']), _dt(j['dueDate']),
      covered: _d(j['coveredXaf']), paid: j['paid'] == true, late: j['late'] == true);

  /// Reste dû sur la tranche.
  double get left => amount - covered;
}

class FeeStatus {
  final double total, paid, remaining, overdue;
  final List<FeeTranche> tranches;
  final FeeTranche? next;
  const FeeStatus({this.total = 0, this.paid = 0, this.remaining = 0, this.overdue = 0, this.tranches = const [], this.next});

  factory FeeStatus.fromJson(Map<String, dynamic>? j) => j == null
      ? const FeeStatus()
      : FeeStatus(
          total: _d(j['totalXaf']),
          paid: _d(j['paidXaf']),
          remaining: _d(j['remainingXaf']),
          overdue: _d(j['overdueXaf']),
          tranches: [for (final t in _maps(j['tranches'])) FeeTranche.fromJson(t)],
          next: _map(j['next']) == null ? null : FeeTranche.fromJson(_map(j['next'])!),
        );
}

class FeePayment {
  final String id;
  final double amount;
  final String method;
  final String status;
  final String? note;
  final DateTime? paidAt;
  final bool byParent;
  final String? refundStatus;
  const FeePayment(this.id, this.amount, this.method, this.status,
      {this.note, this.paidAt, this.byParent = false, this.refundStatus});

  factory FeePayment.fromJson(Map<String, dynamic> j) => FeePayment(
      j['id']?.toString() ?? '', _d(j['amountXaf']), j['method'] as String? ?? '', j['status'] as String? ?? '',
      note: j['note'] as String?, paidAt: _dt(j['paidAt']), byParent: j['byParent'] == true,
      refundStatus: j['refundStatus'] as String?);

  bool get online => method == 'online';
  bool get refundFailed => status == 'refunded' && (refundStatus == 'failed' || refundStatus == 'cancelled');
  bool get refundable => online && (status == 'paid' || refundFailed);
}

class FeeCandidate {
  final int studentId;
  final String name;
  final FeeStatus status;
  final double pending;
  final List<FeePayment> payments;
  const FeeCandidate(this.studentId, this.name, this.status, this.pending, this.payments);

  double get payable => (status.remaining - pending).clamp(0, double.infinity).toDouble();
}

class FeeSession {
  final int id;
  final String name;
  final List<FeeTranche> installments;
  final double expected, collected;
  final int lateCandidates;
  final List<FeeCandidate> candidates;
  const FeeSession(
      {required this.id,
      required this.name,
      this.installments = const [],
      this.expected = 0,
      this.collected = 0,
      this.lateCandidates = 0,
      this.candidates = const []});

  factory FeeSession.fromJson(Map<String, dynamic> j) {
    final totals = _map(j['totals']) ?? const <String, dynamic>{};
    return FeeSession(
      id: _i(j['id']) ?? 0,
      name: j['name'] as String? ?? '',
      installments: [for (final t in _maps(j['installments'])) FeeTranche.fromJson(t)],
      expected: _d(totals['expectedXaf']),
      collected: _d(totals['paidXaf']),
      lateCandidates: _i(totals['lateCandidates']) ?? 0,
      candidates: [
        for (final c in _maps(j['candidates']))
          FeeCandidate(_i(c['studentId']) ?? 0, c['name'] as String? ?? '', FeeStatus.fromJson(_map(c['status'])),
              _d(c['pendingXaf']), [for (final p in _maps(c['payments'])) FeePayment.fromJson(p)])
      ],
    );
  }

  double get perCandidate => installments.fold(0, (a, t) => a + t.amount);
}

class FeePayout {
  final String kind;
  final double amount;
  final DateTime? createdAt;
  final String status;
  final String operator;
  final String phone;
  const FeePayout(this.kind, this.amount, this.createdAt, this.status, this.operator, this.phone);
}

class FeesOverview {
  final List<FeeSession> sessions;
  final double withdrawable, walletAvailable, minimumPayout;
  final List<FeePayout> payouts;
  const FeesOverview(
      {this.sessions = const [], this.withdrawable = 0, this.walletAvailable = 0, this.minimumPayout = 500, this.payouts = const []});
}

class MyFees {
  final String groupId;
  final String groupName;
  final String? institutionName;
  final FeeStatus status;
  final double pending;
  final double minimumOnline;
  const MyFees(this.groupId, this.groupName, this.institutionName, this.status, this.pending, this.minimumOnline);

  double get payable => (status.remaining - pending).clamp(0, double.infinity).toDouble();
}

class PrepaFeesService {
  PrepaFeesService._();
  static final PrepaFeesService instance = PrepaFeesService._();
  final _api = ApiClient.instance;

  static Object? _data(Object? body) => body is Map && body.containsKey('data') ? body['data'] : body;

  static PrepaFeesException _error(Object e) {
    if (e is PrepaFeesException) return e;
    if (e is DioException) {
      final body = e.response?.data;
      final text = body is Map ? (body['error'] ?? body['message']) : null;
      if (text is String && text.trim().isNotEmpty) return PrepaFeesException(text.trim());
    }
    return PrepaFeesException(L10n.current.commonLoadError);
  }

  Future<T> _guard<T>(Future<T> Function() f) async {
    try {
      return await f();
    } catch (e) {
      throw _error(e);
    }
  }

  Future<FeesOverview> overview() => _guard(() async {
        final res = await _api.dio.get('/institution/prepa-fees');
        final d = _map(_data(res.data)) ?? const <String, dynamic>{};
        return FeesOverview(
          sessions: [for (final s in _maps(d['sessions'])) FeeSession.fromJson(s)],
          withdrawable: _d(d['withdrawableXaf']),
          walletAvailable: _d(d['walletAvailableXaf']),
          minimumPayout: (d['minimumPayoutXaf'] as num?)?.toDouble() ?? 500,
          payouts: [
            for (final p in _maps(d['payouts']))
              FeePayout(p['kind'] as String? ?? 'payout', _d(p['amountXaf']), _dt(p['createdAt']), p['status'] as String? ?? '',
                  p['operator'] as String? ?? '', p['phone'] as String? ?? '')
          ],
        );
      });

  /// Tranches d'une session ; liste vide = plus de frais (refusé s'il y a des paiements).
  Future<void> setSchedule(int groupId, List<({String label, int amount, DateTime dueDate})> tranches) =>
      _guard(() => _api.dio.put('/institution/prepa-fees/$groupId/schedule', data: {
            'installments': [
              for (final t in tranches)
                {
                  'label': t.label,
                  'amountXaf': t.amount,
                  'dueDate': '${t.dueDate.year.toString().padLeft(4, '0')}-${t.dueDate.month.toString().padLeft(2, '0')}-${t.dueDate.day.toString().padLeft(2, '0')}',
                }
            ],
          }));

  Future<void> recordOffline(int groupId, {required int studentId, required int amount, required String method, String? note}) =>
      _guard(() => _api.dio.post('/institution/prepa-fees/$groupId/payments',
          data: {'studentId': studentId, 'amountXaf': amount, 'method': method, 'note': note}));

  Future<void> removeOffline(String paymentId) => _guard(() => _api.dio.delete('/institution/prepa-fees/payments/$paymentId'));

  Future<void> refund(String paymentId, String reason) =>
      _guard(() => _api.dio.post('/institution/prepa-fees/payments/$paymentId/refund', data: {'reason': reason}));

  Future<void> payout({required String operator, required String phone, required int amount}) =>
      _guard(() => _api.dio.post('/institution/prepa-fees/payout', data: {
            'operator': operator,
            'phone': phone,
            'amountXaf': amount,
            'clientRequestId': 'pfee-${DateTime.now().millisecondsSinceEpoch}',
          }));

  /// Frais du candidat, ou de l'enfant d'un parent ([childId]).
  Future<List<MyFees>> mine({int? childId}) => _guard(() async {
        final res = await _api.dio.get('/institution/prepa-fees/mine', queryParameters: childId != null ? {'childId': childId} : null);
        return [
          for (final j in _maps(_data(res.data)))
            MyFees(j['groupId']?.toString() ?? '', j['groupName'] as String? ?? '', j['institutionName'] as String?,
                FeeStatus.fromJson(_map(j['status'])), _d(j['pendingXaf']), (j['minimumOnlineXaf'] as num?)?.toDouble() ?? 100)
        ];
      });

  /// Paiement Mobile Money par le candidat, ou par un parent pour [childId].
  Future<void> pay({required String groupId, int? childId, required int amount, required String phone}) =>
      _guard(() => _api.dio.post('/institution/prepa-fees/pay', data: {
            'groupId': groupId,
            if (childId != null) 'childId': '$childId',
            'amountXaf': amount,
            'phone': phone,
          }));
}
