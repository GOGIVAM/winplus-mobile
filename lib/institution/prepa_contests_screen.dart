import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../l10n/l10n.dart';
import '../services/institution_exams_service.dart';
import '../services/institution_service.dart';
import '../services/prepa_contests_service.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_screen.dart';
import '../widgets/win_subject_picker.dart';
import '../widgets/win_widgets.dart';
import 'prepa_fees_screen.dart';
import 'prepa_results_screen.dart';

/// Note sur 20 à deux décimales au plus : « 14,67 » / « 14.67 » ; « – » sans valeur.
String contestMark(double? v) {
  if (v == null) return '–';
  final r = (v * 100).round() / 100;
  var s = r == r.roundToDouble() ? r.round().toString() : r.toStringAsFixed(2).replaceFirst(RegExp(r'0$'), '');
  if (!L10n.isEn) s = s.replaceAll('.', ',');
  return s;
}

double? _num(String s) => s.trim().isEmpty ? null : double.tryParse(s.trim().replaceAll(',', '.'));

/// Résultat d'une ligne : admissible, non admissible, éliminé, absent, copie attendue.
(String, BadgeColor) contestStatus(AppLocalizations l, ContestRow r) => switch (r.status) {
      'absent' => (l.pcStatusAbsent, BadgeColor.error),
      'pending' => (l.pcStatusPending, BadgeColor.warn),
      _ => r.admissible
          ? (l.pcAdmissible, BadgeColor.success)
          : r.eliminated
              ? (l.pcEliminated, BadgeColor.error)
              : (l.pcNotAdmissible, BadgeColor.blue),
    };

Future<bool> _confirm(BuildContext context, String title, String text, String action) async =>
    await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(title),
        content: Text(text),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(c.l10n.commonCancel)),
          TextButton(onPressed: () => Navigator.pop(c, true), child: Text(action)),
        ],
      ),
    ) ==
    true;

/// Concours blancs de l'établissement en mode prépa (lot 3 étape 10), comme
/// le site : liste, création, classement, saisie des notes, publication.
class PrepaContestsScreen extends StatefulWidget {
  const PrepaContestsScreen({super.key});
  @override
  State<PrepaContestsScreen> createState() => _PrepaContestsScreenState();
}

class _PrepaContestsScreenState extends State<PrepaContestsScreen> {
  List<ContestSummary>? _items;
  bool _error = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _error = false);
    try {
      final items = await PrepaContestsService.instance.list();
      if (mounted) setState(() => _items = items);
    } catch (_) {
      if (mounted && _items == null) setState(() => _error = true);
    }
  }

  Future<void> _create() async {
    final id = await Navigator.of(context).push<int>(MaterialPageRoute(builder: (_) => const PrepaContestFormScreen()));
    if (id == null || !mounted) return;
    await _load();
    if (mounted && id > 0) await _open(id);
  }

  Future<void> _open(int id) async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => PrepaContestScreen(contestId: id)));
    if (mounted) await _load();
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
          icon: PhosphorIconsRegular.medal, title: l.pcEmptyTitle, message: l.pcEmptyText, actionLabel: l.pcNew, onAction: _create);
    } else {
      body = RefreshIndicator(
        onRefresh: _load,
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
          for (final c in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: WinCard(
                onTap: () => _open(c.id),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(child: Text(c.title, style: WinType.titleS(s.onStrong))),
                    const SizedBox(width: 8),
                    WinBadge(c.published ? l.pcPublished : l.pcNotPublished,
                        color: c.published ? BadgeColor.success : BadgeColor.warn),
                  ]),
                  const SizedBox(height: 2),
                  Text(
                      [
                        if (c.groups.isNotEmpty) c.groups.join(', '),
                        l.pcPapers(c.papers),
                        l.pcCandidates(c.candidates),
                        if (c.admitCount != null) l.pcPlaces(c.admitCount!),
                      ].join(' · '),
                      style: WinType.labelM(s.onMuted)),
                ]),
              ),
            ),
          WinButton(l.pcNew, block: true, variant: WinButtonVariant.outline, icon: PhosphorIconsRegular.plus, onTap: _create),
        ]),
      );
    }
    return Scaffold(
        backgroundColor: s.bg,
        appBar: AppBar(title: Text(l.pcTitle), actions: [
          // Lot 3 étape 11 : progression, résultats réels et taux de réussite.
          TextButton.icon(
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PrepaResultsScreen())),
              icon: const Icon(PhosphorIconsRegular.trophy),
              label: Text(l.rrShort)),
          // Lot 3 étape 12 : frais de session.
          TextButton.icon(
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PrepaFeesScreen())),
              icon: const Icon(PhosphorIconsRegular.money),
              label: Text(l.pfShort)),
        ]),
        body: SafeArea(child: body));
  }
}

