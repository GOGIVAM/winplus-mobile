import 'api_client.dart';

/// Entrée du cahier de textes d'une classe (/api/logbook), comme
/// LogbookEntry du site : ce qui a été fait en cours et le travail à faire.
class LogbookEntry {
  final int id;
  final int studyGroupId;
  final String subject;
  final DateTime lessonDate;
  final String content;
  final String? homeworkText;
  final DateTime? homeworkDue;
  final String? groupName;
  final String? author;

  /// Écrite par l'utilisateur connecté (il peut la modifier).
  final bool mine;

  const LogbookEntry({
    required this.id,
    required this.studyGroupId,
    required this.subject,
    required this.lessonDate,
    required this.content,
    this.homeworkText,
    this.homeworkDue,
    this.groupName,
    this.author,
    this.mine = false,
  });

  factory LogbookEntry.fromJson(Map<String, dynamic> j) => LogbookEntry(
        id: (j['id'] as num?)?.toInt() ?? 0,
        studyGroupId: (j['studyGroupId'] as num?)?.toInt() ?? 0,
        subject: j['subject']?.toString() ?? '',
        lessonDate: DateTime.tryParse(j['lessonDate']?.toString() ?? '')?.toLocal() ?? DateTime.now(),
        content: j['content']?.toString() ?? '',
        homeworkText: (j['homeworkText'] as String?)?.trim().isEmpty == true ? null : j['homeworkText'] as String?,
        homeworkDue: DateTime.tryParse(j['homeworkDue']?.toString() ?? '')?.toLocal(),
        groupName: j['groupName'] as String?,
        author: j['author'] as String?,
        mine: j['mine'] == true,
      );

  /// Travail à faire encore à venir (sans date, ou à rendre aujourd'hui ou plus tard).
  bool isTodo([DateTime? now]) {
    if (homeworkText == null) return false;
    final today = _dayOnly(now ?? DateTime.now());
    return homeworkDue == null || !_dayOnly(homeworkDue!).isBefore(today);
  }
}

/// Classe où l'enseignant est affecté (GET /logbook/teacher/classes).
class LogbookClass {
  final int id;
  final String name;
  final String? level;
  final int students;
  final String? institutionName;

  const LogbookClass({required this.id, required this.name, this.level, this.students = 0, this.institutionName});

  factory LogbookClass.fromJson(Map<String, dynamic> j) => LogbookClass(
        id: (j['id'] as num?)?.toInt() ?? 0,
        name: j['name']?.toString() ?? '',
        level: j['level'] as String?,
        students: (j['students'] as num?)?.toInt() ?? 0,
        institutionName: j['institutionName'] as String?,
      );
}

/// Corps d'ajout ou de modification d'une entrée.
class LogbookPayload {
  final String subject;
  final DateTime lessonDate;
  final String content;
  final String? homeworkText;
  final DateTime? homeworkDue;

  const LogbookPayload({
    required this.subject,
    required this.lessonDate,
    required this.content,
    this.homeworkText,
    this.homeworkDue,
  });

  static String _day(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Map<String, dynamic> toJson() => {
        'subject': subject,
        'lessonDate': _day(lessonDate),
        'content': content.trim(),
        'homeworkText': (homeworkText ?? '').trim().isEmpty ? null : homeworkText!.trim(),
        'homeworkDue': homeworkDue == null || (homeworkText ?? '').trim().isEmpty ? null : _day(homeworkDue!),
      };
}

/// Jour sans l'heure (comparaisons de dates du cahier de textes).
DateTime _dayOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// Cahier de textes : écriture par l'enseignant affecté, lecture par
/// l'établissement, fil récent de l'élève et du parent, comme le site.
class LogbookService {
  LogbookService._();
  static final LogbookService instance = LogbookService._();
  final _api = ApiClient.instance;

  static List<Map<String, dynamic>> _maps(dynamic body) {
    final raw = body is Map ? body['data'] : body;
    return raw is List ? raw.whereType<Map<String, dynamic>>().toList() : const [];
  }

  Future<List<LogbookClass>> teacherClasses() async =>
      _maps((await _api.dio.get('/logbook/teacher/classes')).data).map(LogbookClass.fromJson).toList();

  Future<List<LogbookEntry>> entries(int groupId) async =>
      _maps((await _api.dio.get('/logbook/classes/$groupId')).data).map(LogbookEntry.fromJson).toList();

  Future<void> create(int groupId, LogbookPayload p) async {
    await _api.dio.post('/logbook/classes/$groupId', data: p.toJson());
  }

  Future<void> update(int id, LogbookPayload p) async {
    await _api.dio.put('/logbook/entries/$id', data: p.toJson());
  }

  Future<void> remove(int id) async {
    await _api.dio.delete('/logbook/entries/$id');
  }

  /// Fil récent : classes de l'élève, ou de ses enfants pour un parent.
  Future<List<LogbookEntry>> mine({int days = 14}) async =>
      _maps((await _api.dio.get('/logbook/mine', queryParameters: {'days': days})).data)
          .map(LogbookEntry.fromJson)
          .toList();
}
