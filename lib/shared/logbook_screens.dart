import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../data/reference_data.dart';
import '../institution/timetable_screen.dart' show timetableSubjectLabel;
import '../l10n/l10n.dart';
import '../services/institution_service.dart';
import '../services/logbook_service.dart';
import '../services/timetable_service.dart' show refusalMessage;
import '../theme/win_colors.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_screen.dart';
import '../widgets/win_widgets.dart';
import '../widgets/winai_floating_widget.dart';

/// Classe proposée dans le cahier de textes.
class LogbookClassOption {
  final int id;
  final String name;
  final String? meta;
  const LogbookClassOption({required this.id, required this.name, this.meta});
}

/// Cahier de textes de l'enseignant (étape 16 du lot 5) : les classes
/// d'établissement où il est affecté, en écriture.
class TeacherLogbookScreen extends StatelessWidget {
  const TeacherLogbookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return ClassLogbookScreen(
      canWrite: true,
      noClassText: l.lbkTeacherNoClass,
      loadClasses: () async => [
        for (final c in await LogbookService.instance.teacherClasses())
          LogbookClassOption(id: c.id, name: c.name, meta: c.institutionName),
      ],
    );
  }
}

/// Cahier de textes de l'établissement : toutes ses classes, en lecture ;
/// il peut retirer une entrée (le serveur l'y autorise, comme le site).
class InstitutionLogbookScreen extends StatelessWidget {
  const InstitutionLogbookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return ClassLogbookScreen(
      canWrite: false,
      canDeleteAll: true,
      noClassText: l.lbkInstitutionNoClass,
      loadClasses: () async => [
        for (final g in await InstitutionService.instance.getGroups())
          LogbookClassOption(id: g.id, name: g.name, meta: g.teachers.map((t) => t.name).join(', ')),
      ],
    );
  }
}

/// Entrées d'une classe à la fois, choisie par puce.
class ClassLogbookScreen extends StatefulWidget {
  final Future<List<LogbookClassOption>> Function() loadClasses;
  final bool canWrite;
  final bool canDeleteAll;
  final String noClassText;
  const ClassLogbookScreen({
    super.key,
    required this.loadClasses,
    required this.canWrite,
    required this.noClassText,
    this.canDeleteAll = false,
  });

  @override
  State<ClassLogbookScreen> createState() => _ClassLogbookScreenState();
}

class _ClassLogbookScreenState extends State<ClassLogbookScreen> {
  final _svc = LogbookService.instance;
  List<LogbookClassOption>? _classes;
  LogbookClassOption? _class;
  List<LogbookEntry>? _entries;
  bool _error = false;

  @override
  void initState() {
    super.initState();
    _loadClasses();
  }

  Future<void> _loadClasses() async {
    setState(() => _error = false);
    try {
      final c = await widget.loadClasses();
      if (!mounted) return;
      setState(() {
        _classes = c;
        _class = c.isEmpty ? null : c.first;
      });
      await _loadEntries();
    } catch (_) {
      if (mounted) setState(() => _error = true);
    }
  }

  Future<void> _loadEntries() async {
    final c = _class;
    if (c == null) return;
    setState(() => _entries = null);
    try {
      final e = await _svc.entries(c.id);
      if (mounted && _class?.id == c.id) setState(() => _entries = e);
    } catch (_) {
      if (mounted) setState(() => _entries = const []);
    }
  }

  Future<void> _edit([LogbookEntry? entry]) async {
    final c = _class;
    if (c == null) return;
    final saved = await Navigator.of(context)
        .push<bool>(MaterialPageRoute(builder: (_) => LogbookFormScreen(groupId: c.id, className: c.name, entry: entry)));
    if (saved == true) await _loadEntries();
  }

