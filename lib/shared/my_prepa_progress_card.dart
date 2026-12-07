import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../institution/prepa_contests_screen.dart' show contestMark;
import '../institution/prepa_results_screen.dart' show signedMark;
import '../institution/session_exam_screen.dart' show sessionExamCountdown;
import '../l10n/l10n.dart';
import '../services/prepa_results_service.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_widgets.dart';

/// Progression du candidat de prépa vers son objectif (lot 3 étape 11, comme
/// le site), ou de l'enfant d'un parent ([childId]) : pour chaque session qui
/// vise un examen, compte à rebours, moyennes aux concours blancs publiés,
/// objectif (barre d'admissibilité du dernier concours blanc) et écart ; puis
/// le résultat réel saisi par l'établissement. Rien sans session de prépa.
class MyPrepaProgressCard extends StatefulWidget {
  final int? childId;
  const MyPrepaProgressCard({super.key, this.childId});
  @override
  State<MyPrepaProgressCard> createState() => _MyPrepaProgressCardState();
}

class _MyPrepaProgressCardState extends State<MyPrepaProgressCard> {
  List<MyPrepaProgress>? _items;

  @override
  void initState() {
    super.initState();
    PrepaResultsService.instance.progress(childId: widget.childId).then((v) {
      if (mounted) setState(() => _items = v);
    }).catchError((_) {
      if (mounted) setState(() => _items = const []);
    });
  }

  (String?, BadgeColor) _chip(AppLocalizations l, MyPrepaProgress m) {
    final r = m.result;
    if (r != null) {
      final label = switch (r.outcome) { 'admis' => l.rrAdmitted, 'echoue' => l.rrNotAdmitted, _ => l.rrAbsent };
      return (r.mention == null ? label : '$label · ${r.mention}', r.outcome == 'admis' ? BadgeColor.success : BadgeColor.error);
    }
    final gap = m.progress.gap;
    if (gap != null) {
      return gap >= 0 ? (l.rrOnTarget, BadgeColor.success) : (l.rrToGo(contestMark((-gap * 10).round() / 10)), BadgeColor.warn);
    }
    return (null, BadgeColor.blue);
  }

  @override
  Widget build(BuildContext context) {
    final items = _items;
    if (items == null || items.isEmpty) return const SizedBox.shrink();
    final s = WinTheme.of(context);
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: WinCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(PhosphorIconsRegular.target, size: 18, color: s.primary),
            const SizedBox(width: 8),
            Expanded(child: Text(l.rrMyTitle, style: WinType.titleM(s.onStrong))),
          ]),
          for (final m in items) ...[
            const SizedBox(height: 12),
            Row(children: [
              Expanded(
                  child: Text([if (m.exam != null) m.exam!.title, m.groupName].join(' · '),
                      style: WinType.titleS(s.onStrong))),
              if (_chip(l, m).$1 case final c?) WinBadge(c, color: _chip(l, m).$2),
            ]),
            Text(
                [
                  if (m.exam != null) sessionExamCountdown(l, m.exam!),
                  m.progress.last == null
                      ? l.rrNoContestYet
                      : [
                          l.rrLast(contestMark(m.progress.last)),
                          if (m.progress.trend != null) l.rrTrend(signedMark(m.progress.trend!)),
                          if (m.progress.target != null) l.rrTarget(contestMark(m.progress.target)),
                        ].join(' · '),
                ].where((t) => t.isNotEmpty).join(' · '),
                style: WinType.labelM(s.onStrong)),
            if (m.progress.points.any((p) => p.average != null))
              Text(
                  [
                    for (final p in m.progress.points)
                      if (p.average != null) '${p.title} ${contestMark(p.average)}/20'
                  ].join(' · '),
                  style: WinType.labelM(s.onMuted)),
          ],
        ]),
      ),
    );
  }
}