class _PaperDraft {
  String subject = '';
  double coefficient = 1;
  double maxMark = 20;
  int? mockExamId;
}

/// Créer un concours blanc : titre, sessions, épreuves (matière, coefficient,
/// barème ou examen blanc en ligne), places, seuil et note éliminatoire.
/// Revient avec l'identifiant créé.
class PrepaContestFormScreen extends StatefulWidget {
  const PrepaContestFormScreen({super.key});
  @override
  State<PrepaContestFormScreen> createState() => _PrepaContestFormScreenState();
}

class _PrepaContestFormScreenState extends State<PrepaContestFormScreen> {
  static const coefficients = [1.0, 2.0, 3.0, 4.0, 5.0, 6.0];
  static const scales = [20.0, 40.0, 100.0];
  final _title = TextEditingController();
  final _places = TextEditingController();
  final _pass = TextEditingController();
  final _elim = TextEditingController();
  List<ApiGroup>? _groups;
  List<MockExam> _mocks = const [];
  final Set<int> _selected = {};
  final List<_PaperDraft> _papers = [_PaperDraft()];
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    InstitutionService.instance.getGroups().then((g) {
      if (mounted) setState(() => _groups = g);
    }).catchError((_) {
      if (mounted) setState(() => _groups = const []);
    });
    InstitutionExamsService.instance.mockExams().then((m) {
      if (mounted) setState(() => _mocks = m);
    }).catchError((_) {});
  }

  @override
  void dispose() {
    _title.dispose();
    _places.dispose();
    _pass.dispose();
    _elim.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l = context.l10n;
    String? error;
    if (_title.text.trim().isEmpty) {
      error = l.pcNeedTitle;
    } else if (_selected.isEmpty) {
      error = l.pcNeedSession;
    } else if (_papers.any((p) => p.subject.isEmpty)) {
      error = l.pcNeedSubject;
    }
    setState(() => _error = error);
    if (error != null) return;
    setState(() => _saving = true);
    try {
      final id = await PrepaContestsService.instance.create(
        title: _title.text.trim(),
        groupIds: _selected.toList(),
        papers: [
          for (final p in _papers)
            NewContestPaper(subject: p.subject, coefficient: p.coefficient, maxMark: p.maxMark, mockExamId: p.mockExamId),
        ],
        admitCount: _num(_places.text)?.round(),
        passMark: _num(_pass.text),
        eliminatoryMark: _num(_elim.text),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.pcCreated)));
      Navigator.of(context).pop(id);
    } on PrepaContestsException catch (e) {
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
      appBar: AppBar(title: Text(l.pcNew)),
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
          label(l.pcTitleLabel),
          TextField(controller: _title, maxLength: 200, decoration: InputDecoration(hintText: l.pcTitleHint)),
          label(l.pcSessions),
          if (groups == null)
            const WinLoading()
          else
            Wrap(spacing: 8, runSpacing: 6, children: [
              for (final g in groups)
                WinChip(g.name,
                    active: _selected.contains(g.id),
                    onTap: () => setState(() => _selected.contains(g.id) ? _selected.remove(g.id) : _selected.add(g.id))),
            ]),
          for (var i = 0; i < _papers.length; i++) ...[
            label(l.pcPaperN(i + 1)),
            WinCard(
              padding: const EdgeInsets.all(12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                WinSubjectPicker(value: _papers[i].subject, onChanged: (v) => setState(() => _papers[i].subject = v)),
                const SizedBox(height: 10),
                Text(l.pcCoefficient, style: WinType.labelM(s.onMuted)),
                const SizedBox(height: 4),
                Wrap(spacing: 6, runSpacing: 6, children: [
                  for (final c in coefficients)
                    WinChip(contestMark(c),
                        active: _papers[i].coefficient == c, onTap: () => setState(() => _papers[i].coefficient = c)),
                ]),
                const SizedBox(height: 10),
                Text(l.pcHow, style: WinType.labelM(s.onMuted)),
                const SizedBox(height: 4),
                Wrap(spacing: 6, runSpacing: 6, children: [
                  for (final m in scales)
                    WinChip(l.pcOnPaper(contestMark(m)),
                        active: _papers[i].mockExamId == null && _papers[i].maxMark == m,
                        onTap: () => setState(() {
                              _papers[i].mockExamId = null;
                              _papers[i].maxMark = m;
                            })),
                  for (final e in _mocks)
                    WinChip(l.pcOnline(e.title),
                        active: _papers[i].mockExamId == e.id, onTap: () => setState(() => _papers[i].mockExamId = e.id)),
                ]),
                if (_papers.length > 1)
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(onPressed: () => setState(() => _papers.removeAt(i)), child: Text(l.pcRemovePaper)),
                  ),
              ]),
            ),
          ],
          const SizedBox(height: 8),
          if (_papers.length < 12)
            WinButton(l.pcAddPaper,
                small: true, variant: WinButtonVariant.ghost, icon: PhosphorIconsRegular.plus, onTap: () => setState(() => _papers.add(_PaperDraft()))),
          label(l.pcRules),
          TextField(controller: _places, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: l.pcPlacesLabel)),
          const SizedBox(height: 8),
          TextField(
              controller: _pass,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: l.pcPassMark)),
          const SizedBox(height: 8),
          TextField(
              controller: _elim,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: l.pcEliminatory)),
          if (_error != null) ...[
            const SizedBox(height: 10),
            WinAlert(_error!, type: BadgeColor.error),
          ],
          const SizedBox(height: 16),
          WinButton(l.pcCreate, block: true, loading: _saving, onTap: _saving ? null : _save),
        ]),
      ),
    );
  }
}