  Future<void> _remove(LogbookEntry e) async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
          context: context,
          builder: (d) => AlertDialog(
            title: Text(l.lbkDeleteTitle),
            content: Text(l.lbkDeleteText),
            actions: [
              TextButton(onPressed: () => Navigator.pop(d, false), child: Text(l.commonCancel)),
              TextButton(onPressed: () => Navigator.pop(d, true), child: Text(l.commonDelete)),
            ],
          ),
        ) ==
        true;
    if (!ok) return;
    try {
      await _svc.remove(e.id);
      await _loadEntries();
    } catch (_) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.commonLoadError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final classes = _classes;
    Widget body;
    if (_error) {
      body = WinErrorState(message: l.commonLoadError, onRetry: _loadClasses);
    } else if (classes == null) {
      body = const WinLoading();
    } else if (classes.isEmpty) {
      body = WinEmptyState(icon: PhosphorIconsRegular.notebook, title: l.lbkNoClassTitle, message: widget.noClassText);
    } else {
      final entries = _entries;
      body = RefreshIndicator(
        onRefresh: _loadEntries,
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 96), children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: [
              for (final c in classes)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: WinChip(c.name, active: c.id == _class?.id, onTap: () {
                    setState(() => _class = c);
                    _loadEntries();
                  }),
                ),
            ]),
          ),
          if ((_class?.meta ?? '').isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(_class!.meta!, style: WinType.labelM(s.onMuted)),
            ),
          const SizedBox(height: 12),
          if (entries == null)
            const Padding(padding: EdgeInsets.only(top: 40), child: WinLoading())
          else if (entries.isEmpty)
            WinEmptyState(
              icon: PhosphorIconsRegular.notebook,
              title: l.lbkEmptyTitle,
              message: widget.canWrite ? l.lbkEmptyWrite : l.lbkEmptyRead,
              actionLabel: widget.canWrite ? l.lbkAdd : null,
              onAction: widget.canWrite ? _edit : null,
            )
          else
            for (final e in entries)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: LogbookEntryCard(
                  entry: e,
                  onTap: widget.canWrite && e.mine ? () => _edit(e) : null,
                  onDelete: e.mine || widget.canDeleteAll ? () => _remove(e) : null,
                ),
              ),
        ]),
      );
    }
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(l.lbkTitle)),
      floatingActionButton: !widget.canWrite || _class == null || (_entries ?? const []).isEmpty
          ? null
          : WinAIFabHidden(
              child: FloatingActionButton.extended(
                  onPressed: _edit, icon: const Icon(PhosphorIconsRegular.plus), label: Text(l.lbkAdd))),
      body: SafeArea(child: body),
    );
  }
}

/// Carte d'une séance : matière et date, contenu, travail à faire, auteur.
class LogbookEntryCard extends StatelessWidget {
  final LogbookEntry entry;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;
  const LogbookEntryCard({super.key, required this.entry, this.onTap, this.onDelete});

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final e = entry;
    return WinCard(
      onTap: onTap,
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('${timetableSubjectLabel(e.subject)} · ${WinFormat.dayMonth(e.lessonDate)}',
                style: WinType.titleS(s.onStrong)),
            const SizedBox(height: 4),
            Text(e.content, style: WinType.bodyS(s.onStrong)),
            if (e.homeworkText != null) ...[
              const SizedBox(height: 6),
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Icon(PhosphorIconsRegular.clipboardText, size: 16, color: WinColors.gold),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                      [
                        e.homeworkText!,
                        if (e.homeworkDue != null) l.lbkForDay(WinFormat.dayMonth(e.homeworkDue!)),
                      ].join(' · '),
                      style: WinType.bodyS(s.onStrong)),
                ),
              ]),
            ],
            if ([e.groupName, e.author].any((x) => (x ?? '').isNotEmpty)) ...[
              const SizedBox(height: 4),
              Text([e.groupName, e.author].where((x) => (x ?? '').isNotEmpty).join(' · '),
                  style: WinType.labelM(s.onMuted)),
            ],
          ]),
        ),
        if (onDelete != null)
          IconButton(
            tooltip: l.commonDelete,
            icon: Icon(PhosphorIconsRegular.trash, color: s.onMuted),
            onPressed: onDelete,
          ),
      ]),
    );
  }
}

/// Écrire ou modifier une séance : matière, date du cours, contenu, travail
/// à faire et date de rendu facultatifs.
class LogbookFormScreen extends StatefulWidget {
  final int groupId;
  final String className;
  final LogbookEntry? entry;
  const LogbookFormScreen({super.key, required this.groupId, required this.className, this.entry});

  @override
  State<LogbookFormScreen> createState() => _LogbookFormScreenState();
}

