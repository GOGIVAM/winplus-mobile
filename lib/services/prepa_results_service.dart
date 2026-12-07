import 'package:dio/dio.dart';

import '../l10n/l10n.dart';
import 'api_client.dart';
import 'session_exam.dart';

/// Prépa, lot 3 étape 11 (comme le site : /api/institution/prepa-results et
/// /api/prepa-results/public) : progression des candidats vers l'objectif
/// (moyenne aux concours blancs publiés comparée à la barre d'admissibilité),
/// résultats réels saisis par l'établissement et taux de réussite, publié
/// seulement si l'établissement le choisit et à partir de 5 présents.

class PrepaResultsException implements Exception {
  final String message;
  const PrepaResultsException(this.message);
  @override
  String toString() => message;
}

double? _d(Object? v) => (v as num?)?.toDouble();
int? _i(Object? v) => (v as num?)?.toInt();
List<Map<String, dynamic>> _maps(Object? v) =>
    v is List ? v.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList() : const [];
Map<String, dynamic>? _map(Object? v) => v is Map ? Map<String, dynamic>.from(v) : null;

/// Résultats réels possibles (codes du serveur).
const realOutcomes = ['admis', 'echoue', 'absent'];

class ProgressPoint {
  final String title;
  final double? average;
  const ProgressPoint(this.title, this.average);
}

class PrepaProgress {
  final List<ProgressPoint> points;
  final double? last;
  final double? trend;
  final double? target;
  final double? gap;
  const PrepaProgress({this.points = const [], this.last, this.trend, this.target, this.gap});

  factory PrepaProgress.fromJson(Map<String, dynamic>? j) => j == null
      ? const PrepaProgress()
      : PrepaProgress(
          points: [for (final p in _maps(j['points'])) ProgressPoint(p['title']?.toString() ?? '', _d(p['average']))],
          last: _d(j['last']),
          trend: _d(j['trend']),
          target: _d(j['target']),
          gap: _d(j['gap']),
        );
}

class RealResult {
  final String outcome;
  final String? mention;
  final int year;
  const RealResult(this.outcome, this.mention, this.year);

  static RealResult? fromJson(Map<String, dynamic>? j) =>
      j == null ? null : RealResult(j['outcome']?.toString() ?? '', j['mention'] as String?, _i(j['year']) ?? 0);
}

class ResultsCandidate {
  final int studentId;
  final String name;
  final PrepaProgress progress;
  final RealResult? result;
  const ResultsCandidate(this.studentId, this.name, this.progress, this.result);
}

class ResultsSession {
  final int id;
  final String name;
  final SessionExam? exam;
  final int year;
  final List<ResultsCandidate> candidates;
  const ResultsSession({required this.id, required this.name, this.exam, required this.year, this.candidates = const []});

  factory ResultsSession.fromJson(Map<String, dynamic> j) => ResultsSession(
        id: _i(j['id']) ?? 0,
        name: j['name'] as String? ?? '',
        exam: SessionExam.fromJson(_map(j['exam'])),
        year: _i(j['year']) ?? 0,
        candidates: [
          for (final c in _maps(j['candidates']))
            ResultsCandidate(_i(c['studentId']) ?? 0, c['name'] as String? ?? '', PrepaProgress.fromJson(_map(c['progress'])),
                RealResult.fromJson(_map(c['result'])))
        ],
      );
}

class RateLine {
  final String examLabel;
  final int year;
  final int admitted;
  final int absent;
  final int presented;
  final int? rate;
  final bool publishable;
  const RateLine(
      {required this.examLabel,
      required this.year,
      this.admitted = 0,
      this.absent = 0,
      this.presented = 0,
      this.rate,
      this.publishable = false});

  factory RateLine.fromJson(Map<String, dynamic> j) => RateLine(
        examLabel: j['examLabel'] as String? ?? '',
        year: _i(j['year']) ?? 0,
        admitted: _i(j['admitted']) ?? 0,
        absent: _i(j['absent']) ?? 0,
        presented: _i(j['presented']) ?? 0,
        rate: _i(j['rate']),
        publishable: j['publishable'] == true,
      );
}

