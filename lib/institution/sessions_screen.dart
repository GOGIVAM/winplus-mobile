import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../l10n/l10n.dart';
import '../services/class_sessions_service.dart';
import '../services/institution_service.dart';
import '../theme/win_colors.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_screen.dart';
import '../widgets/win_widgets.dart';
import '../widgets/winai_floating_widget.dart';

/// Libellé d'un statut de présence.
String attendanceLabel(AppLocalizations l, String? status) => switch (status) {
      'present' => l.clsPresent,
      'late' => l.clsLate,
      'absent' => l.clsAbsent,
      'excused' => l.clsExcused,
      _ => '',
    };

/// « Séances et appel » de l'établissement (03/12/2026, lot 2 du chantier des
/// trois modes, étapes 6 et 7), comme InstitutionSessions du site : séances à
/// venir et passées, planifier une séance ou une série, ouvrir la feuille
/// d'appel et le compte rendu. Commun aux trois modes.
class InstitutionSessionsScreen extends StatefulWidget {
  const InstitutionSessionsScreen({super.key});

  @override
  State<InstitutionSessionsScreen> createState() => _InstitutionSessionsScreenState();
}

class _InstitutionSessionsScreenState extends State<InstitutionSessionsScreen> {
  final _svc = ClassSessionsService.instance;
  List<ClassSessionItem>? _items;
  bool _error = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _error = false);
    try {
      final items = await _svc.list();
      if (mounted) setState(() => _items = items);
    } catch (_) {
      if (mounted && _items == null) setState(() => _error = true);
    }
  }

  Future<void> _create() async {
    final created = await Navigator.of(context).push<bool>(MaterialPageRoute(builder: (_) => const SessionFormScreen()));
    if (created == true) await _load();
  }

  Future<void> _open(ClassSessionItem x) async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => SessionSheetScreen(sessionId: x.id)));
    if (mounted) await _load();
  }

  Widget _card(ClassSessionItem x) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final meta = [
      if (x.topic != null) x.topic!,
      l.clsMinutes(x.durationMinutes),
      x.taken ? l.clsCounts(x.present, x.absent) : l.clsNotTaken,
      if (x.reportSentAt != null) l.clsReportSent,
    ].join(' · ');
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: WinCard(
        onTap: () => _open(x),
        child: Row(children: [
          Icon(PhosphorIconsDuotone.calendarCheck,
              color: x.reportSentAt != null ? WinColors.teal600 : (x.taken ? WinColors.warn : s.onMuted)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text([WinFormat.dayMonthTime(x.startsAt), if (x.groupName != null) x.groupName!].join(' · '),
                  style: WinType.titleS(s.onStrong)),
              Text(meta, style: WinType.labelM(s.onMuted)),
            ]),
          ),
          Icon(PhosphorIconsRegular.caretRight, color: s.onFaint),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final items = _items;
    Widget body;
    if (_error) {
      body = WinErrorState(message: l.commonLoadError, onRetry: _load);
    } else if (items == null) {
      body = const WinLoading();
    } else if (items.isEmpty) {
      body = WinEmptyState(
        icon: PhosphorIconsRegular.calendarCheck,
        title: l.clsEmptyTitle,
        message: l.clsEmptyText,
        actionLabel: l.clsCreate,
        onAction: _create,
      );
    } else {
      // Une séance commencée depuis moins de 3 h reste « à venir » (appel en cours).
      final limit = DateTime.now().subtract(const Duration(hours: 3));
      final upcoming = items.where((x) => !x.startsAt.isBefore(limit)).toList();
      final past = items.where((x) => x.startsAt.isBefore(limit)).toList().reversed.take(30).toList();
      Widget title(String t) => Padding(
            padding: const EdgeInsets.fromLTRB(4, 12, 4, 8),
            child: Text(t, style: WinType.labelM(s.onStrong)),
          );
      body = RefreshIndicator(
        onRefresh: _load,
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 0, 16, 96), children: [
          title(l.clsUpcoming),
          if (upcoming.isEmpty) Text(l.clsNoUpcoming, style: WinType.bodyM(s.onMuted)),
          for (final x in upcoming) _card(x),
          if (past.isNotEmpty) ...[title(l.clsPast), for (final x in past) _card(x)],
        ]),
      );
    }
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(l.clsTitle)),
      floatingActionButton: items == null || items.isEmpty
          ? null
          : WinAIFabHidden(
              child: FloatingActionButton.extended(
                  onPressed: _create, icon: const Icon(PhosphorIconsRegular.plus), label: Text(l.clsCreate))),
      body: SafeArea(child: body),
    );
  }
}

/// Planifier une séance : groupe, date et heure, durée, thème, répétition.
class SessionFormScreen extends StatefulWidget {
  const SessionFormScreen({super.key});

  @override
  State<SessionFormScreen> createState() => _SessionFormScreenState();
}

