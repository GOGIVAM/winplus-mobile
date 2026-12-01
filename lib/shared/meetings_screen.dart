import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../l10n/l10n.dart';
import '../services/meetings_service.dart';
import '../services/visio_service.dart';
import '../theme/win_motion.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_screen.dart';
import '../widgets/win_widgets.dart';
import 'visio/visio_screen.dart';

/// Rendez-vous parent-professeur (01/12/2026), comme la page du site
/// (components/meetings/Meetings.tsx) :
///  - [teacher] : l'enseignant publie des créneaux, voit qui a réservé et
///    retire un créneau ;
///  - sinon le parent choisit un enseignant de ses enfants, un créneau libre,
///    et réserve.
/// Des deux côtés, les rendez-vous à venir, annulables ; ceux en visio se
/// rejoignent dans la visio WinPlus (salle `rdv`, ouverte 15 min avant).
class MeetingsScreen extends StatefulWidget {
  final bool teacher;
  const MeetingsScreen({super.key, required this.teacher});

  @override
  State<MeetingsScreen> createState() => _MeetingsScreenState();
}

String _modeLabel(String mode) {
  final l = L10n.current;
  return switch (mode) {
    'visio' => l.meetingsModeVisio,
    'telephone' => l.meetingsModeTelephone,
    _ => l.meetingsModePresentiel,
  };
}

IconData _modeIcon(String mode) => switch (mode) {
      'visio' => PhosphorIconsRegular.videoCamera,
      'telephone' => PhosphorIconsRegular.phone,
      _ => PhosphorIconsRegular.mapPin,
    };

/// « mardi 2 décembre ».
String _day(DateTime d) => '${WinFormat.weekday(d.weekday)} ${WinFormat.dayMonth(d)}';
String _when(DateTime d) => L10n.current.fmtDateAtTime(_day(d), WinFormat.time(d));

/// Regroupe par jour, dans l'ordre reçu (le serveur trie par heure).
List<MapEntry<DateTime, List<T>>> _byDay<T>(List<T> items, DateTime Function(T) at) {
  final map = <DateTime, List<T>>{};
  for (final x in items) {
    final d = at(x);
    map.putIfAbsent(DateTime(d.year, d.month, d.day), () => []).add(x);
  }
  return map.entries.toList();
}

void _snack(BuildContext context, String text) =>
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

Future<bool> _confirm(BuildContext context, String title, String body, String yes) async {
  final l = context.l10n;
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(body),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.meetingsKeep)),
        TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(yes)),
      ],
    ),
  );
  return ok == true;
}

class _MeetingsScreenState extends State<MeetingsScreen> {
  List<ApiMeeting>? _meetings;
  List<ApiTeacherSlot>? _slots;
  List<ApiChildTeacher>? _teachers;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final svc = MeetingsService.instance;
    await Future.wait([
      svc.mine().then((v) => _meetings = v).catchError((_) => _meetings = const <ApiMeeting>[]),
      if (widget.teacher)
        svc.mySlots().then((v) => _slots = v).catchError((_) => _slots = const <ApiTeacherSlot>[])
      else
        svc.teachers().then((v) => _teachers = v).catchError((_) => _teachers = const <ApiChildTeacher>[]),
    ]);
    if (mounted) setState(() {});
  }

  Future<void> _cancel(ApiMeeting m) async {
    final l = context.l10n;
    if (!await _confirm(context, l.meetingsCancelTitle, l.meetingsCancelBody(_when(m.startsAt)), l.meetingsCancel)) return;
    if (!mounted) return;
    try {
      await MeetingsService.instance.cancel(m.id);
      if (mounted) _snack(context, l.meetingsCancelled);
    } on MeetingsException catch (e) {
      if (mounted) _snack(context, e.message ?? l.meetingsError);
    } catch (_) {
      if (mounted) _snack(context, l.meetingsError);
    }
    await _load();
  }

  Future<void> _removeSlot(ApiTeacherSlot s) async {
    final l = context.l10n;
    final booked = s.meeting;
    if (!await _confirm(context, l.meetingsRemoveTitle,
        booked != null ? l.meetingsRemoveBooked(booked.parent) : _when(s.startsAt), l.meetingsRemove)) {
      return;
    }
    if (!mounted) return;
    try {
      await MeetingsService.instance.deleteSlot(s.id);
    } on MeetingsException catch (e) {
      if (mounted) _snack(context, e.message ?? l.meetingsError);
    } catch (_) {
      if (mounted) _snack(context, l.meetingsError);
    }
    await _load();
  }

  Future<void> _openTeacher(ApiChildTeacher t) async {
    final booked = await Navigator.push<bool>(
        context, WinPageRoute(builder: (_) => _TeacherSlotsScreen(teacher: t)));
    if (booked == true) await _load();
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final mine = _meetings?.where((m) => m.asTeacher == widget.teacher).toList();
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(l.meetingsTitle)),
      body: mine == null || (widget.teacher ? _slots == null : _teachers == null)
          ? const WinLoading()
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                children: [
                  Text(widget.teacher ? l.meetingsTeacherIntro : l.meetingsParentIntro,
                      style: WinType.bodyM(s.onMuted)),
                  const SizedBox(height: 16),
                  WinSectionHeader(l.meetingsUpcoming),
                  if (mine.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(l.meetingsNone, style: WinType.bodyM(s.onMuted)),
                    )
                  else
                    ...mine.map((m) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _MeetingCard(meeting: m, onCancel: () => _cancel(m)),
                        )),
                  const SizedBox(height: 16),
                  if (widget.teacher) ...[
                    WinSectionHeader(l.meetingsPublishTitle),
                    _PublishForm(onPublished: _load),
                    const SizedBox(height: 20),
                    WinSectionHeader(l.meetingsMySlots),
                    if (_slots!.isEmpty)
                      Text(l.meetingsNoSlot, style: WinType.bodyM(s.onMuted))
                    else
                      ..._byDay(_slots!, (x) => x.startsAt).map((e) => _SlotDay(
                            day: e.key,
                            slots: e.value,
                            onRemove: _removeSlot,
                          )),
                  ] else ...[
                    WinSectionHeader(l.meetingsChildTeachers),
                    if (_teachers!.isEmpty)
                      WinEmptyState(
                          icon: PhosphorIconsRegular.usersThree,
                          title: l.meetingsNoTeacher,
                          message: l.meetingsNoTeacherText)
                    else
                      ..._teachers!.map((t) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _TeacherCard(teacher: t, onTap: () => _openTeacher(t)),
                          )),
                  ],
                ],
              ),
            ),
    );
  }
}