/// Un concours blanc : chiffres, épreuves (saisir les notes), classement ;
/// publier les résultats, supprimer.
class PrepaContestScreen extends StatefulWidget {
  final int contestId;
  const PrepaContestScreen({super.key, required this.contestId});
  @override
  State<PrepaContestScreen> createState() => _PrepaContestScreenState();
}

class _PrepaContestScreenState extends State<PrepaContestScreen> {
  ContestDetail? _c;
  bool _error = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final c = await PrepaContestsService.instance.get(widget.contestId);
      if (mounted) setState(() => _c = c);
    } catch (_) {
      if (mounted && _c == null) setState(() => _error = true);
    }
  }

  Future<void> _marks(ContestPaper p) async {
    final saved = await Navigator.of(context).push<bool>(
        MaterialPageRoute(builder: (_) => PrepaContestMarksScreen(contest: _c!, paper: p)));
    if (saved == true) await _load();
  }

  Future<void> _publish() async {
    final l = context.l10n;
    if (!await _confirm(context, l.pcPublish, l.pcPublishConfirm, l.pcPublish)) return;
    setState(() => _busy = true);
    try {
      await PrepaContestsService.instance.publish(widget.contestId);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.pcPublishedDone)));
      await _load();
    } on PrepaContestsException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _delete() async {
    final l = context.l10n;
    if (!await _confirm(context, l.pcDelete, l.pcDeleteConfirm, l.pcDelete)) return;
    setState(() => _busy = true);
    try {
      await PrepaContestsService.instance.delete(widget.contestId);
      if (mounted) Navigator.of(context).pop();
    } on PrepaContestsException catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final c = _c;
    Widget body;
    if (_error) {
      body = WinErrorState(message: l.commonLoadError, onRetry: _load);
    } else if (c == null) {
      body = const WinLoading();
    } else {
      final rules = [
        if (c.admitCount != null) l.pcPlaces(c.admitCount!),
        if (c.passMark != null) l.pcPassMeta(contestMark(c.passMark)),
        if (c.eliminatoryMark != null) l.pcElimMeta(contestMark(c.eliminatoryMark)),
      ];
      body = RefreshIndicator(
        onRefresh: _load,
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
          Text(rules.isEmpty ? l.pcNoRules : rules.join(' · '), style: WinType.labelM(s.onMuted)),
          const SizedBox(height: 10),
          WinCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l.pcKpiRanked(c.ranked, c.candidates), style: WinType.titleS(s.onStrong)),
              Text(l.pcKpiAdmissible(c.admissible), style: WinType.labelM(s.onStrong)),
              if (c.admissionBar != null) Text(l.pcKpiBar(contestMark(c.admissionBar)), style: WinType.labelM(s.onMuted)),
              const SizedBox(height: 6),
              WinBadge(c.published ? l.pcPublished : l.pcNotPublished, color: c.published ? BadgeColor.success : BadgeColor.warn),
            ]),
          ),
          const SizedBox(height: 16),
          Text(l.pcPapersTitle, style: WinType.titleM(s.onStrong)),
          const SizedBox(height: 8),
          for (final p in c.papers)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: WinCard(
                padding: const EdgeInsets.all(12),
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('${p.subject} · ${l.pcCoef(contestMark(p.coefficient))}', style: WinType.titleS(s.onStrong)),
                      Text(
                          [
                            p.online ? l.pcOnline(p.mockExamTitle ?? '') : l.pcOnPaper(contestMark(p.maxMark)),
                            l.pcAverage(contestMark(c.paperAverages[p.id])),
                          ].join(' · '),
                          style: WinType.labelM(s.onMuted)),
                    ]),
                  ),
                  const SizedBox(width: 8),
                  WinButton(l.pcEnterMarks, small: true, variant: WinButtonVariant.outline, onTap: () => _marks(p)),
                ]),
              ),
            ),
          const SizedBox(height: 8),
          Text(l.pcRanking, style: WinType.titleM(s.onStrong)),
          const SizedBox(height: 8),
          if (c.rows.isEmpty) Text(l.pcNoCandidate, style: WinType.bodyM(s.onMuted)),
          for (final r in c.rows)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: WinCard(
                padding: const EdgeInsets.all(12),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    SizedBox(width: 32, child: Text(r.rank == null ? '–' : '${r.rank}', style: WinType.titleM(s.primary))),
                    Expanded(child: Text(r.name, style: WinType.titleS(s.onStrong))),
                    Text(r.average != null ? '${contestMark(r.average)}/20' : l.pcPartial(contestMark(r.partialAverage)),
                        style: WinType.titleS(s.onStrong)),
                  ]),
                  const SizedBox(height: 4),
                  Text(
                      [
                        for (final p in c.papers)
                          '${p.subject} ${r.markOf(p.id)?.absent == true ? l.pcAbs : contestMark(r.markOf(p.id)?.mark)}',
                      ].join(' · '),
                      style: WinType.labelM(s.onMuted)),
                  const SizedBox(height: 6),
                  WinBadge(contestStatus(l, r).$1, color: contestStatus(l, r).$2),
                ]),
              ),
            ),
          const SizedBox(height: 12),
          if (!c.published)
            WinButton(l.pcPublish,
                block: true, icon: PhosphorIconsRegular.paperPlaneTilt, loading: _busy, onTap: _busy || c.ranked == 0 ? null : _publish),
          const SizedBox(height: 8),
          WinButton(l.pcDelete, block: true, variant: WinButtonVariant.ghost, onTap: _busy ? null : _delete),
        ]),
      );
    }
    return Scaffold(backgroundColor: s.bg, appBar: AppBar(title: Text(c?.title ?? l.pcTitle)), body: SafeArea(child: body));
  }
}

