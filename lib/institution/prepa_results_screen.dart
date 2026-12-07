import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../services/prepa_results_service.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_screen.dart';
import '../widgets/win_widgets.dart';
import 'prepa_contests_screen.dart' show contestMark;
import 'session_exam_screen.dart' show sessionExamLine;

/// Écart signé arrondi au dixième : « +1,5 », « −2 », « 0 ».
String signedMark(double v) {
  final r = (v * 10).round() / 10;
  final body = contestMark(r.abs());
  return r > 0 ? '+$body' : r < 0 ? '−$body' : body;
}

/// Résumé de la progression : dernière moyenne, tendance, objectif.
String progressLine(AppLocalizations l, PrepaProgress p) {
  if (p.last == null) return p.points.isEmpty ? l.rrNoContest : l.rrNotRanked;
  return [
    l.rrLast(contestMark(p.last)),
    if (p.trend != null) l.rrTrend(signedMark(p.trend!)),
    if (p.target != null) l.rrTarget(contestMark(p.target)),
  ].join(' · ');
}

String outcomeLabel(AppLocalizations l, String o) => switch (o) {
      'admis' => l.rrAdmitted,
      'echoue' => l.rrFailed,
      'absent' => l.rrAbsent,
      _ => o,
    };

/// Résultats réels et taux de réussite d'une prépa (lot 3 étape 11, comme le
/// site) : taux par examen et par année, choix de l'afficher sur les pages
/// publiques des concours (à partir de 5 présents), puis une ligne par
/// session qui vise un examen, ouvrant la progression et la saisie.
class PrepaResultsScreen extends StatefulWidget {
  const PrepaResultsScreen({super.key});
  @override
  State<PrepaResultsScreen> createState() => _PrepaResultsScreenState();
}

class _PrepaResultsScreenState extends State<PrepaResultsScreen> {
  ResultsOverview? _data;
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
      final d = await PrepaResultsService.instance.overview();
      if (mounted) setState(() => _data = d);
    } catch (_) {
      if (mounted && _data == null) setState(() => _error = true);
    }
  }

  Future<void> _publish(bool on) async {
    setState(() => _saving = true);
    try {
      await PrepaResultsService.instance.setPublish(on);
      if (!mounted) return;
      final d = _data!;
      setState(() => _data = ResultsOverview(
          sessions: d.sessions, publishSuccessRate: on, minPresented: d.minPresented, rates: d.rates));
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(on ? context.l10n.rrPublishOn : context.l10n.rrPublishOff)));
    } on PrepaResultsException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _open(ResultsSession session) async {
    final saved = await Navigator.of(context)
        .push<bool>(MaterialPageRoute(builder: (_) => PrepaSessionResultsScreen(session: session)));
    if (saved == true && mounted) await _load();
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final d = _data;
    Widget body;
    if (_error) {
      body = WinErrorState(message: l.commonLoadError, onRetry: _load);
    } else if (d == null) {
      body = const WinLoading();
    } else {
      body = RefreshIndicator(
        onRefresh: _load,
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
          Text(l.rrSub, style: WinType.labelM(s.onMuted)),
          const SizedBox(height: 10),
          if (d.rates.isEmpty)
            WinCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l.rrNoRateTitle, style: WinType.titleS(s.onStrong)),
                const SizedBox(height: 2),
                Text(l.rrNoRateText(d.minPresented), style: WinType.labelM(s.onMuted)),
              ]),
            ),
          for (final r in d.rates)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: WinCard(
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('${r.examLabel} · ${r.year}', style: WinType.titleS(s.onStrong)),
                      const SizedBox(height: 2),
                      Text(
                          [l.rrAdmittedOf(r.admitted, r.presented), if (r.absent > 0) l.rrAbsents(r.absent)].join(' · '),
                          style: WinType.labelM(s.onMuted)),
                      const SizedBox(height: 6),
                      WinBadge(
                          !r.publishable
                              ? l.rrNotPublishable(d.minPresented)
                              : d.publishSuccessRate
                                  ? l.rrPublic
                                  : l.rrPrivate,
                          color: !r.publishable
                              ? BadgeColor.blue
                              : d.publishSuccessRate
                                  ? BadgeColor.success
                                  : BadgeColor.warn),
                    ]),
                  ),
                  Text(r.rate == null ? '–' : '${r.rate} %', style: WinType.titleM(s.primary)),
                ]),
              ),
            ),
          SwitchListTile(
            key: const ValueKey('publier-taux'),
            contentPadding: EdgeInsets.zero,
            value: d.publishSuccessRate,
            onChanged: _saving ? null : _publish,
            title: Text(l.rrPublishLabel),
            subtitle: Text(l.rrPublishHint(d.minPresented)),
          ),
          const SizedBox(height: 12),
          Text(l.rrSessionsTitle, style: WinType.titleM(s.onStrong)),
          const SizedBox(height: 8),
          if (d.sessions.isEmpty)
            WinCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l.rrNoSessionTitle, style: WinType.titleS(s.onStrong)),
                const SizedBox(height: 2),
                Text(l.rrNoSessionText, style: WinType.labelM(s.onMuted)),
              ]),
            ),
          for (final ses in d.sessions)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: WinCard(
                onTap: () => _open(ses),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(ses.name, style: WinType.titleS(s.onStrong)),
                  const SizedBox(height: 2),
                  Text(
                      [
                        sessionExamLine(l, ses.exam),
                        l.rrEntered(ses.candidates.where((c) => c.result != null).length, ses.candidates.length),
                      ].join(' · '),
                      style: WinType.labelM(s.onMuted)),
                ]),
              ),
            ),
        ]),
      );
    }
    return Scaffold(backgroundColor: s.bg, appBar: AppBar(title: Text(l.rrTitle)), body: SafeArea(child: body));
  }
}

