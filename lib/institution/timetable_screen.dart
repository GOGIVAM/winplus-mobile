import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../data/reference_data.dart';
import '../l10n/l10n.dart';
import '../services/institution_service.dart';
import '../services/timetable_service.dart';
import '../theme/win_colors.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_screen.dart';
import '../widgets/win_widgets.dart';
import '../widgets/winai_floating_widget.dart';

/// Nom affiché d'une matière enregistrée en français : traduite si elle est
/// connue de l'application, telle quelle sinon (« Économie » saisie sur le site).
String timetableSubjectLabel(String stored) {
  final sub = WinData.subjectByName(stored);
  return sub.id == 'autre' && stored.trim().isNotEmpty && stored != sub.nameFr ? stored : sub.name;
}

/// Emploi du temps de l'établissement (étape 16 du lot 5), comme
/// InstitutionTimetable du site : une classe à la fois, cours de la semaine
/// jour par jour ; ajouter, modifier (PUT /timetable/slots/{id}) et retirer.
class InstitutionTimetableScreen extends StatefulWidget {
  const InstitutionTimetableScreen({super.key});

  @override
  State<InstitutionTimetableScreen> createState() => _InstitutionTimetableScreenState();
}

class _InstitutionTimetableScreenState extends State<InstitutionTimetableScreen> {
  final _svc = TimetableService.instance;
  List<ApiGroup>? _groups;
  ApiGroup? _group;
  List<TimetableSlot>? _slots;
  bool _error = false;

  @override
  void initState() {
    super.initState();
    _loadGroups();
  }

  Future<void> _loadGroups() async {
    setState(() => _error = false);
    try {
      final g = await InstitutionService.instance.getGroups();
      if (!mounted) return;
      setState(() {
        _groups = g;
        _group = g.isEmpty ? null : g.first;
      });
      await _loadSlots();
    } catch (_) {
      if (mounted) setState(() => _error = true);
    }
  }

  Future<void> _loadSlots() async {
    final g = _group;
    if (g == null) return;
    setState(() => _slots = null);
    try {
      final slots = await _svc.forClass(g.id);
      if (mounted && _group?.id == g.id) setState(() => _slots = slots);
    } catch (_) {
      if (mounted) setState(() => _slots = const []);
    }
  }

  Future<void> _edit([TimetableSlot? slot]) async {
    final g = _group;
    if (g == null) return;
    final saved = await Navigator.of(context)
        .push<bool>(MaterialPageRoute(builder: (_) => SlotFormScreen(group: g, slot: slot)));
    if (saved == true) await _loadSlots();
  }

  Future<void> _remove(TimetableSlot slot) async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
          context: context,
          builder: (c) => AlertDialog(
            title: Text(l.ttbDeleteTitle),
            content: Text(l.ttbDeleteText(timetableSubjectLabel(slot.subject), WinFormat.weekday(slot.dayOfWeek),
                slot.startTime, slot.endTime)),
            actions: [
              TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.commonCancel)),
              TextButton(onPressed: () => Navigator.pop(c, true), child: Text(l.commonDelete)),
            ],
          ),
        ) ==
        true;
    if (!ok) return;
    try {
      await _svc.remove(slot.id);
      await _loadSlots();
    } catch (_) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.commonLoadError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final groups = _groups;
    Widget body;
    if (_error) {
      body = WinErrorState(message: l.commonLoadError, onRetry: _loadGroups);
    } else if (groups == null) {
      body = const WinLoading();
    } else if (groups.isEmpty) {
      body = WinEmptyState(icon: PhosphorIconsRegular.calendarBlank, title: l.ttbNoClassTitle, message: l.ttbNoClassText);
    } else {
      final slots = _slots;
      body = RefreshIndicator(
        onRefresh: _loadSlots,
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 96), children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: [
              for (final g in groups)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: WinChip(g.name, active: g.id == _group?.id, onTap: () {
                    setState(() => _group = g);
                    _loadSlots();
                  }),
                ),
            ]),
          ),
          const SizedBox(height: 12),
          if (slots == null)
            const Padding(padding: EdgeInsets.only(top: 40), child: WinLoading())
          else if (slots.isEmpty)
            WinEmptyState(
              icon: PhosphorIconsRegular.calendarBlank,
              title: l.ttbEmptyTitle,
              message: l.ttbEmptyText,
              actionLabel: l.ttbAdd,
              onAction: _edit,
            )
          else
            for (final day in {for (final x in slots) x.dayOfWeek}) ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(2, 10, 2, 6),
                child: Text(WinFormat.weekdayCap(day), style: WinType.labelM(s.onMuted)),
              ),
              for (final slot in slots.where((x) => x.dayOfWeek == day))
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: WinCard(
                    onTap: () => _edit(slot),
                    child: Row(children: [
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('${slot.startTime} – ${slot.endTime} · ${timetableSubjectLabel(slot.subject)}',
                              style: WinType.titleS(s.onStrong)),
                          if ((slot.teacher ?? '').isNotEmpty || (slot.room ?? '').isNotEmpty)
                            Text(
                                [
                                  if ((slot.teacher ?? '').isNotEmpty) slot.teacher!,
                                  if ((slot.room ?? '').isNotEmpty) l.ttbRoomOf(slot.room!),
                                ].join(' · '),
                                style: WinType.labelM(s.onMuted)),
                        ]),
                      ),
                      IconButton(
                        tooltip: l.commonDelete,
                        icon: Icon(PhosphorIconsRegular.trash, color: s.onMuted),
                        onPressed: () => _remove(slot),
                      ),
                    ]),
                  ),
                ),
            ],
        ]),
      );
    }
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(l.ttbTitle)),
      floatingActionButton: _group == null || (_slots ?? const []).isEmpty
          ? null
          : WinAIFabHidden(
              child: FloatingActionButton.extended(
                  onPressed: _edit, icon: const Icon(PhosphorIconsRegular.plus), label: Text(l.ttbAdd))),
      body: SafeArea(child: body),
    );
  }
}

