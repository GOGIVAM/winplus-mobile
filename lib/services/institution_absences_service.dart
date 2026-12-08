import 'package:dio/dio.dart';

import '../l10n/l10n.dart';
import 'api_client.dart';

int _int(Object? v) => (v as num?)?.toInt() ?? 0;
String? _strN(Object? v) {
  final s = v?.toString();
  return s == null || s.isEmpty ? null : s;
}

DateTime? _date(Object? v) => v == null ? null : DateTime.tryParse(v.toString())?.toLocal();

/// Refus lisible du serveur (classe introuvable, séance introuvable…).
class InstitutionAbsencesException implements Exception {
  final String message;
  const InstitutionAbsencesException(this.message);
  @override
  String toString() => message;
}

/// Totaux d'un élève sur la période (registre de l'établissement).
class AbsenceTotals {
  final int studentId;
  final String name;
  final int present;
  final int late;
  final int absences;
  final int justified;
  final int unjustified;
  const AbsenceTotals({
    required this.studentId,
    required this.name,
    required this.present,
    required this.late,
    required this.absences,
    required this.justified,
    required this.unjustified,
  });

  factory AbsenceTotals.fromJson(Map<String, dynamic> j) => AbsenceTotals(
        studentId: _int(j['studentId']),
        name: j['name']?.toString() ?? '',
        present: _int(j['present']),
        late: _int(j['late']),
        absences: _int(j['absences']),
        justified: _int(j['justified']),
        unjustified: _int(j['unjustified']),
      );
}

/// Une absence (statut absent ou excusé à l'appel d'une séance).
class AbsenceEntry {
  final String? sessionRef;
  final int studentId;
  final String? studentName;
  final DateTime? date;
  final String? topic;
  final String status; // absent | excused
  final bool justified;
  final DateTime? justifiedAt;
  final String? reason;
  final String? note;
  const AbsenceEntry({
    this.sessionRef,
    this.studentId = 0,
    this.studentName,
    this.date,
    this.topic,
    this.status = 'absent',
    this.justified = false,
    this.justifiedAt,
    this.reason,
    this.note,
  });

  /// Justifiée a posteriori par l'établissement (donc réversible), et non excusée à l'appel.
  bool get canUnjustify => justified && justifiedAt != null;

  factory AbsenceEntry.fromJson(Map<String, dynamic> j) => AbsenceEntry(
        sessionRef: _strN(j['sessionRef']),
        studentId: _int(j['studentId']),
        studentName: _strN(j['studentName']),
        date: _date(j['date']),
        topic: _strN(j['topic']),
        status: j['status']?.toString() ?? 'absent',
        justified: j['justified'] == true,
        justifiedAt: _date(j['justifiedAt']),
        reason: _strN(j['reason']),
        note: _strN(j['note']),
      );
}

/// Registre d'une classe (GET /institution/absences?groupId=).
class AbsenceRegister {
  final String? year;
  final int sessions;
  final List<AbsenceTotals> students;
  final List<AbsenceEntry> detail;
  const AbsenceRegister({this.year, this.sessions = 0, this.students = const [], this.detail = const []});

  factory AbsenceRegister.fromJson(Map<String, dynamic> j) => AbsenceRegister(
        year: _strN(j['year']),
        sessions: _int(j['sessions']),
        students: [
          for (final s in (j['students'] as List? ?? const []))
            if (s is Map<String, dynamic>) AbsenceTotals.fromJson(s),
        ],
        detail: [
          for (final d in (j['detail'] as List? ?? const []))
            if (d is Map<String, dynamic>) AbsenceEntry.fromJson(d),
        ],
      );
}

/// Absences de l'élève (ou de l'enfant) dans une classe.
class MyClassAbsences {
  final int groupId;
  final String? groupName;
  final int present;
  final int late;
  final int absences;
  final int justified;
  final int unjustified;
  final List<AbsenceEntry> detail;
  const MyClassAbsences({
    required this.groupId,
    this.groupName,
    this.present = 0,
    this.late = 0,
    this.absences = 0,
    this.justified = 0,
    this.unjustified = 0,
    this.detail = const [],
  });

  bool get hasRollCall => present + late + absences > 0;

  factory MyClassAbsences.fromJson(Map<String, dynamic> j) => MyClassAbsences(
        groupId: _int(j['groupId']),
        groupName: _strN(j['groupName']),
        present: _int(j['present']),
        late: _int(j['late']),
        absences: _int(j['absences']),
        justified: _int(j['justified']),
        unjustified: _int(j['unjustified']),
        detail: [
          for (final d in (j['detail'] as List? ?? const []))
            if (d is Map<String, dynamic>) AbsenceEntry.fromJson(d),
        ],
      );
}

class MyAbsences {
  final String? year;
  final List<MyClassAbsences> classes;
  const MyAbsences({this.year, this.classes = const []});

  factory MyAbsences.fromJson(Map<String, dynamic> j) => MyAbsences(
        year: _strN(j['year']),
        classes: [
          for (final c in (j['classes'] as List? ?? const []))
            if (c is Map<String, dynamic>) MyClassAbsences.fromJson(c),
        ],
      );
}

/// Registre des absences du mode École (lot 4, étape 14), comme
/// institutionAbsencesService du site : InstitutionAbsencesController.
class InstitutionAbsencesService {
  InstitutionAbsencesService._();
  static final InstitutionAbsencesService instance = InstitutionAbsencesService._();
  final _api = ApiClient.instance;

  static dynamic _unwrap(dynamic body) =>
      body is Map<String, dynamic> && body.containsKey('data') ? body['data'] : body;

  static Map<String, dynamic> _mapOf(dynamic body) {
    final d = _unwrap(body);
    return d is Map<String, dynamic> ? d : const {};
  }

  static InstitutionAbsencesException _error(Object e) {
    if (e is InstitutionAbsencesException) return e;
    if (e is DioException) {
      final body = e.response?.data;
      final map = body is Map ? body : null;
      final text = map?['error'] ?? map?['message'];
      if (text is String && text.trim().isNotEmpty) return InstitutionAbsencesException(text.trim());
    }
    return InstitutionAbsencesException(L10n.current.commonLoadError);
  }

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } catch (e) {
      throw _error(e);
    }
  }

  static String _day(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  /// Registre d'une classe ; sans dates, l'année scolaire active.
  Future<AbsenceRegister> register(int groupId, {DateTime? from, DateTime? to}) => _guard(() async {
        final res = await _api.dio.get('/institution/absences', queryParameters: {
          'groupId': groupId,
          if (from != null) 'from': _day(from),
          if (to != null) 'to': _day(to),
        });
        return AbsenceRegister.fromJson(_mapOf(res.data));
      });

  /// Justifie (ou retire la justification d') une absence.
  Future<void> justify(String sessionRef, int studentId, {required bool justified, String? reason}) =>
      _guard(() async {
        await _api.dio.put('/institution/absences/justify', data: {
          'sessionRef': sessionRef,
          'studentId': studentId,
          'justified': justified,
          'reason': (reason == null || reason.trim().isEmpty) ? null : reason.trim(),
        });
      });

  /// Absences de l'élève connecté, ou d'un enfant (childId = UUID public).
  Future<MyAbsences> mine({String? childId}) => _guard(() async {
        final res = await _api.dio.get('/institution/absences/mine', queryParameters: {
          if (childId != null && childId.isNotEmpty) 'childId': childId,
        });
        return MyAbsences.fromJson(_mapOf(res.data));
      });
}
