import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../institution/prepa_contests_screen.dart';
import '../l10n/l10n.dart';
import '../services/prepa_contests_service.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_widgets.dart';

/// Concours blancs de prépa du candidat, ou de l'enfant d'un parent
/// ([childId]) (lot 3 étape 10, comme le site) : épreuves et coefficients ;
/// une fois publiés, notes, moyenne sur 20, rang et admissibilité. Rien sans
/// concours blanc.
class MyPrepaContestsCard extends StatefulWidget {
  final int? childId;
  const MyPrepaContestsCard({super.key, this.childId});
  @override
  State<MyPrepaContestsCard> createState() => _MyPrepaContestsCardState();
}

class _MyPrepaContestsCardState extends State<MyPrepaContestsCard> {
  List<MyContest>? _items;

  @override
  void initState() {
    super.initState();
    PrepaContestsService.instance.mine(childId: widget.childId).then((v) {
      if (mounted) setState(() => _items = v);
    }).catchError((_) {
      if (mounted) setState(() => _items = const []);
    });
  }

  (String, BadgeColor) _chip(AppLocalizations l, MyContest c) {
    final r = c.result;
    if (!c.published) return (l.pcWaiting, BadgeColor.blue);
    if (r == null) return (l.pcNoResult, BadgeColor.blue);
    return contestStatus(l, r);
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
            Icon(PhosphorIconsRegular.medal, size: 18, color: s.primary),
            const SizedBox(width: 8),
            Expanded(child: Text(l.pcTitle, style: WinType.titleM(s.onStrong))),
          ]),
          for (final c in items) ...[
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: Text(c.title, style: WinType.titleS(s.onStrong))),
              WinBadge(_chip(l, c).$1, color: _chip(l, c).$2),
            ]),
            if (c.result?.average != null)
              Text(
                  [
                    l.pcMyAverage(contestMark(c.result!.average)),
                    if (c.result!.rank != null) l.pcMyRank(c.result!.rank!, c.ranked),
                    if (c.admissionBar != null) l.pcMyBar(contestMark(c.admissionBar)),
                  ].join(' · '),
                  style: WinType.labelM(s.onStrong)),
            Text(
                [
                  for (final p in c.papers)
                    [
                      '${p.subject} (${l.pcCoef(contestMark(p.coefficient))})',
                      if (c.result?.markOf(p.id) case final m?) m.absent ? l.pcAbs : contestMark(m.mark),
                    ].join(' '),
                ].join(' · '),
                style: WinType.labelM(s.onMuted)),
          ],
        ]),
      ),
    );
  }
}
