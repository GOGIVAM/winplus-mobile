import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../l10n/l10n.dart';
import '../services/institution_grades_service.dart';
import '../services/institution_service.dart';
import '../theme/win_colors.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_screen.dart';
import '../widgets/win_widgets.dart';
import 'report_results_screen.dart';

/// Notes du mode École (lot 4, étape 13b), comme InstitutionGrades du site :
/// année scolaire, périodes (séquences / trimestres), coefficients par classe
/// et saisie des notes de séquence.
class InstitutionGradesScreen extends StatefulWidget {
  const InstitutionGradesScreen({super.key});

  @override
  State<InstitutionGradesScreen> createState() => _InstitutionGradesScreenState();
}

class _InstitutionGradesScreenState extends State<InstitutionGradesScreen> {
  final _svc = InstitutionGradesService.instance;
  final _groupsSvc = InstitutionService.instance;

  List<SchoolYearRow>? _years;
  List<ApiGroup>? _groups;
  bool _error = false;

  ApiGroup? _group;
  List<GradingPeriod>? _periods;
  bool _loadingPeriods = false;

  SchoolYearRow? get _activeYear {
    for (final y in _years ?? const <SchoolYearRow>[]) {
      if (y.status == 'active') return y;
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _error = false);
    try {
      final years = await _svc.years();
      final groups = await _groupsSvc.getGroups();
      if (!mounted) return;
      setState(() {
        _years = years;
        _groups = groups;
      });
    } catch (_) {
      if (mounted && _years == null) setState(() => _error = true);
    }
  }

