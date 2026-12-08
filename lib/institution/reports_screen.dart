import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../services/api_client.dart';
import '../services/institution_reports_service.dart';
import '../services/institution_service.dart';
import '../theme/win_colors.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_widgets.dart';
import '../l10n/l10n.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// Rapports de l'établissement.
///
/// Lot 10.6 : l'ancien écran proposait quatre « Générer PDF » qui attendaient
/// 2,5 s puis annonçaient un rapport prêt alors que rien n'était produit.
/// Seul le rapport réellement disponible est proposé : le rapport mensuel de
/// direction, envoyé par e-mail le 1er de chaque mois, que l'on peut recevoir
/// tout de suite (POST /api/institution/monthly-report/send, comme le bouton
/// « Recevoir maintenant » du web).
class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});
  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

enum _MailState { idle, sending, sent, error, noEmail }

class _ReportsScreenState extends State<ReportsScreen> {
  _MailState _state = _MailState.idle;

  Future<void> _sendNow() async {
    setState(() => _state = _MailState.sending);
    try {
      await ApiClient.instance.post('/institution/monthly-report/send', data: const {});
      if (mounted) setState(() => _state = _MailState.sent);
    } on DioException catch (e) {
      if (!mounted) return;
      setState(() => _state =
          e.response?.statusCode == 400 ? _MailState.noEmail : _MailState.error);
    } catch (_) {
      if (mounted) setState(() => _state = _MailState.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final (String meta, Color metaColor) = switch (_state) {
      _MailState.sent => (l.instMonthlyReportSent, WinColors.success),
      _MailState.error => (l.instMonthlyReportError, WinColors.error),
      _MailState.noEmail => (l.instMonthlyReportNoEmail, WinColors.error),
      _ => (l.instMonthlyReportMeta, s.onMuted),
    };
    final sending = _state == _MailState.sending;

    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(
        backgroundColor: s.bg,
        elevation: 0,
        leading: IconButton(
          icon: Icon(PhosphorIconsRegular.arrowLeft, color: s.onStrong),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(l.instReportsTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          WinCard(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: WinColors.teal500.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(WinRadii.sm),
                  ),
                  child: const Icon(PhosphorIconsRegular.envelopeSimple, size: 22, color: WinColors.teal500),
                ),
                const SizedBox(width: 12),
                Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l.instMonthlyReportTitle, style: WinType.titleM(s.onStrong)),
                  const SizedBox(height: 2),
                  Text(l.instMonthlyReportSub, style: WinType.labelM(s.onMuted)),
                ])),
              ]),
              const SizedBox(height: 12),
              Text(meta, style: WinType.bodyS(metaColor)),
              const SizedBox(height: 14),
              WinButton(
                sending ? l.instMonthlyReportSending : l.instMonthlyReportSendNow,
                block: true,
                icon: PhosphorIconsRegular.paperPlaneRight,
                onTap: sending ? null : _sendNow,
              ),
            ]),
          ),
          // Lot 5 (16h) : les quatre rapports à exporter du site.
          const SizedBox(height: 16),
          const ReportsExportCard(),
        ],
      ),
    );
  }
}

/// Rapports à exporter (lot 5, étape 16h, comme InstitutionReports du site) :
/// période, quatre rapports calculés sur les données réelles, partagés en
/// fichier CSV (à la place du téléchargement du site). Le rapport individuel
/// se fait sur un élève choisi dans l'annuaire.
class ReportsExportCard extends StatefulWidget {
  const ReportsExportCard({super.key});

  @override
  State<ReportsExportCard> createState() => _ReportsExportCardState();
}

class _ReportsExportCardState extends State<ReportsExportCard> {
  final _svc = InstitutionReportsService.instance;
  final _search = TextEditingController();
  int? _institutionId;
  int _period = 30;
  InstitutionReportType? _busy;
  InstitutionReport? _ready;
  String? _error;
  List<ApiInstitutionStudent> _results = const [];
  ApiInstitutionStudent? _student;