class ResultsOverview {
  final List<ResultsSession> sessions;
  final bool publishSuccessRate;
  final int minPresented;
  final List<RateLine> rates;
  const ResultsOverview({this.sessions = const [], this.publishSuccessRate = false, this.minPresented = 5, this.rates = const []});
}

class MyPrepaProgress {
  final int groupId;
  final String groupName;
  final SessionExam? exam;
  final PrepaProgress progress;
  final RealResult? result;
  const MyPrepaProgress(this.groupId, this.groupName, this.exam, this.progress, this.result);
}

class PublicRate {
  final String institutionName;
  final String? city;
  final String examLabel;
  final int year;
  final int admitted;
  final int presented;
  final int rate;
  const PublicRate(this.institutionName, this.city, this.examLabel, this.year, this.admitted, this.presented, this.rate);
}

class PrepaResultsService {
  PrepaResultsService._();
  static final PrepaResultsService instance = PrepaResultsService._();
  final _api = ApiClient.instance;

  static Object? _data(Object? body) => body is Map && body.containsKey('data') ? body['data'] : body;

  static PrepaResultsException _error(Object e) {
    if (e is PrepaResultsException) return e;
    if (e is DioException) {
      final body = e.response?.data;
      final text = body is Map ? (body['error'] ?? body['message']) : null;
      if (text is String && text.trim().isNotEmpty) return PrepaResultsException(text.trim());
    }
    return PrepaResultsException(L10n.current.commonLoadError);
  }

  Future<T> _guard<T>(Future<T> Function() f) async {
    try {
      return await f();
    } catch (e) {
      throw _error(e);
    }
  }

  Future<ResultsOverview> overview() => _guard(() async {
        final res = await _api.dio.get('/institution/prepa-results');
        final d = _map(_data(res.data)) ?? const <String, dynamic>{};
        return ResultsOverview(
          sessions: [for (final s in _maps(d['sessions'])) ResultsSession.fromJson(s)],
          publishSuccessRate: d['publishSuccessRate'] == true,
          minPresented: _i(d['minPresented']) ?? 5,
          rates: [for (final r in _maps(d['rates'])) RateLine.fromJson(r)],
        );
      });

  /// Résultats réels d'une session : outcome null efface le résultat.
  Future<void> setResults(int groupId, List<({int studentId, String? outcome, String? mention})> results) =>
      _guard(() => _api.dio.put('/institution/prepa-results/$groupId/results', data: {
            'results': [
              for (final r in results) {'studentId': r.studentId, 'outcome': r.outcome, 'mention': r.mention}
            ],
          }));

  Future<void> setPublish(bool on) =>
      _guard(() => _api.dio.put('/institution/prepa-results/settings', data: {'publishSuccessRate': on}));

  /// Progression du candidat, ou de l'enfant d'un parent ([childId]).
  Future<List<MyPrepaProgress>> progress({int? childId}) => _guard(() async {
        final res = await _api.dio.get('/institution/prepa-results/progress',
            queryParameters: childId != null ? {'childId': childId} : null);
        return [
          for (final j in _maps(_data(res.data)))
            MyPrepaProgress(_i(j['groupId']) ?? 0, j['groupName'] as String? ?? '', SessionExam.fromJson(_map(j['exam'])),
                PrepaProgress.fromJson(_map(j['progress'])), RealResult.fromJson(_map(j['result'])))
        ];
      });

  /// Taux publiés des prépas d'un concours (même slug que les pages concours).
  Future<List<PublicRate>> publicByConcours(String slug) => _guard(() async {
        final res = await _api.dio.get('/prepa-results/public', queryParameters: {'concours': slug});
        return [
          for (final j in _maps(_data(res.data)))
            PublicRate(j['institutionName'] as String? ?? '', j['city'] as String?, j['examLabel'] as String? ?? '',
                _i(j['year']) ?? 0, _i(j['admitted']) ?? 0, _i(j['presented']) ?? 0, _i(j['rate']) ?? 0)
        ];
      });
}
