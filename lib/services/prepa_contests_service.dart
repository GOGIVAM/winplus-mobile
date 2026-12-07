import 'package:dio/dio.dart';

import '../l10n/l10n.dart';
import 'api_client.dart';

/// Concours blancs de prépa (lot 3 étape 10, comme le site :
/// /api/institution/prepa-contests) : plusieurs épreuves à coefficient, en
/// ligne (examen blanc) ou sur copie papier (notes saisies), moyenne sur 20,
/// rang et admissibilité simulée (places, seuil, note éliminatoire).

/// Refus lisible du serveur (session introuvable, note hors barème…).
class PrepaContestsException implements Exception {
  final String message;
  const PrepaContestsException(this.message);
  @override
  String toString() => message;
}

double? _d(Object? v) => (v as num?)?.toDouble();
int? _i(Object? v) => (v as num?)?.toInt();
List<Map<String, dynamic>> _maps(Object? v) =>
    v is List ? v.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList() : const [];

class ContestSummary {
  final int id;
  final String title;
  final bool published;
  final int? admitCount;
  final List<String> groups;
  final int papers;
  final int candidates;
  const ContestSummary(
      {required this.id,
      required this.title,
      required this.published,
      this.admitCount,
      this.groups = const [],
      this.papers = 0,
      this.candidates = 0});

  factory ContestSummary.fromJson(Map<String, dynamic> j) => ContestSummary(
        id: _i(j['id']) ?? 0,
        title: j['title'] as String? ?? '',
        published: j['published'] == true,
        admitCount: _i(j['admitCount']),
        groups: [for (final g in _maps(j['groups'])) g['name']?.toString() ?? ''],
        papers: _i(j['papers']) ?? 0,
        candidates: _i(j['candidates']) ?? 0,
      );
}

class ContestPaper {
  final int id;
  final String subject;
  final double coefficient;
  final double maxMark;
  final bool online;
  final String? mockExamTitle;
  const ContestPaper(
      {required this.id,
      required this.subject,
      required this.coefficient,
      this.maxMark = 20,
      this.online = false,
      this.mockExamTitle});

  factory ContestPaper.fromJson(Map<String, dynamic> j) => ContestPaper(
        id: _i(j['id']) ?? 0,
        subject: j['subject'] as String? ?? '',
        coefficient: _d(j['coefficient']) ?? 1,
        maxMark: _d(j['maxMark']) ?? 20,
        online: j['online'] == true,
        mockExamTitle: j['mockExamTitle'] as String?,
      );
}

/// Note d'un candidat à une épreuve, sur 20 ; source : entered, online, pending.
class ContestMark {
  final int paperId;
  final double? mark;
  final bool absent;
  final String source;
  const ContestMark({required this.paperId, this.mark, this.absent = false, this.source = 'pending'});

  factory ContestMark.fromJson(Map<String, dynamic> j) => ContestMark(
        paperId: _i(j['paperId']) ?? 0,
        mark: _d(j['mark']),
        absent: j['absent'] == true,
        source: j['source'] as String? ?? (j['mark'] != null ? 'entered' : 'pending'),
      );
}

class ContestRow {
  final int studentId;
  final String name;
  final String groupName;
  final double? average;
  final double? partialAverage;
  final int? rank;

  /// ranked, absent (éliminé pour absence) ou pending (copie attendue).
  final String status;
  final bool admissible;
  final bool eliminated;
  final List<ContestMark> marks;
  const ContestRow(
      {required this.studentId,
      required this.name,
      this.groupName = '',
      this.average,
      this.partialAverage,
      this.rank,
      this.status = 'pending',
      this.admissible = false,
      this.eliminated = false,
      this.marks = const []});

  ContestMark? markOf(int paperId) {
    for (final m in marks) {
      if (m.paperId == paperId) return m;
    }
    return null;
  }

  factory ContestRow.fromJson(Map<String, dynamic> j) => ContestRow(
        studentId: _i(j['studentId']) ?? 0,
        name: j['name'] as String? ?? '',
        groupName: j['groupName'] as String? ?? '',
        average: _d(j['average']),
        partialAverage: _d(j['partialAverage']),
        rank: _i(j['rank']),
        status: j['status'] as String? ?? 'pending',
        admissible: j['admissible'] == true,
        eliminated: j['eliminated'] == true,
        marks: [for (final m in _maps(j['marks'])) ContestMark.fromJson(m)],
      );
}

class ContestDetail {
  final int id;
  final String title;
  final bool published;
  final int? admitCount;
  final double? passMark;
  final double? eliminatoryMark;
  final List<ContestPaper> papers;
  final Map<int, double?> paperAverages;
  final int candidates;
  final int ranked;
  final int admissible;
  final double? admissionBar;
  final List<ContestRow> rows;
  const ContestDetail(
      {required this.id,
      required this.title,
      this.published = false,
      this.admitCount,
      this.passMark,
      this.eliminatoryMark,
      this.papers = const [],
      this.paperAverages = const {},
      this.candidates = 0,
      this.ranked = 0,
      this.admissible = 0,
      this.admissionBar,
      this.rows = const []});