  void _toast(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _newYear() async {
    final l = context.l10n;
    final controller = TextEditingController();
    final mode = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.instGradesNewYear),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          WinTextField(
            label: l.instGradesYearLabel,
            hint: '2026-2027',
            controller: controller,
          ),
          const SizedBox(height: 8),
          Text(l.instGradesYearFormat, style: WinType.bodyM(WinTheme.of(c).onMuted)),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c), child: Text(l.commonCancel)),
          TextButton(onPressed: () => Navigator.pop(c, 'only'), child: Text(l.instGradesCreateOnly)),
          TextButton(onPressed: () => Navigator.pop(c, 'activate'), child: Text(l.instGradesCreateActivate)),
        ],
      ),
    );
    if (mode == null) return;
    final label = controller.text.trim();
    if (!RegExp(r'^\d{4}-\d{4}$').hasMatch(label)) {
      _toast(l.instGradesYearFormat);
      return;
    }
    try {
      await _svc.createYear(label, activate: mode == 'activate');
      final years = await _svc.years();
      if (mounted) setState(() => _years = years);
    } on InstitutionGradesException catch (e) {
      _toast(e.message);
    }
  }

  Future<void> _activateYear(SchoolYearRow y) async {
    try {
      await _svc.activateYear(y.id);
      final years = await _svc.years();
      if (mounted) {
        setState(() => _years = years);
        if (_group != null) _loadPeriods(_group!);
      }
    } on InstitutionGradesException catch (e) {
      _toast(e.message);
    }
  }

  Future<void> _selectGroup(ApiGroup g) async {
    setState(() {
      _group = g;
      _periods = null;
    });
    await _loadPeriods(g);
  }

  Future<void> _loadPeriods(ApiGroup g) async {
    if (_activeYear == null) {
      setState(() => _periods = const []);
      return;
    }
    setState(() => _loadingPeriods = true);
    try {
      final (_, periods) = await _svc.periods(g.id);
      if (mounted && _group?.id == g.id) setState(() => _periods = periods);
    } on InstitutionGradesException catch (e) {
      _toast(e.message);
    } finally {
      if (mounted) setState(() => _loadingPeriods = false);
    }
  }

  Future<void> _provision() async {
    final l = context.l10n;
    final g = _group;
    if (g == null) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.instGradesProvision),
        content: Text(l.instGradesProvisionConfirm),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.commonCancel)),
          TextButton(onPressed: () => Navigator.pop(c, true), child: Text(l.commonConfirm)),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await _svc.provisionPeriods(groupId: g.id);
      _toast(l.instGradesProvisioned);
      await _loadPeriods(g);
    } on InstitutionGradesException catch (e) {
      _toast(e.message);
    }
  }

  Future<void> _openCoefficients() async {
    final g = _group;
    if (g == null) return;
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => GradeCoefficientsScreen(group: g),
    ));
  }

  Future<void> _openSheet(GradingPeriod p) async {
    final g = _group;
    if (g == null) return;
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => GradeSheetScreen(group: g, period: p),
    ));
  }

  String _statusLabel(String status) {
    final l = context.l10n;
    switch (status) {
      case 'active':
        return l.instGradesStatusActive;
      case 'archived':
        return l.instGradesStatusArchived;
      default:
        return l.instGradesStatusUpcoming;
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    Widget body;
    if (_error) {
      body = WinErrorState(message: l.commonLoadError, onRetry: _load);
    } else if (_years == null || _groups == null) {
      body = const WinLoading();
    } else {
      body = RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
          children: [
            WinSectionHeader(l.instGradesYearSection,
                action: l.instGradesNewYear, onAction: _newYear),
            const SizedBox(height: 8),
            _yearsCard(s, l),
            const SizedBox(height: 20),
            WinSectionHeader(l.instGradesClassSection),
            const SizedBox(height: 8),
            _classPicker(s, l),
            const SizedBox(height: 12),
            if (_group != null) _periodsCard(s, l),
            if (_group != null && (_periods ?? const <GradingPeriod>[]).any((p) => p.isSequence)) ...[
              const SizedBox(height: 20),
              WinSectionHeader(l.rcSection),
              const SizedBox(height: 8),
              _resultsCard(s, l),
            ],
          ],
        ),
      );
    }
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(l.instGradesTitle)),
      body: SafeArea(child: body),
    );
  }

  Future<void> _openResults(int? periodId, String title) async {
    final g = _group;
    if (g == null) return;
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => ReportResultsScreen(group: g, periodId: periodId, title: title),
    ));
  }

  /// Moyennes, rang et bulletins (étapes 13c/d/e) : trimestres, séquences, bilan annuel.
  Widget _resultsCard(WinScheme s, AppLocalizations l) {
    final periods = _periods ?? const <GradingPeriod>[];
    int byOrdinal(GradingPeriod a, GradingPeriod b) => a.ordinal.compareTo(b.ordinal);
    final terms = periods.where((p) => p.kind == 'term').toList()..sort(byOrdinal);
    final sequences = periods.where((p) => p.isSequence).toList()..sort(byOrdinal);
    final rows = <(int?, String, String)>[
      for (final t in terms) (t.id, t.name, l.rcTermMeta),
      for (final q in sequences) (q.id, q.name, l.rcSequenceMeta),
      (null, l.rcAnnual, _activeYear?.label ?? ''),
    ];
    return WinCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(l.rcSectionHint, style: WinType.bodyM(s.onMuted)),
        const SizedBox(height: 8),
        for (var i = 0; i < rows.length; i++) ...[
          if (i > 0) const WinDivider(),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(rows[i].$2, style: WinType.bodyL(s.onStrong).copyWith(fontWeight: FontWeight.w600)),
                  if (rows[i].$3.isNotEmpty) Text(rows[i].$3, style: WinType.labelM(s.onFaint)),
                ]),
              ),
              WinButton(l.rcOpen,
                  small: true,
                  variant: WinButtonVariant.ghost,
                  icon: PhosphorIconsRegular.medal,
                  onTap: () => _openResults(rows[i].$1, rows[i].$2)),
            ]),
          ),
        ],
      ]),
    );
  }

  Widget _yearsCard(WinScheme s, AppLocalizations l) {
    final years = _years ?? const <SchoolYearRow>[];
    if (years.isEmpty) {
      return WinCard(child: Text(l.instGradesNoYear, style: WinType.bodyM(s.onMuted)));
    }
    return WinCard(
      child: Column(children: [
        for (var i = 0; i < years.length; i++) ...[
          if (i > 0) const WinDivider(),
          Row(children: [
            Expanded(
              child: Text(years[i].label,
                  style: WinType.bodyL(s.onStrong).copyWith(fontWeight: FontWeight.w600)),
            ),
            WinBadge(_statusLabel(years[i].status)),
            if (years[i].status != 'active') ...[
              const SizedBox(width: 8),
              WinButton(l.instGradesActivate,
                  small: true,
                  variant: WinButtonVariant.ghost,
                  onTap: () => _activateYear(years[i])),
            ],
          ]),
        ],
      ]),
    );
  }

  Widget _classPicker(WinScheme s, AppLocalizations l) {
    final groups = _groups ?? const <ApiGroup>[];
    if (groups.isEmpty) {
      return WinCard(child: Text(l.instGradesNoClasses, style: WinType.bodyM(s.onMuted)));
    }
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final g in groups)
          WinChip(g.name, active: _group?.id == g.id, onTap: () => _selectGroup(g)),
      ],
    );
  }

  Widget _periodsCard(WinScheme s, AppLocalizations l) {
    if (_activeYear == null) {
      return WinCard(
        child: Row(children: [
          Icon(PhosphorIconsRegular.warning, color: s.onMuted, size: 18),
          const SizedBox(width: 8),
          Expanded(child: Text(l.instGradesNoActiveYear, style: WinType.bodyM(s.onMuted))),
        ]),
      );
    }
    final periods = _periods;
    final sequences = (periods ?? const <GradingPeriod>[])
        .where((p) => p.isSequence)
        .toList()
      ..sort((a, b) => a.ordinal.compareTo(b.ordinal));
    return WinCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Expanded(
            child: Text(_group!.name,
                style: WinType.headlineS(s.onStrong)),
          ),
          WinButton(l.instGradesCoefficients,
              small: true,
              variant: WinButtonVariant.ghost,
              icon: PhosphorIconsRegular.sliders,
              onTap: _openCoefficients),
        ]),
        const SizedBox(height: 12),
        if (_loadingPeriods || periods == null)
          const Padding(padding: EdgeInsets.symmetric(vertical: 8), child: WinLoading(rows: 2))
        else if (sequences.isEmpty) ...[
          Text(l.instGradesNoPeriods, style: WinType.bodyM(s.onMuted)),
          const SizedBox(height: 12),
          WinButton(l.instGradesProvision,
              block: true, icon: PhosphorIconsRegular.plusCircle, onTap: _provision),
        ] else
          for (var i = 0; i < sequences.length; i++) ...[
            if (i > 0) const WinDivider(),
            Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(sequences[i].name,
                      style: WinType.bodyL(s.onStrong).copyWith(fontWeight: FontWeight.w600)),
                  Text(
                      sequences[i].scope == 'class'
                          ? l.instGradesScopeClass
                          : l.instGradesScopeInstitution,
                      style: WinType.labelM(s.onFaint)),
                ]),
              ),
              WinButton(l.instGradesEnter,
                  small: true,
                  icon: PhosphorIconsRegular.pencilSimple,
                  onTap: () => _openSheet(sequences[i])),
            ]),
          ],
      ]),
    );
  }
}

