import 'api_client.dart';

/// Les quatre rapports à exporter de l'établissement (lot 5, étape 16h,
/// comme InstitutionReports du site) : performance globale, par classe,
/// élèves à risque, rapport individuel.
enum InstitutionReportType {
  global('global'),
  group('group'),
  atRisk('at-risk'),
  individual('individual');

  final String code;
  const InstitutionReportType(this.code);
}

/// Périodes acceptées par le serveur (jours).
const reportPeriods = [7, 30, 90, 365];

class InstitutionReport {
  final InstitutionReportType type;
  final int periodDays;
  final DateTime? generatedAt;
  final List<Map<String, dynamic>> rows;
  const InstitutionReport(this.type, this.periodDays, this.generatedAt, this.rows);
}

/// Lignes en CSV (séparateur « ; », comme le site, pour Excel en français) ;
/// colonnes de la première ligne. Vide s'il n'y a aucune ligne.
String reportCsv(List<Map<String, dynamic>> rows) {
  if (rows.isEmpty) return '';
  final cols = rows.first.keys.toList();
  String esc(Object? v) {
    final s = v == null ? '' : v is Map || v is List ? v.toString() : '$v';
    return RegExp(r'[";\n]').hasMatch(s) ? '"${s.replaceAll('"', '""')}"' : s;
  }

  return [cols.join(';'), for (final r in rows) cols.map((c) => esc(r[c])).join(';')].join('\n');
}

class InstitutionReportsService {
  InstitutionReportsService._();
  static final instance = InstitutionReportsService._();
  final _api = ApiClient.instance;

  Future<InstitutionReport> generate(int institutionId, InstitutionReportType type, int period,
      {int? studentId}) async {
    final res = await _api.dio.post('/institution/$institutionId/reports', data: const {}, queryParameters: {
      'type': type.code,
      'period': period,
      if (studentId != null) 'studentId': studentId,
    });
    var body = res.data;
    if (body is Map && body['report'] == null && body['data'] is Map) body = body['data'];
    final m = body is Map ? body : const {};
    final report = m['report'];
    final rows = <Map<String, dynamic>>[
      if (report is List)
        for (final r in report.whereType<Map>()) Map<String, dynamic>.from(r)
      else if (report is Map)
        Map<String, dynamic>.from(report),
    ];
    return InstitutionReport(type, (m['periodDays'] as num?)?.toInt() ?? period,
        DateTime.tryParse('${m['generatedAt'] ?? ''}')?.toLocal(), rows);
  }
}