  factory ContestDetail.fromJson(Map<String, dynamic> j) => ContestDetail(
        id: _i(j['id']) ?? 0,
        title: j['title'] as String? ?? '',
        published: j['published'] == true,
        admitCount: _i(j['admitCount']),
        passMark: _d(j['passMark']),
        eliminatoryMark: _d(j['eliminatoryMark']),
        papers: [for (final p in _maps(j['papers'])) ContestPaper.fromJson(p)],
        paperAverages: {for (final a in _maps(j['paperAverages'])) _i(a['paperId']) ?? 0: _d(a['average'])},
        candidates: _i(j['candidates']) ?? 0,
        ranked: _i(j['ranked']) ?? 0,
        admissible: _i(j['admissible']) ?? 0,
        admissionBar: _d(j['admissionBar']),
        rows: [for (final r in _maps(j['rows'])) ContestRow.fromJson(r)],
      );
}

/// Concours blanc vu du candidat : épreuves, et résultat une fois publié.
class MyContest {
  final int id;
  final String title;
  final bool published;
  final List<ContestPaper> papers;

  /// Ligne du candidat (rang, moyenne, admissibilité), null avant publication.
  final ContestRow? result;
  final int ranked;
  final double? admissionBar;
  const MyContest(
      {required this.id,
      required this.title,
      this.published = false,
      this.papers = const [],
      this.result,
      this.ranked = 0,
      this.admissionBar});

  factory MyContest.fromJson(Map<String, dynamic> j) {
    final r = j['result'];
    return MyContest(
      id: _i(j['id']) ?? 0,
      title: j['title'] as String? ?? '',
      published: j['published'] == true,
      papers: [for (final p in _maps(j['papers'])) ContestPaper.fromJson(p)],
      result: r is Map ? ContestRow.fromJson({...Map<String, dynamic>.from(r), 'studentId': 0, 'name': ''}) : null,
      ranked: r is Map ? (_i(r['ranked']) ?? 0) : 0,
      admissionBar: r is Map ? _d(r['admissionBar']) : null,
    );
  }
}

/// Épreuve à créer : matière, coefficient, barème, examen blanc en ligne.
class NewContestPaper {
  final String subject;
  final double coefficient;
  final double maxMark;
  final int? mockExamId;
  const NewContestPaper({required this.subject, required this.coefficient, this.maxMark = 20, this.mockExamId});

  Map<String, dynamic> toJson() => {
        'subject': subject,
        'coefficient': coefficient,
        'maxMark': mockExamId == null ? maxMark : null,
        'mockExamId': mockExamId,
      };
}

class PrepaContestsService {
  PrepaContestsService._();
  static final PrepaContestsService instance = PrepaContestsService._();
  final _api = ApiClient.instance;

  static Object? _data(Object? body) => body is Map && body.containsKey('data') ? body['data'] : body;

  static PrepaContestsException _error(Object e) {
    if (e is PrepaContestsException) return e;
    if (e is DioException) {
      final body = e.response?.data;
      final text = body is Map ? (body['error'] ?? body['message']) : null;
      if (text is String && text.trim().isNotEmpty) return PrepaContestsException(text.trim());
    }
    return PrepaContestsException(L10n.current.commonLoadError);
  }

  Future<T> _guard<T>(Future<T> Function() f) async {
    try {
      return await f();
    } catch (e) {
      throw _error(e);
    }
  }

  Future<List<ContestSummary>> list() => _guard(() async {
        final res = await _api.dio.get('/institution/prepa-contests');
        return [for (final j in _maps(_data(res.data))) ContestSummary.fromJson(j)];
      });

  Future<int> create({
    required String title,
    required List<int> groupIds,
    required List<NewContestPaper> papers,
    int? admitCount,
    double? passMark,
    double? eliminatoryMark,
  }) =>
      _guard(() async {
        final res = await _api.dio.post('/institution/prepa-contests', data: {
          'title': title,
          'groupIds': groupIds,
          'papers': [for (final p in papers) p.toJson()],
          'admitCount': admitCount,
          'passMark': passMark,
          'eliminatoryMark': eliminatoryMark,
        });
        final d = _data(res.data);
        return d is Map ? (_i(d['id']) ?? 0) : 0;
      });

  Future<ContestDetail> get(int id) => _guard(() async {
        final res = await _api.dio.get('/institution/prepa-contests/$id');
        final d = _data(res.data);
        return ContestDetail.fromJson(d is Map ? Map<String, dynamic>.from(d) : const {});
      });

  /// Notes d'une épreuve sur son barème ; ni note ni absence efface la saisie.
  Future<void> setMarks(int id, int paperId, List<({int studentId, double? mark, bool absent})> marks) => _guard(() async {
        await _api.dio.put('/institution/prepa-contests/$id/papers/$paperId/marks', data: {
          'marks': [
            for (final m in marks) {'studentId': m.studentId, 'mark': m.absent ? null : m.mark, 'absent': m.absent},
          ],
        });
      });

  Future<void> publish(int id) => _guard(() async {
        await _api.dio.post('/institution/prepa-contests/$id/publish', data: const {});
      });

  Future<void> delete(int id) => _guard(() async {
        await _api.dio.delete('/institution/prepa-contests/$id');
      });

  /// Concours blancs du candidat, ou de l'enfant d'un parent ([childId]).
  Future<List<MyContest>> mine({int? childId}) => _guard(() async {
        final res = await _api.dio.get('/institution/prepa-contests/mine',
            queryParameters: childId == null ? null : {'childId': '$childId'});
        return [for (final j in _maps(_data(res.data))) MyContest.fromJson(j)];
      });
}
