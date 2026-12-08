import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../l10n/l10n.dart';
import '../services/institution_absences_service.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_screen.dart';
import '../widgets/win_widgets.dart';

/// Absences de l'élève connecté, ou d'un enfant (childId) côté parent
/// (lot 4, étape 14). Lecture seule, comme MyAbsences du site.
class StudentAbsencesScreen extends StatefulWidget {
  /// Identifiant de l'enfant (UUID public ou entier) ; nul = élève connecté.
  final String? childId;
  final String? title;
  const StudentAbsencesScreen({super.key, this.childId, this.title});

  @override
  State<StudentAbsencesScreen> createState() => _StudentAbsencesScreenState();
}

class _StudentAbsencesScreenState extends State<StudentAbsencesScreen> {
  final _svc = InstitutionAbsencesService.instance;
  MyAbsences? _data;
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
      if (mounted) setState(() => _data = data);
    } catch (_) {
      if (mounted && _data == null) setState(() => _error = true);
    }
  }

  String _date(DateTime? d) => d == null ? '' : MaterialLocalizations.of(context).formatMediumDate(d);

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final data = _data;
    final classes = (data?.classes ?? const <MyClassAbsences>[]).where((c) => c.hasRollCall).toList();
    Widget body;
    if (_error) {
      body = WinErrorState(message: l.commonLoadError, onRetry: _load);
    } else if (data == null) {
      body = const WinLoading();
    } else if (classes.isEmpty) {
      body = WinEmptyState(
        icon: PhosphorIconsRegular.userCheck,
        title: l.studAbsEmptyTitle,
        message: l.studAbsEmptyText,
      );
    } else {
      body = RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
          children: [
            if (data.year != null)
              Padding(padding: const EdgeInsets.only(bottom: 12), child: WinBadge(data.year!)),
            for (final c in classes) ...[
              WinSectionHeader(c.groupName ?? l.studAbsClass),
              const SizedBox(height: 8),
              WinCard(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l.studAbsSummary(c.present, c.late, c.absences),
                      style: WinType.bodyL(s.onStrong).copyWith(fontWeight: FontWeight.w600)),
                  if (c.absences > 0) ...[
                    const SizedBox(height: 4),
                    Text(l.studAbsSplit(c.justified, c.unjustified), style: WinType.bodyM(s.onMuted)),
                  ],
                ]),
              ),
              const SizedBox(height: 8),
              for (final a in c.detail)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: WinCard(
                    child: Row(children: [
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(_date(a.date), style: WinType.bodyL(s.onStrong)),
                          if (a.topic != null || (a.justified && a.reason != null))
                            Text(
                              [
                                if (a.topic != null) a.topic!,
                                if (a.justified && a.reason != null) l.instAbsReason(a.reason!),
                              ].join(' · '),
                              style: WinType.bodyM(s.onMuted),
                            ),
                        ]),
                      ),
                      WinBadge(a.justified ? l.instAbsJustified : l.instAbsUnjustified,
                          color: a.justified ? BadgeColor.teal : BadgeColor.error),
                    ]),
                  ),
                ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      );
    }
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(widget.title ?? l.studAbsTitle)),
      body: SafeArea(child: body),
    );
  }
}
