import 'package:dio/dio.dart';

import 'api_client.dart';

/// Rendez-vous parent-professeur (/api/meetings), comme le site
/// (components/meetings/Meetings.tsx) :
///  - l'enseignant publie des créneaux et voit qui a réservé ;
///  - le parent choisit un enseignant de ses enfants, un créneau libre, et
///    réserve ;
///  - un rendez-vous en visio se tient dans la visio WinPlus (type `rdv`),
///    ouverte 15 minutes avant : le serveur donne alors `visioPath`.

/// Modes acceptés par le serveur.
const meetingModes = ['presentiel', 'visio', 'telephone'];

class MeetingsException implements Exception {
  final String? message;
  const MeetingsException(this.message);
}

DateTime _date(dynamic v) =>
    DateTime.tryParse(v?.toString() ?? '')?.toLocal() ?? DateTime.now();

/// Créneau publié par l'enseignant, réservé ou non.
class ApiTeacherSlot {
  final int id;
  final DateTime startsAt;
  final int durationMinutes;
  final String mode;
  final String? location;

  /// Réservation du créneau : parent, enfant et sujet, sinon null.
  final ({int id, String parent, String child, String? topic})? meeting;

  const ApiTeacherSlot({
    required this.id,
    required this.startsAt,
    required this.durationMinutes,
    required this.mode,
    this.location,
    this.meeting,
  });

  factory ApiTeacherSlot.fromJson(Map<String, dynamic> j) {
    final m = j['meeting'];
    return ApiTeacherSlot(
      id: (j['id'] as num).toInt(),
      startsAt: _date(j['startsAt']),
      durationMinutes: (j['durationMinutes'] as num?)?.toInt() ?? 15,
      mode: j['mode']?.toString() ?? 'presentiel',
      location: j['location']?.toString(),
      meeting: m is Map
          ? (
              id: (m['id'] as num?)?.toInt() ?? 0,
              parent: m['parent']?.toString() ?? '',
              child: m['child']?.toString() ?? '',
              topic: m['topic']?.toString(),
            )
          : null,
    );
  }
}

/// Créneau libre d'un enseignant, vu par le parent.
class ApiFreeSlot {
  final int id;
  final DateTime startsAt;
  final int durationMinutes;
  final String mode;
  final String? location;

  const ApiFreeSlot({
    required this.id,
    required this.startsAt,
    required this.durationMinutes,
    required this.mode,
    this.location,
  });

  factory ApiFreeSlot.fromJson(Map<String, dynamic> j) => ApiFreeSlot(
        id: (j['id'] as num).toInt(),
        startsAt: _date(j['startsAt']),
        durationMinutes: (j['durationMinutes'] as num?)?.toInt() ?? 15,
        mode: j['mode']?.toString() ?? 'presentiel',
        location: j['location']?.toString(),
      );
}

/// Enseignant d'au moins un enfant du parent (même classe).
class ApiChildTeacher {
  final int id;
  final String name;
  final String? avatarUrl;
  final List<({int id, String first, String className})> children;
  final int freeSlots;
  final DateTime? nextSlot;

  const ApiChildTeacher({
    required this.id,
    required this.name,
    this.avatarUrl,
    required this.children,
    required this.freeSlots,
    this.nextSlot,
  });

  factory ApiChildTeacher.fromJson(Map<String, dynamic> j) => ApiChildTeacher(
        id: (j['id'] as num).toInt(),
        name: j['name']?.toString() ?? '',
        avatarUrl: j['avatarUrl']?.toString(),
        children: (j['children'] is List ? j['children'] as List : const [])
            .whereType<Map>()
            .map((c) => (
                  id: (c['id'] as num).toInt(),
                  first: c['first']?.toString() ?? '',
                  className: c['className']?.toString() ?? '',
                ))
            .toList(),
        freeSlots: (j['freeSlots'] as num?)?.toInt() ?? 0,
        nextSlot: j['nextSlot'] == null ? null : _date(j['nextSlot']),
      );
}

