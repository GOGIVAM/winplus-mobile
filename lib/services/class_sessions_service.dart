import 'package:dio/dio.dart';

import '../l10n/l10n.dart';
import 'api_client.dart';

DateTime? _date(Object? v) => DateTime.tryParse(v?.toString() ?? '')?.toLocal();
int _int(Object? v) => (v as num?)?.toInt() ?? 0;
String? _str(Object? v) => v is String && v.trim().isNotEmpty ? v : null;

/// Statuts de présence, dans l'ordre des boutons de la feuille d'appel.
const attendanceStatuses = ['present', 'late', 'absent', 'excused'];

/// Refus lisible du serveur (groupe introuvable, compte rendu vide…).
class ClassSessionsException implements Exception {
  final String message;
  const ClassSessionsException(this.message);
  @override
  String toString() => message;
}

/// Séance datée d'un groupe, vue de l'établissement (liste).
class ClassSessionItem {
  final int id;
  final int studyGroupId;
  final String? groupName;
  final DateTime startsAt;
  final int durationMinutes;
  final String? topic;
  final DateTime? reportSentAt;
  final int present;
  final int absent;
  final bool taken;

  const ClassSessionItem({
    required this.id,
    required this.studyGroupId,
    required this.startsAt,
    this.groupName,
    this.durationMinutes = 0,
    this.topic,
    this.reportSentAt,
    this.present = 0,
    this.absent = 0,
    this.taken = false,
  });

  factory ClassSessionItem.fromJson(Map<String, dynamic> j) => ClassSessionItem(
        id: _int(j['id']),
        studyGroupId: _int(j['studyGroupId']),
        groupName: _str(j['groupName']),
        startsAt: _date(j['startsAt']) ?? DateTime.now(),
        durationMinutes: _int(j['durationMinutes']),
        topic: _str(j['topic']),
        reportSentAt: _date(j['reportSentAt']),
        present: _int(j['present']),
        absent: _int(j['absent']),
        taken: j['taken'] == true,
      );
}

/// Élève sur la feuille d'appel ; statut null = appel pas encore fait.
class SessionStudent {
  final int studentId;
  final String name;
  final String? status;
  final String? note;
  const SessionStudent({required this.studentId, required this.name, this.status, this.note});

  factory SessionStudent.fromJson(Map<String, dynamic> j) => SessionStudent(
        studentId: _int(j['studentId']),
        name: j['name']?.toString() ?? '',
        status: _str(j['status']),
        note: _str(j['note']),
      );
}

/// Feuille d'appel et compte rendu d'une séance.
class ClassSessionDetail {
  final int id;
  final String? groupName;
  final DateTime startsAt;
  final int durationMinutes;
  final String? topic;
  final String? report;
  final String? homeworkText;
  final DateTime? reportSentAt;
  final List<SessionStudent> students;

  const ClassSessionDetail({
    required this.id,
    required this.startsAt,
    this.groupName,
    this.durationMinutes = 0,
    this.topic,
    this.report,
    this.homeworkText,
    this.reportSentAt,
    this.students = const [],
  });

  factory ClassSessionDetail.fromJson(Map<String, dynamic> j) => ClassSessionDetail(
        id: _int(j['id']),
        groupName: _str(j['groupName']),
        startsAt: _date(j['startsAt']) ?? DateTime.now(),
        durationMinutes: _int(j['durationMinutes']),
        topic: _str(j['topic']),
        report: _str(j['report']),
        homeworkText: _str(j['homeworkText']),
        reportSentAt: _date(j['reportSentAt']),
        students: (j['students'] is List ? j['students'] as List : const [])
            .whereType<Map<String, dynamic>>()
            .map(SessionStudent.fromJson)
            .toList(),
      );
}

/// Séance vue par l'élève ou le parent : compte rendu et observation
/// présents seulement une fois le compte rendu envoyé.
class MySession {
  final int id;
  final String? groupName;
  final DateTime startsAt;
  final int durationMinutes;
  final String? topic;
  final String? report;
  final String? homeworkText;
  final String? status;
  final String? note;

  const MySession({
    required this.id,
    required this.startsAt,
    this.groupName,
    this.durationMinutes = 0,
    this.topic,
    this.report,
    this.homeworkText,
    this.status,
    this.note,
  });

