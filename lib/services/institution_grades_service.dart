import 'package:dio/dio.dart';

import '../l10n/l10n.dart';
import 'api_client.dart';

int _int(Object? v) => (v as num?)?.toInt() ?? 0;
double? _num(Object? v) => (v as num?)?.toDouble();
String _str(Object? v) => v?.toString() ?? '';

/// Refus lisible du serveur (année absente, période invalide, note hors bornes…).
class InstitutionGradesException implements Exception {
  final String message;
  const InstitutionGradesException(this.message);
  @override
  String toString() => message;
}

/// Année scolaire (GET/POST /institution/school-years).
class SchoolYearRow {
  final int id;
  final String label;
  final String status; // upcoming, active, archived
  final DateTime? startsOn;
  final DateTime? endsOn;
  const SchoolYearRow(this.id, this.label, this.status, this.startsOn, this.endsOn);

  factory SchoolYearRow.fromJson(Map<String, dynamic> j) => SchoolYearRow(
        _int(j['id']),
        _str(j['label']),
        _str(j['status']).isEmpty ? 'upcoming' : _str(j['status']),
        DateTime.tryParse(_str(j['startsOn']))?.toLocal(),
        DateTime.tryParse(_str(j['endsOn']))?.toLocal(),
      );
}

/// Période de notation : séquence (sequence) ou trimestre (term).
class GradingPeriod {
  final int id;
  final String publicId;
  final String kind; // sequence | term
  final String name;
  final int ordinal;
  final int? parentPeriodId;
  final String schoolYear;
  final String scope; // institution | class
  const GradingPeriod({
    required this.id,
    required this.publicId,
    required this.kind,
    required this.name,
    required this.ordinal,
    required this.parentPeriodId,
    required this.schoolYear,
    required this.scope,
  });

  bool get isSequence => kind == 'sequence';

  factory GradingPeriod.fromJson(Map<String, dynamic> j) => GradingPeriod(
        id: _int(j['id']),
        publicId: _str(j['publicId']),
        kind: _str(j['kind']).isEmpty ? 'sequence' : _str(j['kind']),
        name: _str(j['name']),
        ordinal: _int(j['ordinal']),
        parentPeriodId: (j['parentPeriodId'] as num?)?.toInt(),
        schoolYear: _str(j['schoolYear']),
        scope: _str(j['scope']).isEmpty ? 'institution' : _str(j['scope']),
      );
}

/// Coefficient d'une matière pour une classe.
class SubjectCoefficient {
  final String subject;
  final double coefficient;
  final String? source; // official | custom
  const SubjectCoefficient(this.subject, this.coefficient, {this.source});

  factory SubjectCoefficient.fromJson(Map<String, dynamic> j) =>
      SubjectCoefficient(_str(j['subject']), _num(j['coefficient']) ?? 1, source: j['source'] as String?);
}

class CoefficientSet {
  final bool suggested;
  final String? series;
  final List<SubjectCoefficient> items;
  const CoefficientSet(this.suggested, this.series, this.items);
}

/// Note d'une matière (score nul = pas encore saisie).
class SubjectScore {
  final String subject;
  final double? score;
  const SubjectScore(this.subject, this.score);

  factory SubjectScore.fromJson(Map<String, dynamic> j) =>
      SubjectScore(_str(j['subject']), _num(j['score']));
}

class GradeGridStudent {
  final int studentId;
  final String name;
  final List<SubjectScore> grades;
  const GradeGridStudent(this.studentId, this.name, this.grades);

  factory GradeGridStudent.fromJson(Map<String, dynamic> j) => GradeGridStudent(
        _int(j['studentId']),
        _str(j['name']),
        (j['grades'] is List ? j['grades'] as List : const [])
            .whereType<Map<String, dynamic>>()
            .map(SubjectScore.fromJson)
            .toList(),
      );
}

/// Grille de saisie d'une période (GET /institution/grades).
class GradesGrid {
  final GradingPeriod period;
  final List<SubjectCoefficient> subjects;
  final List<GradeGridStudent> students;
  const GradesGrid(this.period, this.subjects, this.students);

