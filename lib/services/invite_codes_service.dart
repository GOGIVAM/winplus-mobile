import 'package:dio/dio.dart';

import 'api_client.dart';

/// Code d'accès nominatif d'un élève importé sans compte (étape 1.2 du
/// chantier des trois modes) : l'élève le saisit dans « Mon réseau », son
/// parent aussi pour être relié à lui.
class InviteCode {
  final int id;
  final String code;
  final String studentName;
  final String? level;
  final String? groupName;
  final String? matricule;
  final bool studentJoined;
  final bool parentJoined;

  const InviteCode({
    required this.id,
    required this.code,
    required this.studentName,
    this.level,
    this.groupName,
    this.matricule,
    this.studentJoined = false,
    this.parentJoined = false,
  });

  factory InviteCode.fromJson(Map<String, dynamic> j) => InviteCode(
        id: (j['id'] as num?)?.toInt() ?? 0,
        code: j['code']?.toString() ?? '',
        studentName: j['studentName']?.toString() ?? '',
        level: _text(j['level']),
        groupName: _text(j['groupName']),
        matricule: _text(j['matricule']),
        studentJoined: j['studentJoined'] == true,
        parentJoined: j['parentJoined'] == true,
      );

  static String? _text(Object? v) {
    final s = v?.toString().trim() ?? '';
    return s.isEmpty ? null : s;
  }
}

/// Refus du serveur au retrait d'un code (409 : l'élève l'a déjà utilisé).
class InviteRevokeRefused implements Exception {
  final bool alreadyUsed;
  const InviteRevokeRefused({this.alreadyUsed = false});
}

/// Codes d'accès des élèves de l'établissement (lot 5, étape 16d, comme
/// InstitutionInviteCodes du site) : GET /institution/invites et
/// DELETE /institution/invites/{id}.
class InviteCodesService {
  InviteCodesService._();
  static final instance = InviteCodesService._();
  final _api = ApiClient.instance;

  Future<List<InviteCode>> list() async {
    final res = await _api.dio.get('/institution/invites');
    final body = res.data;
    final raw = body is Map ? body['data'] : body;
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map((e) => InviteCode.fromJson(Map<String, dynamic>.from(e)))
        .where((c) => c.code.isNotEmpty)
        .toList();
  }

  Future<void> revoke(int id) async {
    try {
      await _api.dio.delete('/institution/invites/$id');
    } on DioException catch (e) {
      throw InviteRevokeRefused(alreadyUsed: e.response?.statusCode == 409);
    }
  }
}