  factory MySession.fromJson(Map<String, dynamic> j) => MySession(
        id: _int(j['id']),
        groupName: _str(j['groupName']),
        startsAt: _date(j['startsAt']) ?? DateTime.now(),
        durationMinutes: _int(j['durationMinutes']),
        topic: _str(j['topic']),
        report: _str(j['report']),
        homeworkText: _str(j['homeworkText']),
        status: _str(j['status']),
        note: _str(j['note']),
      );
}

/// Séances, appel et compte rendu (03/12/2026, lot 2 du chantier des trois
/// modes) : /api/institution/sessions, comme classSessionsService du site.
class ClassSessionsService {
  ClassSessionsService._();
  static final ClassSessionsService instance = ClassSessionsService._();
  final _api = ApiClient.instance;

  static dynamic _data(dynamic body) => body is Map && body.containsKey('data') ? body['data'] : body;

  static List<Map<String, dynamic>> _list(dynamic body) {
    final d = _data(body);
    return (d is List ? d : const []).whereType<Map<String, dynamic>>().toList();
  }

  static ClassSessionsException _error(Object e) {
    if (e is ClassSessionsException) return e;
    if (e is DioException) {
      final body = e.response?.data;
      final map = body is Map ? body : null;
      final text = map?['error'] ?? map?['message'];
      if (text is String && text.trim().isNotEmpty) return ClassSessionsException(text.trim());
    }
    return ClassSessionsException(L10n.current.commonLoadError);
  }

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } catch (e) {
      throw _error(e);
    }
  }

  Future<List<ClassSessionItem>> list() => _guard(() async {
        final res = await _api.dio.get('/institution/sessions');
        return _list(res.data).map(ClassSessionItem.fromJson).toList();
      });

  /// Une séance, ou une série hebdomadaire (repeatWeeks semaines en plus).
  /// Renvoie le nombre de séances créées.
  Future<int> create({
    required int groupId,
    required DateTime startsAt,
    required int durationMinutes,
    String? topic,
    int repeatWeeks = 0,
  }) =>
      _guard(() async {
        final res = await _api.dio.post('/institution/sessions', data: {
          'studyGroupId': groupId,
          'startsAt': startsAt.toUtc().toIso8601String(),
          'durationMinutes': durationMinutes,
          if ((topic ?? '').trim().isNotEmpty) 'topic': topic!.trim(),
          'repeatWeeks': repeatWeeks,
        });
        final d = _data(res.data);
        return d is Map ? _int(d['created']) : 0;
      });

  Future<ClassSessionDetail> get(int id) => _guard(() async {
        final res = await _api.dio.get('/institution/sessions/$id');
        final d = _data(res.data);
        return ClassSessionDetail.fromJson(d is Map<String, dynamic> ? d : const {});
      });

  Future<void> remove(int id) => _guard(() => _api.dio.delete('/institution/sessions/$id'));

  /// Enregistre l'appel ; renvoie le nombre de parents prévenus d'une absence.
  Future<int> attendance(int id, List<({int studentId, String status, String? note})> items) => _guard(() async {
        final res = await _api.dio.put('/institution/sessions/$id/attendance', data: {
          'items': [
            for (final x in items)
              {'studentId': x.studentId, 'status': x.status, 'note': (x.note ?? '').trim().isEmpty ? null : x.note!.trim()},
          ],
        });
        final d = _data(res.data);
        return d is Map ? _int(d['parentsNotified']) : 0;
      });

  Future<void> report(int id, {required String report, required String homeworkText, required bool send}) =>
      _guard(() => _api.dio.put('/institution/sessions/$id/report',
          data: {'report': report.trim(), 'homeworkText': homeworkText.trim(), 'send': send}));

  /// Séances de l'élève connecté, ou de l'enfant d'un parent (childId).
  Future<List<MySession>> mine({Object? childId}) => _guard(() async {
        final res = await _api.dio.get('/institution/sessions/mine',
            queryParameters: childId == null ? null : {'childId': '$childId'});
        return _list(res.data).map(MySession.fromJson).toList();
      });
}
