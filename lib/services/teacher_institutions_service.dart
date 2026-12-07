import 'api_client.dart';
import 'logbook_service.dart';

/// Invitation d'un établissement reçue par l'enseignant.
class InstitutionInvitation {
  final int id;
  final String institutionName;
  final String? city;
  const InstitutionInvitation({required this.id, required this.institutionName, this.city});
}

/// Établissement auquel l'enseignant est affilié, avec ses classes.
class TeacherAffiliation {
  final int id;
  final String institutionName;
  final String? city;
  final List<LogbookClass> classes;
  const TeacherAffiliation({required this.id, required this.institutionName, this.city, this.classes = const []});
}

class TeacherInstitutions {
  final List<InstitutionInvitation> invitations;
  final List<TeacherAffiliation> affiliations;

  /// Classes dont l'établissement n'est pas retrouvé parmi les affiliations.
  final List<LogbookClass> otherClasses;
  const TeacherInstitutions(this.invitations, this.affiliations, this.otherClasses);
}

/// Établissements de l'enseignant (lot 5, étape 16e, comme la page Réseau du
/// site) : invitations reçues (accepter, refuser), affiliations et classes où
/// l'établissement l'a affecté, quitter un établissement.
class TeacherInstitutionsService {
  TeacherInstitutionsService._();
  static final instance = TeacherInstitutionsService._();
  final _api = ApiClient.instance;

  static List<Map<String, dynamic>> _maps(Object? raw) {
    final list = raw is Map ? raw['data'] : raw;
    if (list is! List) return const [];
    return list.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList();
  }

  static Map<String, dynamic> _inst(Map<String, dynamic> j) {
    final i = j['institution'] ?? j['Institution'];
    return i is Map ? Map<String, dynamic>.from(i) : const {};
  }

  static int _id(Map<String, dynamic> j) => ((j['id'] ?? j['Id']) as num?)?.toInt() ?? 0;
  static String? _city(Map<String, dynamic> i) {
    final c = (i['city'] ?? i['City'])?.toString().trim() ?? '';
    return c.isEmpty ? null : c;
  }

  static String _name(Map<String, dynamic> i) => (i['name'] ?? i['Name'])?.toString() ?? '';

  Future<TeacherInstitutions> load() async {
    final results = await Future.wait([
      _api.dio.get('/institution-network/affiliation/pending'),
      _api.dio.get('/institution-network/affiliation/mine'),
      _api.dio.get('/logbook/teacher/classes'),
    ]);
    final invitations = [
      for (final j in _maps(results[0].data))
        if (_name(_inst(j)).isNotEmpty)
          InstitutionInvitation(id: _id(j), institutionName: _name(_inst(j)), city: _city(_inst(j))),
    ];
    final classes = _maps(results[2].data).map(LogbookClass.fromJson).toList();
    final used = <LogbookClass>{};
    final affiliations = <TeacherAffiliation>[];
    for (final j in _maps(results[1].data)) {
      final name = _name(_inst(j));
      if (name.isEmpty) continue;
      final mine = classes.where((c) => c.institutionName == name).toList();
      used.addAll(mine);
      affiliations.add(TeacherAffiliation(id: _id(j), institutionName: name, city: _city(_inst(j)), classes: mine));
    }
    return TeacherInstitutions(invitations, affiliations, classes.where((c) => !used.contains(c)).toList());
  }

  Future<void> accept(int linkId) => _api.dio.put('/institution-network/affiliation/$linkId/accept');

  Future<void> reject(int linkId) => _api.dio.put('/institution-network/affiliation/$linkId/reject');

  /// Quitter un établissement : met fin à l'affiliation.
  Future<void> leave(int linkId) => _api.dio.delete('/institution-network/affiliation/$linkId');
}
