import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../l10n/l10n.dart';
import '../services/institution_grades_service.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/remote_pdf_screen.dart';
import '../widgets/win_widgets.dart';

/// Libellés et cartes communs aux bulletins du mode École (lot 4, étapes
/// 13c/d/e) : écran de l'établissement, Mes notes de l'élève et du parent.

String reportAvg(double? v) => v == null ? '-' : v.toStringAsFixed(2);

String? reportAppreciation(AppLocalizations l, String? code) => switch (code) {
      'excellent' => l.rcApprExcellent,
      'very_good' => l.rcApprVeryGood,
      'good' => l.rcApprGood,
      'fairly_good' => l.rcApprFairlyGood,
      'fair' => l.rcApprFair,
      'insufficient' => l.rcApprInsufficient,
      'weak' => l.rcApprWeak,
      'very_weak' => l.rcApprVeryWeak,
      _ => null,
    };

String? reportDistinction(AppLocalizations l, String? code) => switch (code) {
      'congratulations' => l.rcDistCongratulations,
      'encouragements' => l.rcDistEncouragements,
      'honour_roll' => l.rcDistHonourRoll,
      'warning' => l.rcDistWarning,
      _ => null,
    };

String reportRank(AppLocalizations l, int? rank, bool tie, int ranked) {
  if (rank == null) return l.rcUnranked;
  return tie ? l.rcRankTieOf('$rank', '$ranked') : l.rcRankOf('$rank', '$ranked');
}

String reportPeriodName(AppLocalizations l, ReportClass c) => c.isAnnual ? l.rcAnnual : c.periodName;

/// Langue du bulletin PDF : celle de l'interface.
String reportLang(BuildContext context) =>
    Localizations.localeOf(context).languageCode == 'en' ? 'en' : 'fr';

String reportFileName(String a, String b) =>
    'bulletin_${'${a}_$b'.replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), '_')}.pdf';

/// Ouvre un bulletin PDF chargé par l'API, avec partage.
Future<void> openReportPdf(BuildContext context,
    {required String title, required String fileName, required Future<Uint8List> Function() load}) {
  return Navigator.of(context).push(MaterialPageRoute(
    builder: (_) => RemotePdfScreen(
      title: title,
      url: 'report-card:$fileName',
      errorText: context.l10n.rcPdfError,
      shareName: fileName,
      loader: load,
    ),
  ));
}

/// Bulletin publié d'un élève : période, moyenne, rang, appréciation, distinction, PDF.
class MyReportCardTile extends StatelessWidget {
  final MyReportCard report;
  final VoidCallback onPdf;
  const MyReportCardTile({super.key, required this.report, required this.onPdf});

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final c = report.cls;
    final st = report.student;
    final distinction = reportDistinction(l, st.distinction);
    final appreciation = reportAppreciation(l, st.appreciation);
    return WinCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(
            child: Text('${reportPeriodName(l, c)} · ${c.groupName}',
                style: WinType.bodyL(s.onStrong).copyWith(fontWeight: FontWeight.w600)),
          ),
          if (distinction != null)
            WinBadge(distinction, color: st.distinction == 'warning' ? BadgeColor.error : BadgeColor.success),
        ]),
        const SizedBox(height: 6),
        Text(
          [
            if (st.average != null) l.rcAverage(reportAvg(st.average)),
            reportRank(l, st.rank, st.exAequo, c.ranked),
            if (appreciation != null) appreciation,
          ].join(' · '),
          style: WinType.bodyM(s.onStrong),
        ),
        if (c.classAverage != null)
          Text(l.rcClassAverage(reportAvg(c.classAverage)), style: WinType.labelM(s.onFaint)),
        const SizedBox(height: 10),
        WinButton(l.rcPdfStudent,
            small: true, variant: WinButtonVariant.outline, icon: PhosphorIconsRegular.filePdf, onTap: onPdf),
      ]),
    );
  }
}