class _MeetingCard extends StatelessWidget {
  final ApiMeeting meeting;
  final VoidCallback onCancel;
  const _MeetingCard({required this.meeting, required this.onCancel});

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final m = meeting;
    final who = m.asTeacher ? l.meetingsParentOf(m.parent, m.child) : l.meetingsTeacherFor(m.teacher, m.child);
    return WinCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(_modeIcon(m.mode), size: 18, color: s.primary),
          const SizedBox(width: 8),
          Expanded(child: Text(_when(m.startsAt), style: WinType.bodyM(s.onStrong).copyWith(fontWeight: FontWeight.w600))),
        ]),
        const SizedBox(height: 4),
        Text(
          [who, '${_modeLabel(m.mode)} · ${m.durationMinutes} min', if (m.location != null) m.location!].join('\n'),
          style: WinType.labelM(s.onMuted),
        ),
        if (m.topic != null) ...[
          const SizedBox(height: 4),
          Text('« ${m.topic} »', style: WinType.bodyS(s.onStrong)),
        ],
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 8, children: [
          if (m.visioPath != null)
            WinButton(l.meetingsJoin,
                small: true,
                icon: PhosphorIconsRegular.videoCamera,
                onTap: () => VisioScreen.open(context, VisioType.rdv, m.id, title: l.meetingsTitle)),
          WinButton(l.meetingsCancel, small: true, variant: WinButtonVariant.ghost, onTap: onCancel),
        ]),
        if (m.visioPath != null) ...[
          const SizedBox(height: 4),
          Text(l.meetingsJoinHint, style: WinType.labelM(s.onMuted)),
        ],
      ]),
    );
  }
}

class _SlotDay extends StatelessWidget {
  final DateTime day;
  final List<ApiTeacherSlot> slots;
  final void Function(ApiTeacherSlot) onRemove;
  const _SlotDay({required this.day, required this.slots, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(_day(day), style: WinType.labelM(s.onMuted)),
        const SizedBox(height: 6),
        ...slots.map((x) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: WinCard(
                padding: const EdgeInsets.fromLTRB(14, 6, 4, 6),
                child: Row(children: [
                  Text(WinFormat.time(x.startsAt), style: WinType.bodyM(s.onStrong).copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(width: 10),
                  Icon(_modeIcon(x.mode), size: 16, color: s.onMuted),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      x.meeting == null
                          ? l.meetingsFree
                          : '${x.meeting!.parent}${x.meeting!.topic != null ? ' · « ${x.meeting!.topic} »' : ''}',
                      style: WinType.bodyS(x.meeting == null ? s.onMuted : s.onStrong),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    tooltip: l.meetingsRemove,
                    icon: Icon(PhosphorIconsRegular.trash, size: 18, color: s.onFaint),
                    onPressed: () => onRemove(x),
                  ),
                ]),
              ),
            )),
      ]),
    );
  }
}