  factory GradesGrid.fromJson(Map<String, dynamic> j) => GradesGrid(
        GradingPeriod.fromJson(j['period'] is Map<String, dynamic> ? j['period'] as Map<String, dynamic> : const {}),
        (j['subjects'] is List ? j['subjects'] as List : const [])
            .whereType<Map<String, dynamic>>()
            .map((s) => SubjectCoefficient(_str(s['subject']), _num(s['coefficient']) ?? 1))
            .toList(),
        (j['students'] is List ? j['students'] as List : const [])
            .whereType<Map<String, dynamic>>()
            .map(GradeGridStudent.fromJson)
            .toList(),
      );
}

/// Période telle que vue par l'élève / le parent (GET /institution/grades/mine).
class StudentGradesPeriod {
  final int id;
  final String name;
  final int ordinal;
  final int? parentPeriodId;
  final List<SubjectScore> grades;
  const StudentGradesPeriod(this.id, this.name, this.ordinal, this.parentPeriodId, this.grades);

  factory StudentGradesPeriod.fromJson(Map<String, dynamic> j) => StudentGradesPeriod(
        _int(j['id']),
        _str(j['name']),
        _int(j['ordinal']),
        (j['parentPeriodId'] as num?)?.toInt(),
        (j['grades'] is List ? j['grades'] as List : const [])
            .whereType<Map<String, dynamic>>()
            .map(SubjectScore.fromJson)
            .toList(),
      );
}

class StudentGradesClass {
  final int groupId;
  final String? groupName;
  final List<StudentGradesPeriod> periods;
  const StudentGradesClass(this.groupId, this.groupName, this.periods);

  factory StudentGradesClass.fromJson(Map<String, dynamic> j) => StudentGradesClass(
        _int(j['groupId']),
        j['groupName'] as String?,
        (j['periods'] is List ? j['periods'] as List : const [])
            .whereType<Map<String, dynamic>>()
            .map(StudentGradesPeriod.fromJson)
            .toList(),
      );
}

class StudentGradesYear {
  final String? year;
  final List<StudentGradesClass> classes;
  const StudentGradesYear(this.year, this.classes);

  factory StudentGradesYear.fromJson(Map<String, dynamic> j) => StudentGradesYear(
        j['year'] as String?,
        (j['classes'] is List ? j['classes'] as List : const [])
            .whereType<Map<String, dynamic>>()
            .map(StudentGradesClass.fromJson)
            .toList(),
      );
}

/// Notes de séquences, coefficients, périodes et années scolaires du mode École
/// (lot 4, étape 13b) : InstitutionGradesController et InstitutionSchoolYears
/// du serveur, comme institutionGradesService.ts du site.
class InstitutionGradesService {
  InstitutionGradesService._();
  static final InstitutionGradesService instance = InstitutionGradesService._();
  final _api = ApiClient.instance;

  static dynamic _unwrap(dynamic body) =>
      body is Map && body.containsKey('data') ? body['data'] : body;

  static List<Map<String, dynamic>> _listOf(dynamic body) {
    final d = _unwrap(body);
    return (d is List ? d : const []).whereType<Map<String, dynamic>>().toList();
  }

  static Map<String, dynamic> _mapOf(dynamic body) {
    final d = _unwrap(body);
    return d is Map<String, dynamic> ? d : const {};
  }