class _SessionFormScreenState extends State<SessionFormScreen> {
  final _topic = TextEditingController();
  List<ApiGroup>? _groups;
  int? _group;
  DateTime? _startsAt;
  int _duration = 90;
  int _repeat = 0;
  bool _saving = false;
  String? _error;

  static const durations = [30, 45, 60, 90, 120, 180];
  static const repeats = [0, 3, 7, 11, 15, 25];

  @override
  void initState() {
    super.initState();
    InstitutionService.instance.getGroups().then((g) {
      if (mounted) setState(() => _groups = g);
    }).catchError((_) {
      if (mounted) setState(() => _groups = const []);
    });
  }

  @override
  void dispose() {
    _topic.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final d = await showDatePicker(
        context: context,
        initialDate: _startsAt ?? now,
        firstDate: now.subtract(const Duration(days: 30)),
        lastDate: now.add(const Duration(days: 365)));
    if (d == null || !mounted) return;
    final t = await showTimePicker(
        context: context,
        initialTime: _startsAt == null ? const TimeOfDay(hour: 16, minute: 0) : TimeOfDay.fromDateTime(_startsAt!));
    if (t == null) return;
    setState(() => _startsAt = DateTime(d.year, d.month, d.day, t.hour, t.minute));
  }

  Future<void> _save() async {
    final l = context.l10n;
    String? error;
    if (_group == null) {
      error = l.clsNeedGroup;
    } else if (_startsAt == null) {
      error = l.clsNeedDate;
    }
    setState(() => _error = error);
    if (error != null) return;
    setState(() => _saving = true);
    try {
      final n = await ClassSessionsService.instance.create(
          groupId: _group!, startsAt: _startsAt!, durationMinutes: _duration, topic: _topic.text, repeatWeeks: _repeat);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.clsCreated(n))));
      Navigator.of(context).pop(true);
    } on ClassSessionsException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final groups = _groups;
    Widget label(String t) => Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 6),
          child: Text(t, style: WinType.labelM(s.onStrong)),
        );
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(l.clsCreate)),
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
          label(l.clsGroup),
          if (groups == null)
            const WinLoading()
          else if (groups.isEmpty)
            Text(l.mockNoClass, style: WinType.bodyM(s.onMuted))
          else
            Wrap(spacing: 8, runSpacing: 6, children: [
              for (final g in groups) WinChip(g.name, active: _group == g.id, onTap: () => setState(() => _group = g.id)),
            ]),
          label(l.clsWhen),
          WinCard(
            padding: EdgeInsets.zero,
            child: ListTile(
              leading: const Icon(PhosphorIconsRegular.calendarBlank),
              title: Text(_startsAt == null ? l.clsChooseDate : WinFormat.dayMonthTime(_startsAt!)),
              onTap: _pickDate,
            ),
          ),
          label(l.clsDuration),
          Wrap(spacing: 8, runSpacing: 6, children: [
            for (final m in durations)
              WinChip(l.clsMinutes(m), active: _duration == m, onTap: () => setState(() => _duration = m)),
          ]),
          label(l.clsTopic),
          TextField(controller: _topic, maxLength: 200),
          label(l.clsRepeat),
          Wrap(spacing: 8, runSpacing: 6, children: [
            for (final w in repeats)
              WinChip(w == 0 ? l.clsOnce : l.clsWeeks(w + 1),
                  active: _repeat == w, onTap: () => setState(() => _repeat = w)),
          ]),
          if (_error != null) ...[
            const SizedBox(height: 10),
            WinAlert(_error!, type: BadgeColor.error),
          ],
          const SizedBox(height: 12),
          WinButton(l.clsSchedule, block: true, loading: _saving, onTap: _saving ? null : _save),
        ]),
      ),
    );
  }
}

/// Feuille d'appel et compte rendu d'une séance ; retirer la séance.
class SessionSheetScreen extends StatefulWidget {
  final int sessionId;
  const SessionSheetScreen({super.key, required this.sessionId});

  @override
  State<SessionSheetScreen> createState() => _SessionSheetScreenState();
}

