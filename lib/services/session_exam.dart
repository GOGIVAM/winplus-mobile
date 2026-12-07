import 'exam_coach_service.dart';

/// Examen visé par une session de prépa (lot 3 étape 9, 04/12/2026), comme le
/// site (institutionExtraService.SessionExam) : renvoyé par GET
/// /institution/groups pour l'établissement et par GET /study-groups/me pour
/// le candidat. Codes du serveur : Utils/PrepaExams.cs.
class SessionExam {
  final String? type;
  final String? label;
  final DateTime? date;
  final int? concoursEventId;
  final String? concoursName;

  const SessionExam({this.type, this.label, this.date, this.concoursEventId, this.concoursName});

  /// Codes que l'établissement peut choisir, dans l'ordre du site.
  static const codes = <String>[
    'CEPD', 'BEPC', 'GCE_O', 'PROBATOIRE', 'BAC_A', 'BAC_C', 'BAC_D', 'BAC_TI',
    'BAC_G', 'GCE_A', 'ENSP', 'ENSPT', 'CONCOURS',
  ];

  /// null quand le serveur n'envoie rien (aucun examen ou serveur plus ancien).
  static SessionExam? fromJson(Object? j) {
    if (j is! Map) return null;
    final type = j['type'] as String?;
    final date = DateTime.tryParse(j['date']?.toString() ?? '');
    if (type == null && date == null) return null;
    return SessionExam(
      type: type,
      label: j['label'] as String?,
      date: date,
      concoursEventId: (j['concoursEventId'] as num?)?.toInt(),
      concoursName: j['concoursName'] as String?,
    );
  }

  /// Nom affiché : le concours précis, sinon le libellé du code.
  String get title =>
      concoursName ?? (type != null ? examTypeLabel(type!) : (label ?? ''));

  /// Jours restants au calendrier (0 le jour même, négatif une fois passé),
  /// recalculés sur la date du jour du téléphone : la date de l'examen est un
  /// jour (minuit UTC), lu tel quel.
  int? daysLeft([DateTime? today]) {
    final d = date;
    if (d == null) return null;
    final u = d.toUtc();
    final t = today ?? DateTime.now();
    return DateTime.utc(u.year, u.month, u.day)
        .difference(DateTime.utc(t.year, t.month, t.day))
        .inDays;
  }

  /// Jour de l'examen (date sans heure, pour le Coach et les sélecteurs).
  DateTime? get day {
    final u = date?.toUtc();
    return u == null ? null : DateTime(u.year, u.month, u.day);
  }
}