/// Coefficients d'une classe : modèle par défaut à ajuster puis enregistrer.
class GradeCoefficientsScreen extends StatefulWidget {
  final ApiGroup group;
  const GradeCoefficientsScreen({super.key, required this.group});

  @override
  State<GradeCoefficientsScreen> createState() => _GradeCoefficientsScreenState();
}

class _GradeCoefficientsScreenState extends State<GradeCoefficientsScreen> {
  final _svc = InstitutionGradesService.instance;
  List<_CoeffRow>? _rows;
  bool _suggested = false;
  bool _error = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _error = false);
    try {
      final set = await _svc.coefficients(widget.group.id);
      if (!mounted) return;
      setState(() {
        _suggested = set.suggested;
        _rows = set.items.map((i) => _CoeffRow(i.subject, i.coefficient)).toList();
      });
    } catch (_) {
      if (mounted && _rows == null) setState(() => _error = true);
    }
  }

  void _toast(String m) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));
  }

  Future<void> _save() async {
    final l = context.l10n;
    final rows = _rows ?? const <_CoeffRow>[];
    final items = <({String subject, double coefficient})>[];
    for (final r in rows) {
      final subject = r.subject.text.trim();
      final coef = double.tryParse(r.coefficient.text.trim().replaceAll(',', '.'));
      if (subject.isEmpty) continue;
      if (coef == null || coef <= 0 || coef > 20) {
        _toast(l.instGradesCoeffRange);
        return;
      }
      items.add((subject: subject, coefficient: coef));
    }
    if (items.isEmpty) {
      _toast(l.instGradesCoeffEmpty);
      return;
    }
    setState(() => _saving = true);
    try {
      await _svc.setCoefficients(widget.group.id, items);
      if (mounted) {
        _toast(l.instGradesCoeffSaved);
        Navigator.of(context).pop();
      }
    } on InstitutionGradesException catch (e) {
      _toast(e.message);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final rows = _rows;
    Widget body;
    if (_error) {
      body = WinErrorState(message: l.commonLoadError, onRetry: _load);
    } else if (rows == null) {
      body = const WinLoading();
    } else {
      body = ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 110),
        children: [
          if (_suggested)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: WinAlert(l.instGradesCoeffHint),
            ),
          for (var i = 0; i < rows.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(children: [
                Expanded(
                  flex: 3,
                  child: WinTextField(
                      hint: l.instGradesSubject, controller: rows[i].subject),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 92,
                  child: WinTextField(
                    hint: l.instGradesCoefficient,
                    controller: rows[i].coefficient,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  ),
                ),
                WinCircleIconButton(
                  icon: PhosphorIconsRegular.trash,
                  iconColor: WinColors.error,
                  onTap: () => setState(() => rows.removeAt(i)),
                ),
              ]),
            ),
          const SizedBox(height: 4),
          WinButton(l.instGradesAddSubject,
              variant: WinButtonVariant.ghost,
              icon: PhosphorIconsRegular.plus,
              onTap: () => setState(() => rows.add(_CoeffRow('', 1)))),
        ],
      );
    }
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(l.instGradesCoeffTitle)),
      bottomNavigationBar: rows == null
          ? null
          : SafeArea(
              minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: WinButton(l.commonSave, block: true, loading: _saving, onTap: _save),
            ),
      body: SafeArea(child: body),
    );
  }
}

