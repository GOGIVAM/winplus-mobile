import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../institution/timetable_screen.dart' show timetableSubjectLabel;
import '../l10n/l10n.dart';
import '../services/timetable_service.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_screen.dart';
import '../widgets/win_widgets.dart';

/// Semaine de cours de l'élève, du parent (classes de ses enfants) ou de
/// l'enseignant (GET /timetable/mine), comme TimetableToday du site mais sur
/// toute la semaine : à partir d'aujourd'hui, le cours en train de se
/// dérouler signalé.
class MyTimetableScreen extends StatefulWidget {
  /// Titre de l'écran (« Mon emploi du temps », « Emploi du temps des enfants »…).
  final String? title;

  /// Heure courante (tests).
  final DateTime? now;
  const MyTimetableScreen({super.key, this.title, this.now});

  @override
  State<MyTimetableScreen> createState() => _MyTimetableScreenState();
}

class _MyTimetableScreenState extends State<MyTimetableScreen> {
  List<TimetableSlot>? _slots;
  bool _error = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _error = false);
    try {
      final slots = await TimetableService.instance.mine();
      if (mounted) setState(() => _slots = slots);
    } catch (_) {
      if (mounted && _slots == null) setState(() => _error = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final slots = _slots;
    final now = widget.now ?? DateTime.now();
    final hhmm = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    Widget body;
    if (_error) {
      body = WinErrorState(message: l.commonLoadError, onRetry: _load);
    } else if (slots == null) {
      body = const WinLoading();
    } else if (slots.isEmpty) {
      body = WinEmptyState(icon: PhosphorIconsRegular.calendarBlank, title: l.ttbMineEmptyTitle, message: l.ttbMineEmptyText);
    } else {
      // Jours de la semaine à partir d'aujourd'hui.
      final days = [for (var i = 0; i < 7; i++) ((now.weekday - 1 + i) % 7) + 1]
          .where((d) => slots.any((x) => x.dayOfWeek == d))
          .toList();
      body = RefreshIndicator(
        onRefresh: _load,
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 32), children: [
          for (final day in days) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(2, 10, 2, 6),
              child: Text(day == now.weekday ? l.ttbToday : WinFormat.weekdayCap(day), style: WinType.labelM(s.onMuted)),
            ),
            for (final slot in slots.where((x) => x.dayOfWeek == day))
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: WinCard(
                  child: Row(children: [
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('${slot.startTime} – ${slot.endTime} · ${timetableSubjectLabel(slot.subject)}',
                            style: WinType.titleS(s.onStrong)),
                        Text(
                            [
                              if ((slot.groupName ?? '').isNotEmpty) slot.groupName!,
                              if ((slot.teacher ?? '').isNotEmpty) slot.teacher!,
                              if ((slot.room ?? '').isNotEmpty) l.ttbRoomOf(slot.room!),
                            ].join(' · '),
                            style: WinType.labelM(s.onMuted)),
                      ]),
                    ),
                    if (day == now.weekday && slot.startTime.compareTo(hhmm) <= 0 && hhmm.compareTo(slot.endTime) < 0)
                      WinBadge(l.ttbLive, color: BadgeColor.success),
                  ]),
                ),
              ),
          ],
        ]),
      );
    }
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(widget.title ?? l.ttbMyTitle)),
      body: SafeArea(child: body),
    );
  }
}