class _SessionSheetScreenState extends State<SessionSheetScreen> {
  final _svc = ClassSessionsService.instance;
  final _report = TextEditingController();
  final _homework = TextEditingController();
  final Map<int, TextEditingController> _notes = {};
  final Map<int, String> _status = {};
  ClassSessionDetail? _s;
  bool _error = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _report.addListener(() => setState(() {}));
    _load();
  }

  @override
  void dispose() {
    _report.dispose();
    _homework.dispose();
    for (final c in _notes.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _error = false);
    try {
      final d = await _svc.get(widget.sessionId);
      if (!mounted) return;
      setState(() {
        _s = d;
        for (final x in d.students) {
          _status[x.studentId] = x.status ?? 'present';
          (_notes[x.studentId] ??= TextEditingController()).text = x.note ?? '';
        }
        _report.text = d.report ?? '';
        _homework.text = d.homeworkText ?? '';
      });
    } catch (_) {
      if (mounted && _s == null) setState(() => _error = true);
    }
  }

  void _snack(String text) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  Future<bool> _confirm(String title, String text, String action) async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(title),
        content: Text(text),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.commonCancel)),
          TextButton(onPressed: () => Navigator.pop(c, true), child: Text(action)),
        ],
      ),
    );
    return ok == true;
  }

  Future<void> _saveAttendance() async {
    final l = context.l10n;
    final s = _s!;
    setState(() => _busy = true);
    try {
      final n = await _svc.attendance(s.id, [
        for (final x in s.students)
          (studentId: x.studentId, status: _status[x.studentId] ?? 'present', note: _notes[x.studentId]?.text),
      ]);
      if (!mounted) return;
      _snack(n > 0 ? l.clsAttendanceSavedNotified(n) : l.clsAttendanceSaved);
      await _load();
    } on ClassSessionsException catch (e) {
      if (mounted) _snack(e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _saveReport(bool send) async {
    final l = context.l10n;
    if (send && !await _confirm(l.clsSendTitle, l.clsSendText, l.clsSend)) return;
    setState(() => _busy = true);
    try {
      await _svc.report(_s!.id, report: _report.text, homeworkText: _homework.text, send: send);
      if (!mounted) return;
      _snack(send ? l.clsReportSentToast : l.clsReportSaved);
      await _load();
    } on ClassSessionsException catch (e) {
      if (mounted) _snack(e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _remove() async {
    final l = context.l10n;
    if (!await _confirm(l.clsRemove, l.clsRemoveText, l.clsRemove)) return;
    try {
      await _svc.remove(widget.sessionId);
      if (mounted) Navigator.of(context).pop();
    } on ClassSessionsException catch (e) {
      if (mounted) _snack(e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final d = _s;
    Widget label(String t) => Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 6),
          child: Text(t, style: WinType.labelM(s.onStrong)),
        );
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(l.clsSheetTitle), actions: [
        IconButton(
            tooltip: l.clsRemove,
            onPressed: _remove,
            icon: Icon(PhosphorIconsRegular.trash, size: 20, color: s.onMuted)),
      ]),
      body: SafeArea(
        child: _error
            ? WinErrorState(message: l.commonLoadError, onRetry: _load)
            : d == null
                ? const WinLoading()
                : ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
                    Text([WinFormat.dayMonthTime(d.startsAt), if (d.groupName != null) d.groupName!].join(' · '),
                        style: WinType.titleM(s.onStrong)),
                    if (d.topic != null) Text(d.topic!, style: WinType.bodyM(s.onMuted)),
                    label(l.clsAttendance),
                    if (d.students.isEmpty)
                      WinCard(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(l.clsNoStudents, style: WinType.titleS(s.onStrong)),
                        Text(l.clsNoStudentsText, style: WinType.bodyS(s.onMuted)),
                      ]))
                    else ...[
                      for (final x in d.students)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: WinCard(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(x.name, style: WinType.titleS(s.onStrong)),
                              const SizedBox(height: 6),
                              Wrap(spacing: 6, runSpacing: 6, children: [
                                for (final st in attendanceStatuses)
                                  WinChip(attendanceLabel(l, st),
                                      active: _status[x.studentId] == st,
                                      onTap: () => setState(() => _status[x.studentId] = st)),
                              ]),
                              const SizedBox(height: 6),
                              TextField(
                                key: ValueKey('note-${x.studentId}'),
                                controller: _notes[x.studentId],
                                maxLength: 500,
                                decoration: InputDecoration(hintText: l.clsNotePlaceholder),
                              ),
                            ]),
                          ),
                        ),
                      WinButton(l.clsSaveAttendance,
                          block: true, loading: _busy, onTap: _busy ? null : _saveAttendance),
                    ],
                    label(l.clsReportTitle),
                    Text(
                        d.reportSentAt != null
                            ? l.clsReportSentOn(WinFormat.dayMonthTime(d.reportSentAt!))
                            : l.clsReportSub,
                        style: WinType.bodyS(s.onMuted)),
                    label(l.clsReportLabel),
                    TextField(key: const ValueKey('report'), controller: _report, minLines: 3, maxLines: 8, maxLength: 4000),
                    label(l.clsHomeworkLabel),
                    TextField(key: const ValueKey('homework'), controller: _homework, minLines: 2, maxLines: 5, maxLength: 2000),
                    const SizedBox(height: 8),
                    WinButton(l.clsSaveReport,
                        block: true, variant: WinButtonVariant.outline, onTap: _busy ? null : () => _saveReport(false)),
                    if (d.reportSentAt == null) ...[
                      const SizedBox(height: 8),
                      WinButton(l.clsSend,
                          block: true,
                          onTap: _busy || _report.text.trim().isEmpty ? null : () => _saveReport(true)),
                    ],
                  ]),
      ),
    );
  }
}