class _CoeffRow {
  final TextEditingController subject;
  final TextEditingController coefficient;
  _CoeffRow(String subject, double coef)
      : subject = TextEditingController(text: subject),
        coefficient = TextEditingController(text: _fmt(coef));

  static String _fmt(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();
}

/// Saisie des notes d'une séquence : élèves (lignes) × matières (colonnes),
/// note sur 20 (vide = effacée).
class GradeSheetScreen extends StatefulWidget {
  final ApiGroup group;
  final GradingPeriod period;
  const GradeSheetScreen({super.key, required this.group, required this.period});

  @override
  State<GradeSheetScreen> createState() => _GradeSheetScreenState();
}

class _GradeSheetScreenState extends State<GradeSheetScreen> {
  final _svc = InstitutionGradesService.instance;
  GradesGrid? _grid;
  bool _error = false;
  bool _saving = false;

  // (studentId, subject) -> contrôleur de la note.
  final Map<String, TextEditingController> _cells = {};

  String _key(int studentId, String subject) => '$studentId|$subject';

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    for (final c in _cells.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _error = false);
    try {
      final grid = await _svc.grid(widget.group.id, widget.period.id);
      if (!mounted) return;
      for (final c in _cells.values) {
        c.dispose();
      }
      _cells.clear();
      for (final st in grid.students) {
        for (final sub in grid.subjects) {
          final score = st.grades.firstWhere(
            (g) => g.subject == sub.subject,
            orElse: () => const SubjectScore('', null),
          );
          _cells[_key(st.studentId, sub.subject)] =
              TextEditingController(text: score.score == null ? '' : _fmt(score.score!));
        }
      }
      setState(() => _grid = grid);
    } catch (_) {
      if (mounted && _grid == null) setState(() => _error = true);
    }
  }

  static String _fmt(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();

  void _toast(String m) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));
  }

  Future<void> _save() async {
    final l = context.l10n;
    final grid = _grid;
    if (grid == null) return;
    final items = <({int studentId, String subject, double? score})>[];
    for (final st in grid.students) {
      for (final sub in grid.subjects) {
        final text = _cells[_key(st.studentId, sub.subject)]?.text.trim() ?? '';
        double? score;
        if (text.isNotEmpty) {
          score = double.tryParse(text.replaceAll(',', '.'));
          if (score == null || score < 0 || score > 20) {
            _toast(l.instGradesScoreRange);
            return;
          }
        }
        items.add((studentId: st.studentId, subject: sub.subject, score: score));
      }
    }
    if (items.isEmpty) return;
    setState(() => _saving = true);
    try {
      await _svc.saveGrades(widget.group.id, widget.period.id, items);
      if (mounted) {
        _toast(l.instGradesSaved);
        Navigator.of(context).pop();
      }
    } on InstitutionGradesException catch (e) {
      _toast(e.message);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final grid = _grid;
    Widget body;
    if (_error) {
      body = WinErrorState(message: l.commonLoadError, onRetry: _load);
    } else if (grid == null) {
      body = const WinLoading();
    } else if (grid.subjects.isEmpty) {
      body = WinEmptyState(
        icon: PhosphorIconsRegular.sliders,
        title: l.instGradesNoSubjects,
      );
    } else {
      body = ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 110),
        children: [
          Text(widget.period.name, style: WinType.headlineS(s.onStrong)),
          const SizedBox(height: 12),
          for (final st in grid.students)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: WinCard(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(st.name,
                      style: WinType.bodyL(s.onStrong).copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 10),
                  for (final sub in grid.subjects)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(children: [
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(sub.subject, style: WinType.bodyM(s.onStrong)),
                            Text(l.instGradesCoefShort(_fmt(sub.coefficient)),
                                style: WinType.labelM(s.onFaint)),
                          ]),
                        ),
                        SizedBox(
                          width: 84,
                          child: WinTextField(
                            hint: '/20',
                            controller: _cells[_key(st.studentId, sub.subject)],
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          ),
                        ),
                      ]),
                    ),
                ]),
              ),
            ),
        ],
      );
    }
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(l.instGradesSheetTitle)),
      bottomNavigationBar: grid == null || grid.subjects.isEmpty
          ? null
          : SafeArea(
              minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: WinButton(l.commonSave, block: true, loading: _saving, onTap: _save),
            ),
      body: SafeArea(child: body),
    );
  }
}