/// Ajouter ou modifier un cours : jour, horaires, matière (choisie dans la
/// liste), enseignant affecté à la classe, salle facultative.
class SlotFormScreen extends StatefulWidget {
  final ApiGroup group;
  final TimetableSlot? slot;
  const SlotFormScreen({super.key, required this.group, this.slot});

  @override
  State<SlotFormScreen> createState() => _SlotFormScreenState();
}

class _SlotFormScreenState extends State<SlotFormScreen> {
  late int _day;
  late TimeOfDay _start;
  late TimeOfDay _end;
  late String _subject;
  int? _teacher;
  late final TextEditingController _room;
  String? _problem;
  bool _saving = false;

  static TimeOfDay _parse(String? hhmm, TimeOfDay fallback) {
    final parts = (hhmm ?? '').split(':');
    final h = parts.isNotEmpty ? int.tryParse(parts[0]) : null;
    final m = parts.length > 1 ? int.tryParse(parts[1]) : null;
    return h == null || m == null ? fallback : TimeOfDay(hour: h, minute: m);
  }

  static String _fmt(TimeOfDay t) => '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  @override
  void initState() {
    super.initState();
    final s = widget.slot;
    _day = s?.dayOfWeek ?? 1;
    _start = _parse(s?.startTime, const TimeOfDay(hour: 7, minute: 30));
    _end = _parse(s?.endTime, const TimeOfDay(hour: 9, minute: 30));
    _subject = s?.subject ?? '';
    _teacher = s?.teacherUserId;
    _room = TextEditingController(text: s?.room ?? '');
  }

  @override
  void dispose() {
    _room.dispose();
    super.dispose();
  }

  Future<void> _pick(bool start) async {
    final picked = await showTimePicker(context: context, initialTime: start ? _start : _end);
    if (picked != null) setState(() => start ? _start = picked : _end = picked);
  }

  Future<void> _save() async {
    final l = context.l10n;
    if (_subject.isEmpty) return setState(() => _problem = l.ttbNeedSubject);
    if (_fmt(_end).compareTo(_fmt(_start)) <= 0) return setState(() => _problem = l.ttbBadTimes);
    setState(() {
      _problem = null;
      _saving = true;
    });
    final p = SlotPayload(
        dayOfWeek: _day,
        startTime: _fmt(_start),
        endTime: _fmt(_end),
        subject: _subject,
        teacherUserId: _teacher,
        room: _room.text);
    try {
      final svc = TimetableService.instance;
      final slot = widget.slot;
      if (slot == null) {
        await svc.create(widget.group.id, p);
      } else {
        await svc.update(slot.id, p);
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.ttbSaved)));
      Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) setState(() => _problem = refusalMessage(e) ?? l.ttbSaveError);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    // Matière enregistrée sur le site et inconnue de l'application : proposée telle quelle.
    final extra = _subject.isNotEmpty && !WinData.subjects.any((x) => x.nameFr == _subject) ? _subject : null;
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(widget.slot == null ? l.ttbAdd : l.ttbEditTitle)),
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 32), children: [
          Text(widget.group.name, style: WinType.titleS(s.onStrong)),
          const SizedBox(height: 14),
          Text(l.ttbDay, style: WinType.labelM(s.onMuted)),
          const SizedBox(height: 6),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (var d = 1; d <= 7; d++)
              WinChip(WinFormat.weekdayShortCap(d), active: _day == d, onTap: () => setState(() => _day = d)),
          ]),
          const SizedBox(height: 14),
          Row(children: [
            Expanded(
              child: WinButton('${l.ttbStart} ${_fmt(_start)}',
                  variant: WinButtonVariant.ghost, icon: PhosphorIconsRegular.clock, onTap: () => _pick(true)),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: WinButton('${l.ttbEnd} ${_fmt(_end)}',
                  variant: WinButtonVariant.ghost, icon: PhosphorIconsRegular.clock, onTap: () => _pick(false)),
            ),
          ]),
          const SizedBox(height: 14),
          Text(l.ttbSubject, style: WinType.labelM(s.onMuted)),
          const SizedBox(height: 6),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final sub in WinData.subjects.where((x) => x.id != 'autre'))
              WinChip(sub.short, active: _subject == sub.nameFr, onTap: () => setState(() => _subject = sub.nameFr)),
            if (extra != null) WinChip(extra, active: true),
          ]),
          const SizedBox(height: 14),
          Text(l.ttbTeacher, style: WinType.labelM(s.onMuted)),
          const SizedBox(height: 6),
          Wrap(spacing: 8, runSpacing: 8, children: [
            WinChip(l.ttbNoTeacher, active: _teacher == null, onTap: () => setState(() => _teacher = null)),
            for (final t in widget.group.teachers)
              WinChip(t.name, active: _teacher == t.id, onTap: () => setState(() => _teacher = t.id)),
          ]),
          const SizedBox(height: 14),
          WinTextField(label: l.ttbRoom, controller: _room, icon: PhosphorIconsRegular.mapPin),
          if (_problem != null) ...[
            const SizedBox(height: 12),
            Text(_problem!, style: WinType.bodyS(WinColors.error)),
          ],
          const SizedBox(height: 18),
          WinButton(l.commonSave, block: true, loading: _saving, onTap: _saving ? null : _save),
        ]),
      ),
    );
  }
}