/// Saisie des notes d'une épreuve sur son barème : une note par candidat ou
/// absent ; vide = effacée (la copie en ligne reprend la main).
class PrepaContestMarksScreen extends StatefulWidget {
  final ContestDetail contest;
  final ContestPaper paper;
  const PrepaContestMarksScreen({super.key, required this.contest, required this.paper});
  @override
  State<PrepaContestMarksScreen> createState() => _PrepaContestMarksScreenState();
}

class _PrepaContestMarksScreenState extends State<PrepaContestMarksScreen> {
  final Map<int, TextEditingController> _marks = {};
  final Map<int, bool> _absent = {};
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final p = widget.paper;
    for (final r in widget.contest.rows) {
      final m = r.markOf(p.id);
      // Saisie sur le barème ; une copie en ligne n'est pas recopiée.
      final entered = m != null && m.source == 'entered' && m.mark != null ? contestMark(m.mark! / 20 * p.maxMark) : '';
      _marks[r.studentId] = TextEditingController(text: entered);
      _absent[r.studentId] = m?.absent ?? false;
    }
  }

  @override
  void dispose() {
    for (final c in _marks.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await PrepaContestsService.instance.setMarks(widget.contest.id, widget.paper.id, [
        for (final r in widget.contest.rows)
          (studentId: r.studentId, mark: _num(_marks[r.studentId]!.text), absent: _absent[r.studentId] ?? false),
      ]);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.pcMarksSaved)));
      Navigator.of(context).pop(true);
    } on PrepaContestsException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final p = widget.paper;
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(l.pcMarksTitle(p.subject))),
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
          Text(p.online ? l.pcMarksOnlineHint : l.pcMarksHint(contestMark(p.maxMark)), style: WinType.labelM(s.onMuted)),
          const SizedBox(height: 10),
          for (final r in widget.contest.rows)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(children: [
                Expanded(child: Text(r.name, style: WinType.bodyM(s.onStrong))),
                SizedBox(
                  width: 90,
                  child: TextField(
                    key: ValueKey('note-${r.studentId}'),
                    controller: _marks[r.studentId],
                    enabled: !(_absent[r.studentId] ?? false),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(hintText: '/${contestMark(p.maxMark)}', isDense: true),
                  ),
                ),
                const SizedBox(width: 6),
                WinChip(l.pcAbsent,
                    active: _absent[r.studentId] ?? false,
                    onTap: () => setState(() => _absent[r.studentId] = !(_absent[r.studentId] ?? false))),
              ]),
            ),
          if (_error != null) ...[
            const SizedBox(height: 10),
            WinAlert(_error!, type: BadgeColor.error),
          ],
          const SizedBox(height: 16),
          WinButton(l.pcSaveMarks, block: true, loading: _saving, onTap: _saving ? null : _save),
        ]),
      ),
    );
  }
}