/// Publication de créneaux consécutifs (enseignant).
class _PublishForm extends StatefulWidget {
  final Future<void> Function() onPublished;
  const _PublishForm({required this.onPublished});

  @override
  State<_PublishForm> createState() => _PublishFormState();
}

class _PublishFormState extends State<_PublishForm> {
  late DateTime _date = DateTime.now().add(const Duration(days: 1));
  TimeOfDay _time = const TimeOfDay(hour: 15, minute: 0);
  int _duration = 15;
  int _count = 6;
  String _mode = 'presentiel';
  final _location = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _location.dispose();
    super.dispose();
  }

  DateTime get _start => DateTime(_date.year, _date.month, _date.day, _time.hour, _time.minute);

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 180)),
    );
    if (d != null) setState(() => _date = d);
  }

  Future<void> _pickTime() async {
    final t = await showTimePicker(context: context, initialTime: _time);
    if (t != null) setState(() => _time = t);
  }

  Future<void> _publish() async {
    final l = context.l10n;
    setState(() => _saving = true);
    try {
      await MeetingsService.instance.createSlots(
        startsAt: _start,
        count: _count,
        durationMinutes: _duration,
        mode: _mode,
        // En visio, la salle WinPlus remplace tout lien.
        location: _mode == 'visio' ? null : _location.text,
      );
      if (mounted) _snack(context, l.meetingsPublished);
      await widget.onPublished();
    } on MeetingsException catch (e) {
      if (mounted) _snack(context, e.message ?? l.meetingsError);
    } catch (_) {
      if (mounted) _snack(context, l.meetingsError);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final end = _start.add(Duration(minutes: _count * _duration));
    return WinCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(
            child: WinButton(_day(_date),
                variant: WinButtonVariant.outline, small: true, icon: PhosphorIconsRegular.calendarBlank, onTap: _pickDate),
          ),
          const SizedBox(width: 8),
          WinButton(_time.format(context),
              variant: WinButtonVariant.outline, small: true, icon: PhosphorIconsRegular.clock, onTap: _pickTime),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(
            child: DropdownButtonFormField<int>(
              initialValue: _duration,
              decoration: InputDecoration(labelText: l.meetingsDuration),
              items: [10, 15, 20, 30, 45].map((m) => DropdownMenuItem(value: m, child: Text('$m min'))).toList(),
              onChanged: (v) => setState(() => _duration = v ?? _duration),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: DropdownButtonFormField<int>(
              initialValue: _count,
              decoration: InputDecoration(labelText: l.meetingsCount),
              items: [1, 2, 3, 4, 6, 8, 10, 12].map((n) => DropdownMenuItem(value: n, child: Text('$n'))).toList(),
              onChanged: (v) => setState(() => _count = v ?? _count),
            ),
          ),
        ]),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final m in meetingModes)
            WinChip(_modeLabel(m), icon: _modeIcon(m), active: _mode == m, onTap: () => setState(() => _mode = m)),
        ]),
        const SizedBox(height: 12),
        if (_mode == 'visio')
          Text(l.meetingsVisioNote, style: WinType.labelM(s.onMuted))
        else
          WinTextField(
            controller: _location,
            label: _mode == 'telephone' ? l.meetingsPhone : l.meetingsPlace,
            hint: _mode == 'telephone' ? null : l.meetingsPlaceHint,
            keyboardType: _mode == 'telephone' ? TextInputType.phone : null,
          ),
        const SizedBox(height: 12),
        Text(l.meetingsRange(_count, _duration, _time.format(context), TimeOfDay.fromDateTime(end).format(context)),
            style: WinType.labelM(s.onMuted)),
        const SizedBox(height: 10),
        WinButton(l.meetingsPublish,
            block: true, loading: _saving, icon: PhosphorIconsRegular.calendarPlus, onTap: _saving ? null : _publish),
      ]),
    );
  }
}

class _TeacherCard extends StatelessWidget {
  final ApiChildTeacher teacher;
  final VoidCallback onTap;
  const _TeacherCard({required this.teacher, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final t = teacher;
    final kids = t.children.map((c) => '${c.first} · ${c.className}').join(', ');
    final free = l.meetingsFreeSlots(t.freeSlots) + (t.nextSlot != null ? l.meetingsFrom(_day(t.nextSlot!)) : '');
    return WinCard(
      onTap: onTap,
      child: Row(children: [
        WinAvatar(t.name),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(t.name, style: WinType.bodyM(s.onStrong).copyWith(fontWeight: FontWeight.w600)),
            if (kids.isNotEmpty) Text(kids, style: WinType.labelM(s.onMuted)),
            Text(free, style: WinType.labelM(t.freeSlots > 0 ? s.primary : s.onMuted)),
          ]),
        ),
        Icon(PhosphorIconsRegular.caretRight, size: 16, color: s.onFaint),
      ]),
    );
  }
}

