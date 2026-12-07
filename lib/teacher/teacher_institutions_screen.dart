import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../l10n/class_levels.dart';
import '../l10n/l10n.dart';
import '../services/logbook_service.dart';
import '../services/teacher_institutions_service.dart';
import '../shared/logbook_screens.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_screen.dart';
import '../widgets/win_widgets.dart';

/// « Mes établissements » de l'enseignant (lot 5, étape 16e, comme la page
/// Réseau du site) : invitations reçues d'un établissement (accepter ou
/// refuser), établissements où il enseigne avec les classes où il est
/// affecté (ouvrent le cahier de textes), quitter un établissement.
class TeacherInstitutionsScreen extends StatefulWidget {
  const TeacherInstitutionsScreen({super.key});

  @override
  State<TeacherInstitutionsScreen> createState() => _TeacherInstitutionsScreenState();
}

class _TeacherInstitutionsScreenState extends State<TeacherInstitutionsScreen> {
  final _svc = TeacherInstitutionsService.instance;
  TeacherInstitutions? _data;
  bool _failed = false;
  int? _busy;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (_failed) setState(() => _failed = false);
    try {
      final d = await _svc.load();
      if (mounted) setState(() => _data = d);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  void _say(String text) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));

  Future<void> _act(int id, Future<void> Function() call, String done) async {
    setState(() => _busy = id);
    try {
      await call();
      if (mounted) _say(done);
      await _load();
    } catch (_) {
      if (mounted) _say(context.l10n.tinActionError);
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  Future<void> _leave(TeacherAffiliation a) async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
          context: context,
          builder: (d) => AlertDialog(
            title: Text(l.tinLeaveTitle(a.institutionName)),
            content: Text(l.tinLeaveText),
            actions: [
              TextButton(onPressed: () => Navigator.pop(d, false), child: Text(l.commonCancel)),
              TextButton(onPressed: () => Navigator.pop(d, true), child: Text(l.tinLeave)),
            ],
          ),
        ) ==
        true;
    if (!ok || !mounted) return;
    await _act(a.id, () => _svc.leave(a.id), l.tinLeft);
  }

  void _openLogbook() => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => const TeacherLogbookScreen()));

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final d = _data;
    Widget body;
    if (_failed) {
      body = WinErrorState(message: l.commonLoadError, onRetry: _load);
    } else if (d == null) {
      body = const WinLoading();
    } else if (d.invitations.isEmpty && d.affiliations.isEmpty && d.otherClasses.isEmpty) {
      body = WinEmptyState(
          title: l.tinEmptyTitle, message: l.tinEmptyText, icon: PhosphorIconsRegular.buildings);
    } else {
      body = RefreshIndicator(
        onRefresh: _load,
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 32), children: [
          if (d.invitations.isNotEmpty) ...[
            Text(l.tinInvitations, style: WinType.titleM(s.onStrong)),
            const SizedBox(height: 8),
            for (final i in d.invitations) ...[
              WinCard(
                padding: const EdgeInsets.all(14),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(i.institutionName, style: WinType.titleS(s.onStrong)),
                  Text(i.city == null ? l.tinInviteText : '${i.city} · ${l.tinInviteText}',
                      style: WinType.labelS(s.onMuted)),
                  const SizedBox(height: 10),
                  Row(children: [
                    Expanded(
                      child: WinButton(l.tinAccept,
                          small: true,
                          loading: _busy == i.id,
                          icon: PhosphorIconsRegular.check,
                          onTap: _busy != null ? null : () => _act(i.id, () => _svc.accept(i.id), l.tinAccepted)),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: WinButton(l.tinReject,
                          small: true,
                          variant: WinButtonVariant.outline,
                          onTap: _busy != null ? null : () => _act(i.id, () => _svc.reject(i.id), l.tinRejected)),
                    ),
                  ]),
                ]),
              ),
              const SizedBox(height: 8),
            ],
            const SizedBox(height: 12),
          ],
          if (d.affiliations.isNotEmpty || d.otherClasses.isNotEmpty) ...[
            Text(l.tinMine, style: WinType.titleM(s.onStrong)),
            const SizedBox(height: 8),
          ],
          for (final a in d.affiliations) ...[
            WinCard(
              padding: const EdgeInsets.fromLTRB(14, 10, 6, 10),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(a.institutionName, style: WinType.titleS(s.onStrong)),
                      if (a.city != null) Text(a.city!, style: WinType.labelS(s.onMuted)),
                    ]),
                  ),
                  TextButton(onPressed: _busy != null ? null : () => _leave(a), child: Text(l.tinLeave)),
                ]),
                const SizedBox(height: 4),
                if (a.classes.isEmpty)
                  Text(l.tinNoClass, style: WinType.labelS(s.onFaint))
                else
                  for (final c in a.classes) _classRow(s, l, c),
              ]),
            ),
            const SizedBox(height: 8),
          ],
          if (d.otherClasses.isNotEmpty)
            WinCard(
              padding: const EdgeInsets.fromLTRB(14, 10, 6, 10),
              child: Column(children: [for (final c in d.otherClasses) _classRow(s, l, c)]),
            ),
        ]),
      );
    }
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(l.tinTitle)),
      body: SafeArea(child: body),
    );
  }

  Widget _classRow(WinScheme s, AppLocalizations l, LogbookClass c) => ListTile(
        contentPadding: EdgeInsets.zero,
        dense: true,
        leading: Icon(PhosphorIconsRegular.usersThree, color: s.onMuted),
        title: Text(c.name),
        subtitle: Text([
          if ((c.level ?? '').isNotEmpty) ClassLevels.label(c.level!),
          l.instDashStudentsCount(c.students),
        ].join(' · ')),
        trailing: Icon(PhosphorIconsRegular.notebook, color: s.onFaint, semanticLabel: l.lbkTitle),
        onTap: _openLogbook,
      );
}
