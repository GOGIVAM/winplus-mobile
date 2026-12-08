import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../l10n/l10n.dart';
import '../services/institution_absences_service.dart';
import '../services/institution_service.dart';
import '../theme/win_colors.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_screen.dart';
import '../widgets/win_widgets.dart';

/// Registre des absences du mode École (lot 4, étape 14), comme
/// InstitutionAbsences du site : classe, période (année active par défaut),
/// totaux par élève, détail des absences, justification a posteriori.
class InstitutionAbsencesScreen extends StatefulWidget {
  const InstitutionAbsencesScreen({super.key});

  @override
  State<InstitutionAbsencesScreen> createState() => _InstitutionAbsencesScreenState();
}

class _InstitutionAbsencesScreenState extends State<InstitutionAbsencesScreen> {
  final _svc = InstitutionAbsencesService.instance;
  final _groupsSvc = InstitutionService.instance;

  List<ApiGroup>? _groups;
  bool _error = false;
  ApiGroup? _group;
  DateTimeRange? _range;
  AbsenceRegister? _data;
  bool _loading = false;
  bool _onlyUnjustified = false;
  String? _busyKey;

  @override
  void initState() {
    super.initState();
    _loadGroups();
  }

  Future<void> _loadGroups() async {
    setState(() => _error = false);
    try {
      final groups = await _groupsSvc.getGroups();
      if (mounted) setState(() => _groups = groups);
    } catch (_) {
      if (mounted && _groups == null) setState(() => _error = true);
    }
  }