  static InstitutionGradesException _error(Object e) {
    if (e is InstitutionGradesException) return e;
    if (e is DioException) {
      final body = e.response?.data;
      final map = body is Map ? body : null;
      final text = map?['error'] ?? map?['message'];
      if (text is String && text.trim().isNotEmpty) return InstitutionGradesException(text.trim());
    }
    return InstitutionGradesException(L10n.current.commonLoadError);
  }

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } catch (e) {
      throw _error(e);
    }
  }

  // ── Années scolaires ────────────────────────────────────────────────────

  Future<List<SchoolYearRow>> years() => _guard(() async {
        final res = await _api.dio.get('/institution/school-years');
        return _listOf(res.data).map(SchoolYearRow.fromJson).toList();
      });

  Future<SchoolYearRow> createYear(String label, {required bool activate}) => _guard(() async {
        final res = await _api.dio.post('/institution/school-years', data: {
          'label': label.trim(),
          'activate': activate,
        });
        return SchoolYearRow.fromJson(_mapOf(res.data));
      });

  Future<SchoolYearRow> activateYear(int id) => _guard(() async {
        final res = await _api.dio.put('/institution/school-years/$id/activate', data: const {});
        return SchoolYearRow.fromJson(_mapOf(res.data));
      });

  // ── Périodes (séquences / trimestres) ───────────────────────────────────

  /// Périodes d'une classe pour l'année active (ou l'année donnée).
  Future<(String?, List<GradingPeriod>)> periods(int groupId, {String? year}) => _guard(() async {
        final res = await _api.dio.get('/institution/grades/periods', queryParameters: {
          'groupId': groupId,
          if (year != null && year.isNotEmpty) 'year': year,
        });
        final d = _mapOf(res.data);
        final list = (d['periods'] is List ? d['periods'] as List : const [])
            .whereType<Map<String, dynamic>>()
            .map(GradingPeriod.fromJson)
            .toList();
        return (d['year'] as String?, list);
      });

  /// Crée 6 séquences regroupées en 3 trimestres pour la classe (ou
  /// l'établissement si groupId est nul). Renvoie (trimestres, séquences).
  Future<(int, int)> provisionPeriods({String? year, int? groupId}) => _guard(() async {
        final res = await _api.dio.post('/institution/grades/periods/provision', data: {
          if (year != null && year.isNotEmpty) 'year': year,
          if (groupId != null) 'groupId': groupId,
        });
        final d = _mapOf(res.data);
        return (_int(d['terms']), _int(d['sequences']));
      });

  // ── Coefficients ────────────────────────────────────────────────────────

  Future<CoefficientSet> coefficients(int groupId, {String? series}) => _guard(() async {
        final res = await _api.dio.get('/institution/grades/coefficients', queryParameters: {
          'groupId': groupId,
          if (series != null && series.isNotEmpty) 'series': series,
        });
        final d = _mapOf(res.data);
        final items = (d['items'] is List ? d['items'] as List : const [])
            .whereType<Map<String, dynamic>>()
            .map(SubjectCoefficient.fromJson)
            .toList();
        return CoefficientSet(d['suggested'] == true, d['series'] as String?, items);
      });

  Future<int> setCoefficients(int groupId, List<({String subject, double coefficient})> items) =>
      _guard(() async {
        final res = await _api.dio.put('/institution/grades/coefficients',
            queryParameters: {'groupId': groupId},
            data: {
              'items': [
                for (final i in items) {'subject': i.subject, 'coefficient': i.coefficient},
              ],
            });
        return _int(_mapOf(res.data)['count']);
      });

  // ── Saisie et lecture des notes ─────────────────────────────────────────

  Future<GradesGrid> grid(int groupId, int periodId) => _guard(() async {
        final res = await _api.dio.get('/institution/grades',
            queryParameters: {'groupId': groupId, 'periodId': periodId});
        return GradesGrid.fromJson(_mapOf(res.data));
      });

  /// Enregistre les notes (score nul = note effacée). Renvoie le nombre
  /// de lignes enregistrées.
  Future<int> saveGrades(
    int groupId,
    int periodId,
    List<({int studentId, String subject, double? score})> items,
  ) =>
      _guard(() async {
        final res = await _api.dio.put('/institution/grades',
            queryParameters: {'groupId': groupId, 'periodId': periodId},
            data: {
              'items': [
                for (final i in items) {'studentId': i.studentId, 'subject': i.subject, 'score': i.score},
              ],
            });
        return _int(_mapOf(res.data)['saved']);
      });

  /// Notes de l'élève connecté, ou d'un enfant (childId = UUID public).
  Future<StudentGradesYear> mine({String? childId, String? year}) => _guard(() async {
        final res = await _api.dio.get('/institution/grades/mine', queryParameters: {
          if (childId != null && childId.isNotEmpty) 'childId': childId,
          if (year != null && year.isNotEmpty) 'year': year,
        });
        return StudentGradesYear.fromJson(_mapOf(res.data));
      });
}