/// Une session : progression de chaque candidat et saisie du résultat réel
/// (admis, échoué, absent, aucun) avec une mention. Revient avec true une
/// fois enregistré.
class PrepaSessionResultsScreen extends StatefulWidget {
  final ResultsSession session;
  const PrepaSessionResultsScreen({super.key, required this.session});
  @override
  State<PrepaSessionResultsScreen> createState() => _PrepaSessionResultsScreenState();
}

class _PrepaSessionResultsScreenState extends State<PrepaSessionResultsScreen> {
  final _outcome = <int, String?>{};
  final _mention = <int, TextEditingController>{};
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    for (final c in widget.session.candidates) {
      _outcome[c.studentId] = c.result?.outcome;
      _mention[c.studentId] = TextEditingController(text: c.result?.mention ?? '');
    }
  }

  @override
  void dispose() {
    for (final c in _mention.values) {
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
      await PrepaResultsService.instance.setResults(widget.session.id, [
        for (final c in widget.session.candidates)
          (
            studentId: c.studentId,
            outcome: _outcome[c.studentId],
            mention: _outcome[c.studentId] == null || _mention[c.studentId]!.text.trim().isEmpty
                ? null
                : _mention[c.studentId]!.text.trim(),
          ),
      ]);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.rrSaved)));
      Navigator.of(context).pop(true);
    } on PrepaResultsException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final ses = widget.session;
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(ses.name)),
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
          Text(sessionExamLine(l, ses.exam), style: WinType.labelM(s.onMuted)),
          const SizedBox(height: 10),
          if (ses.candidates.isEmpty) Text(l.rrNoCandidate, style: WinType.bodyM(s.onMuted)),
          for (final c in ses.candidates)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: WinCard(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(c.name, style: WinType.titleS(s.onStrong)),
                  const SizedBox(height: 2),
                  Text(progressLine(l, c.progress), style: WinType.labelM(s.onMuted)),
                  if (c.progress.gap != null)
                    Text(
                        c.progress.gap! >= 0
                            ? l.rrAboveTarget(signedMark(c.progress.gap!))
                            : l.rrBelowTarget(signedMark(c.progress.gap!)),
                        style: WinType.labelM(c.progress.gap! >= 0 ? s.primary : s.onMuted)),
                  const SizedBox(height: 8),
                  Wrap(spacing: 6, runSpacing: 6, children: [
                    for (final o in [null, ...realOutcomes])
                      WinChip(o == null ? l.rrOutcomeNone : outcomeLabel(l, o),
                          key: ValueKey('resultat-${c.studentId}-${o ?? 'aucun'}'),
                          active: _outcome[c.studentId] == o,
                          onTap: () => setState(() => _outcome[c.studentId] = o)),
                  ]),
                  if (_outcome[c.studentId] != null) ...[
                    const SizedBox(height: 8),
                    TextField(
                      key: ValueKey('mention-${c.studentId}'),
                      controller: _mention[c.studentId],
                      maxLength: 60,
                      decoration: InputDecoration(labelText: l.rrMention, hintText: l.rrMentionHint, isDense: true),
                    ),
                  ],
                ]),
              ),
            ),
          if (_error != null) ...[
            const SizedBox(height: 10),
            WinAlert(_error!, type: BadgeColor.error),
          ],
          const SizedBox(height: 16),
          if (ses.candidates.isNotEmpty)
            WinButton(l.rrSave, block: true, loading: _saving, onTap: _saving ? null : _save),
        ]),
      ),
    );
  }
}
