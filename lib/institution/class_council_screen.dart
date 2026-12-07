import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../l10n/l10n.dart';
import '../services/institution_exams_service.dart';
import '../services/institution_service.dart';
import '../shared/bulletin_view.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_screen.dart';
import '../widgets/win_widgets.dart';
import 'mock_exams_screen.dart' show on20;

/// Conseil de classe (lot 5, étape 16g, comme ClassCouncil du site) : les
/// bulletins calculés de toute une classe sur une période, classés ; une
/// appréciation par élève (proposée par WinAI pour celles qui sont vides),
/// aperçu du bulletin, puis partage de tous les bulletins aux élèves et à
/// leurs parents. Se ferme avec `true` quand des bulletins ont été partagés.
class ClassCouncilScreen extends StatefulWidget {
  const ClassCouncilScreen({super.key});

  @override
  State<ClassCouncilScreen> createState() => _ClassCouncilScreenState();
}

class _ClassCouncilScreenState extends State<ClassCouncilScreen> {
  final _svc = InstitutionExamsService.instance;
  final _label = TextEditingController();
  final Map<int, TextEditingController> _texts = {};
  List<ApiGroup> _groups = const [];
  int? _groupId;
  late DateTime _from;
  late DateTime _to;
  List<BulletinData>? _rows;
  String? _busy; // load, ai, share
  int _progress = 0;
  String? _error;
  bool _shared = false;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _to = DateTime(now.year, now.month, now.day);
    _from = _to.subtract(const Duration(days: 90));
    InstitutionService.instance.getGroups().then((g) {
      if (mounted) setState(() => _groups = g);
    }).catchError((Object _) {});
  }

  @override
  void dispose() {
    _label.dispose();
    for (final c in _texts.values) {
      c.dispose();
    }
    super.dispose();
  }

  TextEditingController _text(int studentId) => _texts.putIfAbsent(studentId, TextEditingController.new);

  void _reset() {
    _rows = null;
    for (final c in _texts.values) {
      c.clear();
    }
  }

  Future<void> _pickDate(bool from) async {
    final d = await showDatePicker(
      context: context,
      initialDate: from ? _from : _to,
      firstDate: DateTime(DateTime.now().year - 2),
      lastDate: DateTime.now(),
    );
    if (d == null) return;
    setState(() {
      if (from) {
        _from = d;
      } else {
        _to = d;
      }
      _reset();
    });
  }

  Future<void> _load() async {
    final g = _groupId;
    if (g == null) return;
    setState(() {
      _busy = 'load';
      _error = null;
      _reset();
    });
    try {
      final rows = await _svc.classPreview(g, _from, _to);
      if (mounted) setState(() => _rows = rows);
    } on InstitutionExamsException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  /// WinAI propose une appréciation pour chaque élève qui n'en a pas encore.
  Future<void> _suggestAll() async {
    final rows = _rows;
    if (rows == null) return;
    setState(() {
      _busy = 'ai';
      _progress = 0;
    });
    for (final r in rows) {
      final c = _text(r.studentId);
      if (c.text.trim().isEmpty) {
        try {
          final t = await _svc.appreciation(r.studentId, _from, _to, _label.text.trim());
          if (t.isNotEmpty) c.text = t;
        } on InstitutionExamsException {
          // On passe à l'élève suivant, comme le site.
        }
      }
      if (!mounted) return;
      setState(() => _progress++);
    }
    if (mounted) setState(() => _busy = null);
  }

  Future<void> _shareAll() async {
    final l = context.l10n;
    final rows = _rows;
    if (rows == null || rows.isEmpty) return;
    if (_label.text.trim().isEmpty) {
      setState(() => _error = l.bullNeedLabel);
      return;
    }
    final ok = await showDialog<bool>(
          context: context,
          builder: (d) => AlertDialog(
            title: Text(l.ccShareTitle(rows.length)),
            content: Text(l.ccShareText),
            actions: [
              TextButton(onPressed: () => Navigator.pop(d, false), child: Text(l.commonCancel)),
              TextButton(onPressed: () => Navigator.pop(d, true), child: Text(l.ccShare)),
            ],
          ),
        ) ==
        true;
    if (!ok || !mounted) return;
    setState(() {
      _busy = 'share';
      _progress = 0;
      _error = null;
    });
    var done = 0;
    for (final r in rows) {
      try {
        await _svc.share(r.studentId, _from, _to, _label.text, _text(r.studentId).text);
        done++;
      } on InstitutionExamsException {
        // Signalé globalement à la fin.
      }
      if (!mounted) return;
      setState(() => _progress++);
    }
    _shared = _shared || done > 0;
    setState(() {
      _busy = null;
      if (done == rows.length) _reset();
    });
    final msg = done == rows.length ? l.ccShared(done) : l.ccSharePartial(done, rows.length - done);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  void _preview(BulletinData r) {
    final label = _label.text.trim();
    final text = _text(r.studentId).text.trim();
    Navigator.of(context).push(MaterialPageRoute(
      builder: (c) => Scaffold(
        backgroundColor: WinTheme.of(c).bg,
        appBar: AppBar(title: Text(r.studentName)),
        body: SafeArea(
          child: ListView(padding: const EdgeInsets.all(16), children: [
            BulletinView(
                data: r, periodLabel: label.isEmpty ? null : label, appreciation: text.isEmpty ? null : text),
          ]),
        ),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final rows = _rows;
    final busy = _busy != null;
    Widget label(String t) => Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 6),
          child: Text(t, style: WinType.labelM(s.onStrong)),
        );
    final classAvg = rows?.map((r) => r.classAverage).whereType<double>().firstOrNull;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) Navigator.pop(context, _shared);
      },
      child: Scaffold(
        backgroundColor: s.bg,
        appBar: AppBar(title: Text(l.ccTitle)),
        body: SafeArea(
          child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
            Text(l.ccIntro, style: WinType.labelM(s.onMuted)),
            label(l.ihwClass),
            if (_groups.isEmpty)
              Text(l.ttbNoClassText, style: WinType.labelM(s.onFaint))
            else
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (final g in _groups)
                  WinChip('${g.name} (${g.memberCount})',
                      active: _groupId == g.id,
                      onTap: busy
                          ? null
                          : () => setState(() {
                                _groupId = g.id;
                                _reset();
                              })),
              ]),
            label(l.bullPeriodTitle),
            WinCard(
              padding: EdgeInsets.zero,
              child: Column(children: [
                ListTile(
                  leading: const Icon(PhosphorIconsRegular.calendarBlank),
                  title: Text(l.bullFrom),
                  trailing: Text(WinFormat.dateShort(_from)),
                  onTap: busy ? null : () => _pickDate(true),
                ),
                ListTile(
                  leading: const Icon(PhosphorIconsRegular.calendarCheck),
                  title: Text(l.bullTo),
                  trailing: Text(WinFormat.dateShort(_to)),
                  onTap: busy ? null : () => _pickDate(false),
                ),
              ]),
            ),
            const SizedBox(height: 8),
            TextField(
                key: const ValueKey('cc-label'),
                controller: _label,
                maxLength: 100,
                decoration: InputDecoration(hintText: l.bullLabelHint)),
            WinButton(l.ccPrepare,
                block: true,
                icon: PhosphorIconsRegular.usersThree,
                loading: _busy == 'load',
                onTap: _groupId == null || busy ? null : _load),
            if (_error != null) ...[
              const SizedBox(height: 10),
              WinAlert(_error!, type: BadgeColor.error),
            ],
            if (rows != null) ...[
              const SizedBox(height: 16),
              if (rows.isEmpty)
                WinEmptyState(title: l.ihwNoStudent, message: l.ccNoStudentText, icon: PhosphorIconsRegular.users)
              else ...[
                Text('${l.ccStudents(rows.length)} · ${l.bullClassAverage(on20(classAvg))}',
                    style: WinType.titleS(s.onStrong)),
                const SizedBox(height: 10),
                Row(children: [
                  Expanded(
                    child: WinButton(
                        _busy == 'ai' ? '${l.ccWriting} $_progress/${rows.length}' : l.ccSuggestAll,
                        small: true,
                        variant: WinButtonVariant.outline,
                        onTap: busy ? null : _suggestAll),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: WinButton(
                        _busy == 'share' ? '${l.ccSharing} $_progress/${rows.length}' : l.ccShareAll,
                        small: true,
                        icon: PhosphorIconsRegular.paperPlaneTilt,
                        onTap: busy ? null : _shareAll),
                  ),
                ]),
                const SizedBox(height: 12),
                for (final (i, r) in rows.indexed) ...[
                  _row(s, l, i, r, busy),
                  const SizedBox(height: 8),
                ],
              ],
            ],
          ]),
        ),
      ),
    );
  }

  Widget _row(WinScheme s, AppLocalizations l, int i, BulletinData r, bool busy) => WinCard(
        padding: const EdgeInsets.fromLTRB(14, 10, 10, 12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            SizedBox(
              width: 28,
              child: Text(r.average == null ? '—' : '${i + 1}', style: WinType.titleM(s.primary)),
            ),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(r.studentName, style: WinType.titleS(s.onStrong)),
                Text(
                    '${on20(r.average)} · ${l.ccRowMeta(r.quizCount, r.homeworkGiven == 0 ? '—' : '${r.homeworkDone}/${r.homeworkGiven}', r.activeDays)}',
                    style: WinType.labelS(s.onMuted)),
              ]),
            ),
            TextButton(onPressed: () => _preview(r), child: Text(l.ccPreview)),
          ]),
          const SizedBox(height: 6),
          TextField(
            key: ValueKey('cc-app-${r.studentId}'),
            controller: _text(r.studentId),
            enabled: !busy,
            minLines: 2,
            maxLines: 5,
            decoration: InputDecoration(hintText: l.bullAppreciationHint),
          ),
        ]),
      );
}
