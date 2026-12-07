import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../services/prepa_results_service.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_widgets.dart';

/// Prépas qui préparent un concours (lot 3 étape 11, comme la page publique du
/// site) : taux de réussite que chaque établissement a choisi de publier,
/// toujours avec le nombre d'admis, de présents et l'année. Le serveur ne
/// renvoie que les établissements vérifiés et les taux d'au moins 5 présents.
/// Rien sans taux publié.
class PrepaRatesSection extends StatefulWidget {
  final String slug;
  final String name;
  const PrepaRatesSection({super.key, required this.slug, required this.name});
  @override
  State<PrepaRatesSection> createState() => _PrepaRatesSectionState();
}

class _PrepaRatesSectionState extends State<PrepaRatesSection> {
  List<PublicRate> _rates = const [];

  @override
  void initState() {
    super.initState();
    PrepaResultsService.instance.publicByConcours(widget.slug).then((r) {
      if (mounted) setState(() => _rates = r);
    }).catchError((_) {});
  }

  @override
  Widget build(BuildContext context) {
    if (_rates.isEmpty) return const SizedBox.shrink();
    final s = WinTheme.of(context);
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(l.rrPublicTitle(widget.name), style: WinType.titleM(s.onStrong)),
        const SizedBox(height: 2),
        Text(l.rrPublicSub, style: WinType.labelM(s.onMuted)),
        const SizedBox(height: 8),
        for (final r in _rates)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: WinCard(
              child: Row(children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(r.institutionName, style: WinType.titleS(s.onStrong)),
                    if (r.city != null) Text(r.city!, style: WinType.labelM(s.onMuted)),
                    const SizedBox(height: 2),
                    Text(l.rrPublicDetail(r.admitted, r.presented, r.examLabel, r.year.toString()),
                        style: WinType.labelM(s.onStrong)),
                  ]),
                ),
                Text('${r.rate} %', style: WinType.titleM(s.primary)),
              ]),
            ),
          ),
        Text(l.rrPublicNote, style: WinType.labelM(s.onMuted)),
      ]),
    );
  }
}