  void _toast(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _load() async {
    final g = _group;
    if (g == null) return;
    setState(() => _loading = true);
    try {
      final data = await _svc.register(g.id, from: _range?.start, to: _range?.end);
      if (mounted && _group?.id == g.id) setState(() => _data = data);
    } on InstitutionAbsencesException catch (e) {
      _toast(e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _selectGroup(ApiGroup g) {
    setState(() {
      _group = g;
      _data = null;
    });
    _load();
  }

  Future<void> _pickRange() async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 2),
      lastDate: DateTime(now.year + 1, 12, 31),
      initialDateRange: _range,
    );
    if (picked == null) return;
    setState(() => _range = picked);
    _load();
  }

  void _clearRange() {
    setState(() => _range = null);
    _load();
  }

  String _date(DateTime? d) => d == null ? '' : MaterialLocalizations.of(context).formatMediumDate(d);

  Future<void> _justify(AbsenceEntry a) async {
    final l = context.l10n;
    final controller = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.instAbsJustifyTitle(a.studentName ?? '')),
        content: WinTextField(
          label: l.instAbsReasonLabel,
          hint: l.instAbsReasonHint,
          controller: controller,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.commonCancel)),
          TextButton(onPressed: () => Navigator.pop(c, true), child: Text(l.instAbsJustify)),
        ],
      ),
    );
    if (ok != true) return;
    await _save(a, true, controller.text);
  }

  Future<void> _unjustify(AbsenceEntry a) async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.instAbsUnjustifyTitle),
        content: Text(l.instAbsUnjustifyText(a.studentName ?? '')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.commonCancel)),
          TextButton(onPressed: () => Navigator.pop(c, true), child: Text(l.commonConfirm)),
        ],
      ),
    );
    if (ok == true) await _save(a, false, null);
  }

  Future<void> _save(AbsenceEntry a, bool justified, String? reason) async {
    final ref = a.sessionRef;
    if (ref == null) return;
    final l = context.l10n;
    setState(() => _busyKey = '$ref-${a.studentId}');
    try {
      await _svc.justify(ref, a.studentId, justified: justified, reason: reason);
      _toast(justified ? l.instAbsJustifiedDone : l.instAbsUnjustifiedDone);
      await _load();
    } on InstitutionAbsencesException catch (e) {
      _toast(e.message);
    } finally {
      if (mounted) setState(() => _busyKey = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    Widget body;
    if (_error) {
      body = WinErrorState(message: l.commonLoadError, onRetry: _loadGroups);
    } else if (_groups == null) {
      body = const WinLoading();
    } else {
      body = RefreshIndicator(
        onRefresh: () async {
          await _loadGroups();
          await _load();
        },
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
          children: [
            WinSectionHeader(l.instAbsClassSection),
            const SizedBox(height: 8),
            _classPicker(s, l),
            if (_group != null) ...[
              const SizedBox(height: 12),
              _periodRow(s, l),
              const SizedBox(height: 12),
              if (_loading && _data == null) const WinLoading(rows: 3) else if (_data != null) ..._register(s, l, _data!),
            ],
          ],
        ),
      );
    }
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(l.instAbsTitle)),
      body: SafeArea(child: body),
    );
  }

  Widget _classPicker(WinScheme s, AppLocalizations l) {
    final groups = _groups ?? const <ApiGroup>[];
    if (groups.isEmpty) {
      return WinCard(child: Text(l.instAbsNoClasses, style: WinType.bodyM(s.onMuted)));
    }
    return Wrap(spacing: 8, runSpacing: 8, children: [
      for (final g in groups) WinChip(g.name, active: _group?.id == g.id, onTap: () => _selectGroup(g)),
    ]);
  }

  Widget _periodRow(WinScheme s, AppLocalizations l) {
    final r = _range;
    final label = r == null
        ? (_data?.year != null ? l.instAbsYear(_data!.year!) : l.instAbsWholeYear)
        : '${_date(r.start)} → ${_date(r.end)}';
    return Row(children: [
      Icon(PhosphorIconsRegular.calendarBlank, size: 18, color: s.onMuted),
      const SizedBox(width: 8),
      Expanded(child: Text(label, style: WinType.bodyM(s.onStrong))),
      if (r != null)
        WinButton(l.instAbsWholeYear, small: true, variant: WinButtonVariant.ghost, onTap: _clearRange),
      WinButton(l.instAbsPeriod, small: true, variant: WinButtonVariant.outline, onTap: _pickRange),
    ]);
  }

  List<Widget> _register(WinScheme s, AppLocalizations l, AbsenceRegister data) {
    if (data.sessions == 0) {
      return [
        WinEmptyState(
          icon: PhosphorIconsRegular.userMinus,
          title: l.instAbsNoSessionsTitle,
          message: l.instAbsNoSessionsText,
        ),
      ];
    }
    final concerned = data.students.where((x) => x.absences > 0 || x.late > 0).toList();
    final detail = data.detail.where((a) => !_onlyUnjustified || !a.justified).toList();
    return [
      Text(l.instAbsSessions(data.sessions), style: WinType.bodyM(s.onMuted)),
      const SizedBox(height: 12),
      WinSectionHeader(l.instAbsTotalsSection),
      const SizedBox(height: 8),
      if (concerned.isEmpty)
        WinCard(child: Text(l.instAbsAllPresent, style: WinType.bodyM(s.onMuted)))
      else
        WinCard(
          child: Column(children: [
            for (var i = 0; i < concerned.length; i++) ...[
              if (i > 0) const WinDivider(),
              _totalsRow(s, l, concerned[i]),
            ],
          ]),
        ),
      if (data.detail.isNotEmpty) ...[
        const SizedBox(height: 20),
        WinSectionHeader(l.instAbsDetailSection),
        const SizedBox(height: 8),
        Wrap(children: [
          WinChip(l.instAbsOnlyUnjustified,
              active: _onlyUnjustified, onTap: () => setState(() => _onlyUnjustified = !_onlyUnjustified)),
        ]),
        const SizedBox(height: 8),
        if (detail.isEmpty)
          WinCard(child: Text(l.instAbsAllJustified, style: WinType.bodyM(s.onMuted)))
        else
          for (final a in detail)
            Padding(padding: const EdgeInsets.only(bottom: 8), child: _entryCard(s, l, a)),
      ],
    ];
  }

  Widget _totalsRow(WinScheme s, AppLocalizations l, AbsenceTotals t) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(t.name, style: WinType.bodyL(s.onStrong).copyWith(fontWeight: FontWeight.w600)),
            Text(l.instAbsTotalsLine(t.absences, t.justified, t.late),
                style: WinType.bodyM(s.onMuted)),
          ]),
        ),
        if (t.unjustified > 0) WinBadge(l.instAbsUnjustifiedCount(t.unjustified), color: BadgeColor.error),
      ]),
    );
  }

  Widget _entryCard(WinScheme s, AppLocalizations l, AbsenceEntry a) {
    final key = '${a.sessionRef}-${a.studentId}';
    final busy = _busyKey == key;
    final meta = [
      _date(a.date),
      if (a.topic != null) a.topic!,
      if (a.justified && a.reason != null) l.instAbsReason(a.reason!),
      if (a.note != null) a.note!,
    ].join(' · ');
    final String chip;
    if (!a.justified) {
      chip = l.instAbsUnjustified;
    } else if (a.status == 'excused' && a.justifiedAt == null) {
      chip = l.instAbsExcused;
    } else {
      chip = l.instAbsJustified;
    }
    return WinCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Icon(PhosphorIconsRegular.userMinus, size: 18, color: a.justified ? s.onMuted : WinColors.error),
          const SizedBox(width: 8),
          Expanded(
            child: Text(a.studentName ?? '#${a.studentId}',
                style: WinType.bodyL(s.onStrong).copyWith(fontWeight: FontWeight.w600)),
          ),
          WinBadge(chip, color: a.justified ? BadgeColor.teal : BadgeColor.error),
        ]),
        if (meta.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(meta, style: WinType.bodyM(s.onMuted)),
        ],
        if (a.sessionRef != null && (!a.justified || a.canUnjustify)) ...[
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: a.justified
                ? WinButton(l.instAbsUnjustify,
                    small: true, variant: WinButtonVariant.ghost, loading: busy, onTap: busy ? null : () => _unjustify(a))
                : WinButton(l.instAbsJustify,
                    small: true, variant: WinButtonVariant.primary, loading: busy, onTap: busy ? null : () => _justify(a)),
          ),
        ],
      ]),
    );
  }
}
