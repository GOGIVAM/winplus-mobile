import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../l10n/l10n.dart';
import '../services/institution_grades_service.dart';
import '../services/institution_service.dart';
import '../shared/report_card_widgets.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_screen.dart';
import '../widgets/win_widgets.dart';

/// Résultats d'une classe pour une séquence, un trimestre ou l'année (lot 4,
/// étapes 13c/d/e), comme la vue Résultats du site : statistiques, classement
/// avec ex aequo, bulletins PDF, publication aux élèves et aux parents.
class ReportResultsScreen extends StatefulWidget {
  final ApiGroup group;

  /// Séquence ou trimestre ; nul = bilan annuel.
  final int? periodId;
  final String title;
  const ReportResultsScreen({super.key, required this.group, required this.periodId, required this.title});

  @override
  State<ReportResultsScreen> createState() => _ReportResultsScreenState();
}

class _ReportResultsScreenState extends State<ReportResultsScreen> {
  final _svc = InstitutionGradesService.instance;
  ClassReportResults? _data;
  String? _error;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _error = null);
    try {
      final d = await _svc.results(widget.group.id, widget.periodId);
      if (mounted) setState(() => _data = d);
    } on InstitutionGradesException catch (e) {
      if (mounted) setState(() => _error = e.message);
    }
  }

  void _toast(String m) {
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));
  }

  Future<void> _togglePublish() async {
    final l = context.l10n;
    final d = _data;
    if (d == null) return;
    final published = d.cls.publishedAt != null;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(published ? l.rcUnpublishTitle : l.rcPublishTitle),
        content: Text(published ? l.rcUnpublishText : l.rcPublishText('${d.cls.students}')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.commonCancel)),
          TextButton(onPressed: () => Navigator.pop(c, true), child: Text(l.commonConfirm)),
        ],
      ),
    );
    if (ok != true) return;
    setState(() => _busy = true);
    try {
      if (published) {
        await _svc.unpublish(widget.group.id, widget.periodId);
      } else {
        await _svc.publish(widget.group.id, widget.periodId);
      }
      _toast(published ? l.rcUnpublished : l.rcPublished);
      await _load();
    } on InstitutionGradesException catch (e) {
      _toast(e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _pdf({ReportStudent? student}) {
    final lang = reportLang(context);
    final who = student?.name ?? widget.group.name;
    openReportPdf(context,
        title: '${widget.title} · $who',
        fileName: reportFileName(who, widget.title),
        load: () => _svc.pdf(widget.group.id, widget.periodId, lang, studentId: student?.studentId));
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final d = _data;
    Widget body;
    if (_error != null) {
      body = WinErrorState(message: _error!, onRetry: _load);
    } else if (d == null) {
      body = const WinLoading();
    } else {
      final c = d.cls;
      final published = c.publishedAt != null;
      body = RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
          children: [
            WinCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(published
                    ? l.rcPublishedOn(MaterialLocalizations.of(context).formatMediumDate(c.publishedAt!))
                    : l.rcNotPublished,
                    style: WinType.bodyM(s.onMuted)),
                const SizedBox(height: 10),
                Text(l.rcClassAverage(reportAvg(c.classAverage)),
                    style: WinType.bodyL(s.onStrong).copyWith(fontWeight: FontWeight.w600)),
                Text(l.rcHighLow(reportAvg(c.highest), reportAvg(c.lowest)), style: WinType.bodyM(s.onStrong)),
                Text(l.rcPassRate(reportAvg(c.passRate)), style: WinType.bodyM(s.onStrong)),
                Text(l.rcRanked('${c.ranked}', '${c.students}'), style: WinType.labelM(s.onFaint)),
                const SizedBox(height: 12),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  WinButton(l.rcPdfClass,
                      small: true,
                      icon: PhosphorIconsRegular.filePdf,
                      onTap: c.students == 0 || _busy ? null : () => _pdf()),
                  WinButton(published ? l.rcUnpublish : l.rcPublish,
                      small: true,
                      variant: published ? WinButtonVariant.ghost : WinButtonVariant.outline,
                      icon: published ? PhosphorIconsRegular.arrowCounterClockwise : PhosphorIconsRegular.paperPlaneTilt,
                      loading: _busy,
                      onTap: _busy || (!published && c.ranked == 0) ? null : _togglePublish),
                ]),
              ]),
            ),
            const SizedBox(height: 20),
            WinSectionHeader(l.rcRanking),
            const SizedBox(height: 8),
            if (d.students.isEmpty)
              WinCard(child: Text(l.rcNoStudents, style: WinType.bodyM(s.onMuted)))
            else
              WinCard(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(children: [
                  for (var i = 0; i < d.students.length; i++) ...[
                    if (i > 0) const WinDivider(),
                    _studentRow(s, l, c, d.students[i]),
                  ],
                ]),
              ),
          ],
        ),
      );
    }
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text('${widget.title} · ${widget.group.name}')),
      body: SafeArea(child: body),
    );
  }

  Widget _studentRow(WinScheme s, AppLocalizations l, ReportClass c, ReportStudent st) {
    final appreciation = reportAppreciation(l, st.appreciation);
    final distinction = reportDistinction(l, st.distinction);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(st.name, style: WinType.bodyL(s.onStrong).copyWith(fontWeight: FontWeight.w600)),
            Text(
              [
                reportRank(l, st.rank, st.exAequo, c.ranked),
                if (st.average != null) l.rcAverage(reportAvg(st.average)),
                if (appreciation != null) appreciation,
              ].join(' · '),
              style: WinType.bodyM(s.onStrong),
            ),
            if (st.absences != null)
              Text(l.rcAbsences('${st.absences}', '${st.unjustified ?? 0}'), style: WinType.labelM(s.onFaint)),
            if (distinction != null) ...[
              const SizedBox(height: 4),
              WinBadge(distinction, color: st.distinction == 'warning' ? BadgeColor.error : BadgeColor.success),
            ],
          ]),
        ),
        IconButton(
          tooltip: l.rcPdfStudent,
          icon: const Icon(PhosphorIconsRegular.filePdf),
          onPressed: _busy ? null : () => _pdf(student: st),
        ),
      ]),
    );
  }
}