  @override
  void initState() {
    super.initState();
    InstitutionService.instance.getMyInstitutionId().then((id) {
      if (mounted) setState(() => _institutionId = id);
    }).catchError((Object _) {});
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  String _title(AppLocalizations l, InstitutionReportType t) => switch (t) {
        InstitutionReportType.global => l.irpGlobal,
        InstitutionReportType.group => l.irpGroup,
        InstitutionReportType.atRisk => l.irpAtRisk,
        InstitutionReportType.individual => l.irpIndividual,
      };

  String _sub(AppLocalizations l, InstitutionReportType t) => switch (t) {
        InstitutionReportType.global => l.irpGlobalSub,
        InstitutionReportType.group => l.irpGroupSub,
        InstitutionReportType.atRisk => l.irpAtRiskSub,
        InstitutionReportType.individual => l.irpIndividualSub,
      };

  Future<void> _find(String q) async {
    final id = _institutionId;
    if (id == null || q.trim().length < 2) {
      setState(() => _results = const []);
      return;
    }
    try {
      final r = await InstitutionService.instance.getStudentDirectory(id, q: q.trim(), pageSize: 6);
      if (mounted) setState(() => _results = r);
    } catch (_) {}
  }

  Future<void> _generate(InstitutionReportType type) async {
    final l = context.l10n;
    final id = _institutionId;
    if (id == null) return;
    if (type == InstitutionReportType.individual && _student == null) {
      setState(() => _error = l.irpNeedStudent);
      return;
    }
    setState(() {
      _busy = type;
      _error = null;
      _ready = null;
    });
    try {
      final r = await _svc.generate(id, type, _period,
          studentId: type == InstitutionReportType.individual ? _student!.studentId : null);
      if (mounted) setState(() => _ready = r);
    } catch (_) {
      if (mounted) setState(() => _error = l.irpError);
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  Future<void> _share() async {
    final l = context.l10n;
    final r = _ready;
    if (r == null) return;
    final csv = reportCsv(r.rows);
    if (csv.isEmpty) {
      setState(() => _error = l.irpNoData);
      return;
    }
    try {
      final dir = await getTemporaryDirectory();
      final f = File('${dir.path}/rapport-${r.type.code}-${r.periodDays}j.csv');
      await f.writeAsString('\uFEFF$csv');
      await SharePlus.instance.share(ShareParams(files: [XFile(f.path)], subject: _title(l, r.type)));
    } catch (_) {
      if (mounted) setState(() => _error = l.irpError);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final ready = _ready;
    return WinCard(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(l.irpTitle, style: WinType.titleM(s.onStrong)),
        const SizedBox(height: 2),
        Text(l.irpSub, style: WinType.labelM(s.onMuted)),
        const SizedBox(height: 12),
        Text(l.irpPeriod, style: WinType.labelM(s.onStrong)),
        const SizedBox(height: 6),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final p in reportPeriods)
            WinChip(p == 365 ? l.irpOneYear : l.irpDays(p),
                active: _period == p,
                onTap: () => setState(() {
                      _period = p;
                      _ready = null;
                    })),
        ]),
        const SizedBox(height: 8),
        for (final t in InstitutionReportType.values) ...[
          const Divider(height: 20),
          Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(_title(l, t), style: WinType.titleS(s.onStrong)),
                Text(_sub(l, t), style: WinType.labelS(s.onMuted)),
              ]),
            ),
            const SizedBox(width: 8),
            WinButton(l.irpGenerate,
                small: true,
                variant: WinButtonVariant.outline,
                loading: _busy == t,
                onTap: _busy != null || _institutionId == null ? null : () => _generate(t)),
          ]),
          if (t == InstitutionReportType.individual) ...[
            const SizedBox(height: 8),
            if (_student != null)
              Row(children: [
                Icon(PhosphorIconsRegular.student, color: s.primary, size: 18),
                const SizedBox(width: 8),
                Expanded(child: Text(_student!.fullName, style: WinType.bodyM(s.onStrong))),
                IconButton(
                    tooltip: l.bullChangeStudent,
                    onPressed: () => setState(() => _student = null),
                    icon: const Icon(PhosphorIconsRegular.x)),
              ])
            else ...[
              TextField(
                key: const ValueKey('irp-search'),
                controller: _search,
                onChanged: _find,
                decoration: InputDecoration(
                    hintText: l.bullSearchStudent, prefixIcon: const Icon(PhosphorIconsRegular.magnifyingGlass)),
              ),
              for (final r in _results)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: Text(r.fullName),
                  subtitle: (r.group ?? '').isEmpty ? null : Text(r.group!),
                  onTap: () => setState(() {
                    _student = r;
                    _results = const [];
                    _search.clear();
                  }),
                ),
            ],
          ],
        ],
        if (_error != null) ...[
          const SizedBox(height: 12),
          WinAlert(_error!, type: BadgeColor.error),
        ],
        if (ready != null) ...[
          const SizedBox(height: 12),
          WinAlert(
              ready.rows.isEmpty
                  ? l.irpNoData
                  : l.irpReady(_title(l, ready.type), ready.rows.length,
                      ready.generatedAt == null ? '' : WinFormat.dateShort(ready.generatedAt!)),
              type: ready.rows.isEmpty ? BadgeColor.warn : BadgeColor.success),
          if (ready.rows.isNotEmpty) ...[
            const SizedBox(height: 8),
            WinButton(l.irpShareCsv,
                block: true, icon: PhosphorIconsRegular.shareNetwork, onTap: _share),
          ],
        ],
      ]),
    );
  }
}
