import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../l10n/l10n.dart';
import '../services/institution_grades_service.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_screen.dart';
import '../widgets/win_widgets.dart';
import 'report_card_widgets.dart';

/// Notes de séquences de l'élève connecté, ou d'un enfant (childId) côté parent
/// (lot 4, étape 13b). Lecture seule, comme la vue élève/parent du site.
class StudentGradesScreen extends StatefulWidget {
  /// Identifiant de l'enfant (UUID public ou entier) ; nul = élève connecté.
  final String? childId;
  final String? title;
  const StudentGradesScreen({super.key, this.childId, this.title});

  @override
  State<StudentGradesScreen> createState() => _StudentGradesScreenState();
}

class _StudentGradesScreenState extends State<StudentGradesScreen> {
  final _svc = InstitutionGradesService.instance;
  StudentGradesYear? _data;
  List<MyReportCard> _reports = const [];
  bool _error = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _error = false);
    try {
      final data = await _svc.mine(childId: widget.childId);
      // Bulletins publiés (étapes 13c/d/e) : leur absence ne bloque pas les notes.
      List<MyReportCard> reports = const [];
      try {
        reports = await _svc.myReportCards(childId: widget.childId);
      } catch (_) {}
      if (mounted) {
        setState(() {
          _data = data;
          _reports = reports;
        });
      }
    } catch (_) {
      if (mounted && _data == null) setState(() => _error = true);
    }
  }

  static String _fmt(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final data = _data;
    Widget body;
    if (_error) {
      body = WinErrorState(message: l.commonLoadError, onRetry: _load);
    } else if (data == null) {
      body = const WinLoading();
    } else if (data.classes.isEmpty) {
      body = WinEmptyState(
        icon: PhosphorIconsRegular.exam,
        title: l.studGradesEmptyTitle,
        message: l.studGradesEmptyText,
      );
    } else {
      body = RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
          children: [
            if (data.year != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: WinBadge(data.year!),
              ),
            if (_reports.isNotEmpty) ...[
              WinSectionHeader(l.rcMyTitle),
              const SizedBox(height: 8),
              for (final r in _reports)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: MyReportCardTile(report: r, onPdf: () => _openPdf(r)),
                ),
              const SizedBox(height: 10),
            ],
            for (final cls in data.classes) ...[
              if (cls.groupName != null && cls.groupName!.isNotEmpty) ...[
                WinSectionHeader(cls.groupName!),
                const SizedBox(height: 8),
              ],
              for (final p in _sorted(cls.periods))
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: WinCard(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(p.name,
                          style: WinType.bodyL(s.onStrong).copyWith(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      if (p.grades.isEmpty)
                        Text(l.studGradesNoScore, style: WinType.bodyM(s.onMuted))
                      else
                        for (final g in p.grades)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Row(children: [
                              Expanded(child: Text(g.subject, style: WinType.bodyM(s.onStrong))),
                              Text(
                                g.score == null ? l.studGradesNoScore : '${_fmt(g.score!)}/20',
                                style: WinType.bodyM(g.score == null ? s.onFaint : s.primary)
                                    .copyWith(fontWeight: FontWeight.w600),
                              ),
                            ]),
                          ),
                    ]),
                  ),
                ),
            ],
          ],
        ),
      );
    }
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(widget.title ?? l.studGradesTitle)),
      body: SafeArea(child: body),
    );
  }

  void _openPdf(MyReportCard r) {
    final l = context.l10n;
    final lang = reportLang(context);
    final period = reportPeriodName(l, r.cls);
    openReportPdf(context,
        title: '$period · ${r.cls.groupName}',
        fileName: reportFileName(r.student.name, period),
        load: () => _svc.myPdf(r.cls.groupId, r.cls.periodId, lang, childId: widget.childId));
  }

  List<StudentGradesPeriod> _sorted(List<StudentGradesPeriod> periods) {
    final list = [...periods]..sort((a, b) => a.ordinal.compareTo(b.ordinal));
    return list;
  }
}