/// Créneaux libres d'un enseignant ; le parent en choisit un et réserve.
/// Renvoie true à la réservation.
class _TeacherSlotsScreen extends StatefulWidget {
  final ApiChildTeacher teacher;
  const _TeacherSlotsScreen({required this.teacher});

  @override
  State<_TeacherSlotsScreen> createState() => _TeacherSlotsScreenState();
}

class _TeacherSlotsScreenState extends State<_TeacherSlotsScreen> {
  List<ApiFreeSlot>? _free;
  ApiFreeSlot? _slot;
  late int? _childId = widget.teacher.children.isEmpty ? null : widget.teacher.children.first.id;
  final _topic = TextEditingController();
  bool _booking = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _topic.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final v = await MeetingsService.instance.freeSlots(widget.teacher.id);
      if (mounted) setState(() => _free = v);
    } catch (_) {
      if (mounted) setState(() => _free = const []);
    }
  }

  Future<void> _book() async {
    final slot = _slot, child = _childId;
    if (slot == null || child == null) return;
    final l = context.l10n;
    setState(() => _booking = true);
    try {
      await MeetingsService.instance.book(slotId: slot.id, childId: child, topic: _topic.text);
      if (!mounted) return;
      _snack(context, l.meetingsBooked(_when(slot.startsAt)));
      Navigator.pop(context, true);
    } on MeetingsException catch (e) {
      if (mounted) {
        _snack(context, e.message ?? l.meetingsError);
        setState(() => _slot = null);
      }
      await _load();
    } catch (_) {
      if (mounted) _snack(context, l.meetingsError);
    } finally {
      if (mounted) setState(() => _booking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final t = widget.teacher;
    final free = _free;
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(l.meetingsWith(t.name))),
      body: free == null
          ? const WinLoading()
          : free.isEmpty
              ? WinEmptyState(
                  icon: PhosphorIconsRegular.calendarX, title: l.meetingsNoFree, message: l.meetingsNoFreeText)
              : ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                  children: [
                    Text(l.meetingsChooseSlot, style: WinType.bodyM(s.onMuted)),
                    const SizedBox(height: 12),
                    for (final e in _byDay(free, (x) => x.startsAt)) ...[
                      Text(_day(e.key), style: WinType.labelM(s.onMuted)),
                      const SizedBox(height: 6),
                      Wrap(spacing: 8, runSpacing: 8, children: [
                        for (final x in e.value)
                          WinChip('${WinFormat.time(x.startsAt)} · ${_modeLabel(x.mode)}',
                              icon: _modeIcon(x.mode), active: _slot?.id == x.id, onTap: () => setState(() => _slot = x)),
                      ]),
                      const SizedBox(height: 14),
                    ],
                    if (_slot != null) ...[
                      WinCard(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(
                            [
                              _when(_slot!.startsAt),
                              '${_slot!.durationMinutes} min · ${_modeLabel(_slot!.mode)}',
                              if (_slot!.location != null) _slot!.location!,
                            ].join('\n'),
                            style: WinType.bodyM(s.onStrong),
                          ),
                          if (_slot!.mode == 'visio') ...[
                            const SizedBox(height: 4),
                            Text(l.meetingsJoinHint, style: WinType.labelM(s.onMuted)),
                          ],
                          const SizedBox(height: 12),
                          if (t.children.length > 1) ...[
                            DropdownButtonFormField<int>(
                              initialValue: _childId,
                              decoration: InputDecoration(labelText: l.meetingsFor),
                              items: t.children
                                  .map((c) => DropdownMenuItem(value: c.id, child: Text('${c.first} (${c.className})')))
                                  .toList(),
                              onChanged: (v) => setState(() => _childId = v),
                            ),
                            const SizedBox(height: 12),
                          ],
                          WinTextField(controller: _topic, label: l.meetingsTopic, hint: l.meetingsTopicHint),
                          const SizedBox(height: 12),
                          WinButton(l.meetingsBook,
                              block: true,
                              loading: _booking,
                              icon: PhosphorIconsRegular.calendarCheck,
                              onTap: _booking || _childId == null ? null : _book),
                        ]),
                      ),
                    ],
                  ],
                ),
    );
  }
}