/// Rendez-vous réservé, côté enseignant ou côté parent.
class ApiMeeting {
  final int id;
  final DateTime startsAt;
  final int durationMinutes;
  final String mode;
  final String? location;
  final String? topic;
  final String teacher;
  final String parent;
  final String child;
  final bool asTeacher;

  /// Salle WinPlus du rendez-vous en visio (/visio/rdv/{id}), sinon null.
  final String? visioPath;

  const ApiMeeting({
    required this.id,
    required this.startsAt,
    required this.durationMinutes,
    required this.mode,
    this.location,
    this.topic,
    required this.teacher,
    required this.parent,
    required this.child,
    required this.asTeacher,
    this.visioPath,
  });

  factory ApiMeeting.fromJson(Map<String, dynamic> j) => ApiMeeting(
        id: (j['id'] as num).toInt(),
        startsAt: _date(j['startsAt']),
        durationMinutes: (j['durationMinutes'] as num?)?.toInt() ?? 15,
        mode: j['mode']?.toString() ?? 'presentiel',
        location: j['location']?.toString(),
        topic: j['topic']?.toString(),
        teacher: j['teacher']?.toString() ?? '',
        parent: j['parent']?.toString() ?? '',
        child: j['child']?.toString() ?? '',
        asTeacher: j['asTeacher'] == true,
        visioPath: j['visioPath']?.toString(),
      );
}

class MeetingsService {
  MeetingsService._();
  static final MeetingsService instance = MeetingsService._();
  final _api = ApiClient.instance;

  static List<Map<String, dynamic>> _list(dynamic body) {
    final raw = body is Map ? body['data'] : body;
    return raw is List
        ? raw.whereType<Map>().map((m) => Map<String, dynamic>.from(m)).toList()
        : const [];
  }

  /// Refus du serveur avec son message (créneau déjà pris, chevauchement…).
  static MeetingsException _refusal(DioException e) {
    final d = e.response?.data;
    return MeetingsException(d is Map ? d['error']?.toString() : null);
  }

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on DioException catch (e) {
      throw _refusal(e);
    }
  }

  /// Rendez-vous à venir de l'utilisateur (enseignant ou parent).
  Future<List<ApiMeeting>> mine() async {
    final res = await _api.dio.get('/meetings/mine');
    return _list(res.data).map(ApiMeeting.fromJson).toList();
  }

  Future<void> cancel(int id) =>
      _guard(() => _api.dio.post('/meetings/$id/cancel', data: {}));

  // ── Enseignant ──
  Future<List<ApiTeacherSlot>> mySlots() async {
    final res = await _api.dio.get('/meetings/slots/mine');
    return _list(res.data).map(ApiTeacherSlot.fromJson).toList();
  }

  /// Publie [count] créneaux consécutifs de [durationMinutes] à partir de
  /// [startsAt].
  Future<void> createSlots({
    required DateTime startsAt,
    required int count,
    required int durationMinutes,
    required String mode,
    String? location,
  }) =>
      _guard(() => _api.dio.post('/meetings/slots', data: {
            'startsAt': startsAt.toUtc().toIso8601String(),
            'count': count,
            'durationMinutes': durationMinutes,
            'mode': mode,
            'location': (location == null || location.trim().isEmpty) ? null : location.trim(),
          }));

  Future<void> deleteSlot(int id) =>
      _guard(() => _api.dio.delete('/meetings/slots/$id'));

  // ── Parent ──
  Future<List<ApiChildTeacher>> teachers() async {
    final res = await _api.dio.get('/meetings/teachers');
    return _list(res.data).map(ApiChildTeacher.fromJson).toList();
  }

  Future<List<ApiFreeSlot>> freeSlots(int teacherId) async {
    final res = await _api.dio.get('/meetings/teachers/$teacherId/slots');
    return _list(res.data).map(ApiFreeSlot.fromJson).toList();
  }

  Future<void> book({required int slotId, required int childId, String topic = ''}) =>
      _guard(() => _api.dio.post('/meetings/book',
          data: {'slotId': slotId, 'childId': childId, 'topic': topic.trim()}));
}
