import 'package:dio/dio.dart';

import 'api_client.dart';

/// Phrase du serveur pour un refus (créneau invalide, droits…), ou null.
String? refusalMessage(Object error) {
  if (error is! DioException) return null;
  final body = error.response?.data;
  if (body is! Map) return null;
  for (final k in const ['error', 'message']) {
    final v = body[k];
    if (v is String && v.trim().isNotEmpty) return v.trim();
  }
  return null;
}

/// Créneau de l'emploi du temps d'une classe d'établissement (/api/timetable),
/// comme TimetableSlot du site. [dayOfWeek] : 1 = lundi … 7 = dimanche.
class TimetableSlot {
  final int id;
  final int studyGroupId;
  final int dayOfWeek;
  final String startTime;
  final String endTime;
  final String subject;
  final String? room;
  final int? teacherUserId;
  final String? teacher;
  final String? groupName;

  const TimetableSlot({
    required this.id,
    required this.studyGroupId,
    required this.dayOfWeek,
    required this.startTime,
    required this.endTime,
    required this.subject,
    this.room,
    this.teacherUserId,
    this.teacher,
    this.groupName,
  });

  factory TimetableSlot.fromJson(Map<String, dynamic> j) => TimetableSlot(
        id: (j['id'] as num?)?.toInt() ?? 0,
        studyGroupId: (j['studyGroupId'] as num?)?.toInt() ?? 0,
        dayOfWeek: (j['dayOfWeek'] as num?)?.toInt() ?? 0,
        startTime: j['startTime']?.toString() ?? '',
        endTime: j['endTime']?.toString() ?? '',
        subject: j['subject']?.toString() ?? '',
        room: j['room'] as String?,
        teacherUserId: (j['teacherUserId'] as num?)?.toInt(),
        teacher: j['teacher'] as String?,
        groupName: j['groupName'] as String?,
      );

  /// Créneau complet : un jour de 1 à 7 et deux horaires. Un créneau
  /// incomplet ne doit jamais faire tomber l'écran.
  bool get valid => dayOfWeek >= 1 && dayOfWeek <= 7 && startTime.isNotEmpty && endTime.isNotEmpty;
}

/// Corps d'ajout ou de modification d'un créneau.
class SlotPayload {
  final int dayOfWeek;
  final String startTime;
  final String endTime;
  final String subject;
  final int? teacherUserId;
  final String? room;

  const SlotPayload({
    required this.dayOfWeek,
    required this.startTime,
    required this.endTime,
    required this.subject,
    this.teacherUserId,
    this.room,
  });

  Map<String, dynamic> toJson() => {
        'dayOfWeek': dayOfWeek,
        'startTime': startTime,
        'endTime': endTime,
        'subject': subject,
        'teacherUserId': teacherUserId,
        'room': (room ?? '').trim().isEmpty ? null : room!.trim(),
      };
}

/// Emploi du temps des classes : grille par classe (établissement) et
/// semaine de l'utilisateur (élève, parent, enseignant), comme le site.
class TimetableService {
  TimetableService._();
  static final TimetableService instance = TimetableService._();
  final _api = ApiClient.instance;

  static List<TimetableSlot> _list(dynamic body) {
    final raw = body is Map ? body['data'] : body;
    if (raw is! List) return const [];
    return raw.whereType<Map<String, dynamic>>().map(TimetableSlot.fromJson).where((s) => s.valid).toList()
      ..sort((a, b) => a.dayOfWeek != b.dayOfWeek
          ? a.dayOfWeek.compareTo(b.dayOfWeek)
          : a.startTime.compareTo(b.startTime));
  }

  Future<List<TimetableSlot>> forClass(int groupId) async =>
      _list((await _api.dio.get('/timetable/classes/$groupId')).data);

  Future<void> create(int groupId, SlotPayload p) async {
    await _api.dio.post('/timetable/classes/$groupId/slots', data: p.toJson());
  }

  Future<void> update(int id, SlotPayload p) async {
    await _api.dio.put('/timetable/slots/$id', data: p.toJson());
  }

  Future<void> remove(int id) async {
    await _api.dio.delete('/timetable/slots/$id');
  }

  /// Semaine de l'utilisateur : ses classes (élève, enseignant) ou celles de
  /// ses enfants (parent).
  Future<List<TimetableSlot>> mine() async => _list((await _api.dio.get('/timetable/mine')).data);
}