class _LogbookFormScreenState extends State<LogbookFormScreen> {
  late String _subject;
  late DateTime _date;
  DateTime? _due;
  late final TextEditingController _content;
  late final TextEditingController _homework;
  String? _problem;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final e = widget.entry;
    _subject = e?.subject ?? '';
    _date = e?.lessonDate ?? DateTime.now();
    _due = e?.homeworkDue;
    _content = TextEditingController(text: e?.content ?? '');
    _homework = TextEditingController(text: e?.homeworkText ?? '');
  }

  @override
  void dispose() {
    _content.dispose();
    _homework.dispose();
    super.dispose();
  }

  Future<DateTime?> _pickDate(DateTime initial) => showDatePicker(
        context: context,
        initialDate: initial,
        firstDate: DateTime.now().subtract(const Duration(days: 365)),
        lastDate: DateTime.now().add(const Duration(days: 365)),
      );

  Future<void> _save() async {
    final l = context.l10n;
    if (_subject.isEmpty) return setState(() => _problem = l.ttbNeedSubject);
    if (_content.text.trim().isEmpty) return setState(() => _problem = l.lbkNeedContent);
    setState(() {
      _problem = null;
      _saving = true;
    });
    final p = LogbookPayload(
        subject: _subject, lessonDate: _date, content: _content.text, homeworkText: _homework.text, homeworkDue: _due);
    try {
      final e = widget.entry;
      if (e == null) {
        await LogbookService.instance.create(widget.groupId, p);
      } else {
        await LogbookService.instance.update(e.id, p);
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.lbkSaved)));
      Navigator.of(context).pop(true);
    } catch (err) {
      if (mounted) setState(() => _problem = refusalMessage(err) ?? l.ttbSaveError);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final extra = _subject.isNotEmpty && !WinData.subjects.any((x) => x.nameFr == _subject) ? _subject : null;
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(widget.entry == null ? l.lbkAdd : l.lbkEditTitle)),
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 32), children: [
          Text(widget.className, style: WinType.titleS(s.onStrong)),
          const SizedBox(height: 14),
          Text(l.ttbSubject, style: WinType.labelM(s.onMuted)),
          const SizedBox(height: 6),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final sub in WinData.subjects.where((x) => x.id != 'autre'))
              WinChip(sub.short, active: _subject == sub.nameFr, onTap: () => setState(() => _subject = sub.nameFr)),
            if (extra != null) WinChip(extra, active: true),
          ]),
          const SizedBox(height: 14),
          WinButton('${l.lbkLessonDate} : ${WinFormat.dayMonth(_date)}',
              variant: WinButtonVariant.ghost,
              icon: PhosphorIconsRegular.calendarBlank, onTap: () async {
            final d = await _pickDate(_date);
            if (d != null) setState(() => _date = d);
          }),
          const SizedBox(height: 14),
          TextField(
            controller: _content,
            minLines: 3,
            maxLines: 8,
            maxLength: 2000,
            decoration: InputDecoration(labelText: l.lbkContent),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _homework,
            minLines: 1,
            maxLines: 4,
            maxLength: 1000,
            decoration: InputDecoration(labelText: l.lbkHomework),
            onChanged: (_) => setState(() {}),
          ),
          if (_homework.text.trim().isNotEmpty) ...[
            const SizedBox(height: 6),
            Wrap(spacing: 8, runSpacing: 8, children: [
              WinChip(l.lbkNoDue, active: _due == null, onTap: () => setState(() => _due = null)),
              WinChip(_due == null ? l.lbkDue : '${l.lbkDue} ${WinFormat.dayMonth(_due!)}',
                  active: _due != null, icon: PhosphorIconsRegular.calendarBlank, onTap: () async {
                final d = await _pickDate(_due ?? _date.add(const Duration(days: 1)));
                if (d != null) setState(() => _due = d);
              }),
            ]),
          ],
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

/// Fil de l'élève ou du parent (GET /logbook/mine) : travail à faire, puis
/// derniers cours, comme LogbookFeed du site.
class MyLogbookScreen extends StatefulWidget {
  final DateTime? now;
  const MyLogbookScreen({super.key, this.now});

  @override
  State<MyLogbookScreen> createState() => _MyLogbookScreenState();
}

class _MyLogbookScreenState extends State<MyLogbookScreen> {
  List<LogbookEntry>? _items;
  bool _error = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _error = false);
    try {
      final items = await LogbookService.instance.mine(days: 30);
      if (mounted) setState(() => _items = items);
    } catch (_) {
      if (mounted && _items == null) setState(() => _error = true);
    }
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
      body = WinEmptyState(icon: PhosphorIconsRegular.notebook, title: l.lbkEmptyTitle, message: l.lbkMineEmptyText);
    } else {
      final now = widget.now ?? DateTime.now();
      final todo = items.where((x) => x.isTodo(now)).toList()
        ..sort((a, b) => (a.homeworkDue ?? DateTime(9999)).compareTo(b.homeworkDue ?? DateTime(9999)));
      final recent = items.where((x) => !todo.contains(x)).toList();
      body = RefreshIndicator(
        onRefresh: _load,
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 32), children: [
          if (todo.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(2, 6, 2, 6),
              child: Text(l.lbkTodo, style: WinType.labelM(s.onMuted)),
            ),
            for (final e in todo)
              Padding(padding: const EdgeInsets.only(bottom: 8), child: LogbookEntryCard(entry: e)),
          ],
          if (recent.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(2, 10, 2, 6),
              child: Text(l.lbkRecent, style: WinType.labelM(s.onMuted)),
            ),
            for (final e in recent)
              Padding(padding: const EdgeInsets.only(bottom: 8), child: LogbookEntryCard(entry: e)),
          ],
        ]),
      );
    }
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(l.lbkTitle)),
      body: SafeArea(child: body),
    );
  }
}
