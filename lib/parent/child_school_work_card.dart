import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../institution/sessions_screen.dart' show attendanceLabel;
import '../l10n/l10n.dart';
import '../services/api_client.dart';
import '../services/class_sessions_service.dart';
import '../services/parent_service.dart';
import '../theme/win_colors.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_widgets.dart';

/// Devoirs et examens blancs de l'établissement pour un enfant (03/12/2026,
/// étape 1.5 du chantier des trois modes), comme le site : avant, le parent ne
/// les voyait pas. Lit /institution/homework/mine et /mock-exams/mine avec
/// ?childId= ; rien n'est affiché si l'enfant n'en a pas.
/// Lot 2 (03/12/2026) : prochaine séance et trois dernières, avec la présence,
/// l'observation et le compte rendu une fois envoyé (/institution/sessions/mine).
class ChildSchoolWorkCard extends StatefulWidget {
  final ApiChild child;
  const ChildSchoolWorkCard({super.key, required this.child});

  @override
  State<ChildSchoolWorkCard> createState() => _ChildSchoolWorkCardState();
}

class _ChildSchoolWorkCardState extends State<ChildSchoolWorkCard> {
  List<Map>? _homework;
  List<Map>? _exams;
  List<MySession>? _sessions;

  @override
  void initState() {
    super.initState();
    _load();
  }

  static List<Map> _list(Object? body) {
    final d = body is Map ? body['data'] : body;
    return d is List ? d.whereType<Map>().toList() : const [];
  }

  Future<void> _load() async {
    final dio = ApiClient.instance.dio;
    final q = {'childId': '${widget.child.id}'};
    List<Map> hw = const [], ex = const [];
    List<MySession> se = const [];
    try {
      hw = _list((await dio.get('/institution/homework/mine', queryParameters: q)).data);
    } catch (_) {}
    try {
      ex = _list((await dio.get('/institution/mock-exams/mine', queryParameters: q)).data);
    } catch (_) {}
    try {
      se = await ClassSessionsService.instance.mine(childId: widget.child.id);
    } catch (_) {}
    // Plus récente d'abord : la prochaine séance à venir, puis les trois dernières passées.
    final now = DateTime.now();
    final next = se.where((x) => x.startsAt.isAfter(now)).toList();
    final recent = se.where((x) => !x.startsAt.isAfter(now)).take(3).toList();
    if (mounted) {
      setState(() {
        _sessions = [if (next.isNotEmpty) next.last, ...recent];
        _homework = hw.take(5).toList();
        _exams = ex.take(3).toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final hw = _homework, ex = _exams, se = _sessions;
    if (hw == null || ex == null || se == null || (hw.isEmpty && ex.isEmpty && se.isEmpty)) {
      return const SizedBox.shrink();
    }
    final s = WinTheme.of(context);
    final l = context.l10n;

    String date(Object? iso) {
      final d = DateTime.tryParse('$iso');
      return d == null ? '' : WinFormat.dayMonthShort(d);
    }

    Widget line(IconData icon, Color color, String title, String meta, String status) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 10),
            Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: WinType.bodyM(s.onStrong)),
              if (meta.isNotEmpty) Text(meta, style: WinType.bodyS(s.onMuted)),
            ])),
            const SizedBox(width: 8),
            Text(status, style: WinType.labelS(color)),
          ]),
        );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: WinCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(l.parentSchoolWorkTitle(widget.child.firstName), style: WinType.labelM(s.onStrong)),
          const SizedBox(height: 6),
          for (final x in se)
            line(
              PhosphorIconsDuotone.calendarCheck,
              x.startsAt.isAfter(DateTime.now())
                  ? s.primary
                  : switch (x.status) {
                      'absent' => WinColors.error,
                      'late' => WinColors.warn,
                      null => s.onMuted,
                      _ => WinColors.success,
                    },
              [WinFormat.dayMonthTime(x.startsAt), x.groupName, x.topic].whereType<String>().join(' · '),
              [
                if (x.note != null) l.parentSessionNote(x.note!),
                if (x.report != null) l.parentSessionReport(x.report!),
                if (x.homeworkText != null) l.parentSessionHomework(x.homeworkText!),
              ].join(' · '),
              x.startsAt.isAfter(DateTime.now()) ? l.parentSessionNext : attendanceLabel(l, x.status),
            ),
          for (final h in hw)
            line(
              PhosphorIconsDuotone.clipboardText,
              h['status'] == 'done'
                  ? WinColors.success
                  : (h['status'] == 'missing' ? WinColors.error : WinColors.warn),
              '${h['title'] ?? ''}',
              [h['groupName'], if (h['dueDate'] != null) l.parentSchoolWorkDue(date(h['dueDate']))]
                  .whereType<String>()
                  .join(' · '),
              switch (h['status']) {
                'done' => h['myScore'] is num
                    ? l.parentSchoolWorkDoneScore((h['myScore'] as num).round())
                    : l.parentSchoolWorkDone,
                'missing' => l.parentSchoolWorkMissing,
                _ => l.parentSchoolWorkPending,
              },
            ),
          for (final e in ex)
            line(
              PhosphorIconsDuotone.trophy,
              e['status'] == 'missed' ? WinColors.error : s.primary,
              '${e['title'] ?? ''}',
              l.parentSchoolWorkExamOn(date(e['opensAt'])),
              e['published'] == true && e['score'] is num
                  ? l.parentSchoolWorkExamResult((e['score'] as num).round(), '${e['rank'] ?? '–'}', '${e['total'] ?? '–'}')
                  : switch (e['status']) {
                      'upcoming' => l.parentSchoolWorkExamUpcoming,
                      'open' => l.parentSchoolWorkExamOpen,
                      'submitted' => l.parentSchoolWorkExamSubmitted,
                      _ => l.parentSchoolWorkExamMissed,
                    },
            ),
        ]),
      ),
    );
  }
}
