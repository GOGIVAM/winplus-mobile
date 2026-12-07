import 'package:flutter/material.dart';
import '../services/institution_service.dart';
import '../theme/win_colors.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_widgets.dart';
import '../l10n/l10n.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../widgets/win_screen.dart';

/// Une classe de l'établissement : ses élèves, l'ajout d'un élève de
/// l'annuaire par son e-mail, le retrait d'un élève et la suppression de la
/// classe (lot 5, étape 16b, comme InstitutionClasses du site).
///
/// L'écran se ferme avec `true` quand la classe a changé (élève ajouté ou
/// retiré, classe supprimée) : la liste qui l'a ouvert se recharge.
class GroupMembersScreen extends StatefulWidget {
  final int groupId;
  final String groupName;
  const GroupMembersScreen(
      {super.key, required this.groupId, required this.groupName});

  @override
  State<GroupMembersScreen> createState() => _GroupMembersScreenState();
}

class _GroupMembersScreenState extends State<GroupMembersScreen> {
  final _svc = InstitutionService.instance;
  final _email = TextEditingController();
  List<ApiGroupMember>? _members;
  bool _failed = false;
  bool _adding = false;
  bool _changed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    if (_failed) setState(() => _failed = false);
    try {
      final m = await _svc.getGroupMembers(widget.groupId);
      if (mounted) setState(() => _members = m);
    } catch (_) {
      // Lot 8 : panne du serveur, plus de chargement sans fin.
      if (mounted) setState(() => _failed = true);
    }
  }

  void _say(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  Future<bool> _confirm(String title, String text, String action) async {
    final l = context.l10n;
    return await showDialog<bool>(
          context: context,
          builder: (d) => AlertDialog(
            title: Text(title),
            content: Text(text),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(d, false),
                  child: Text(l.commonCancel)),
              TextButton(
                  onPressed: () => Navigator.pop(d, true),
                  child: Text(action)),
            ],
          ),
        ) ==
        true;
  }

  Future<void> _add() async {
    final email = _email.text.trim();
    if (email.isEmpty || _adding) return;
    final l = context.l10n;
    setState(() => _adding = true);
    final r = await _svc.addMemberByEmail(widget.groupId, email);
    if (!mounted) return;
    setState(() => _adding = false);
    switch (r) {
      case AddMemberResult.added:
        _changed = true;
        _email.clear();
        _say(l.grpAdded);
        await _load();
      case AddMemberResult.notFound:
        _say(l.grpAddNotFound);
      case AddMemberResult.already:
        _say(l.grpAddAlready);
      case AddMemberResult.failed:
        _say(l.grpAddFailed);
    }
  }

  Future<void> _remove(ApiGroupMember m) async {
    final l = context.l10n;
    final who = m.fullName.isNotEmpty ? m.fullName : (m.email ?? '');
    final ok = await _confirm(l.grpRemoveTitle(who),
        l.grpRemoveText(widget.groupName), l.grpRemove);
    if (!ok) return;
    if (await _svc.removeMemberFromGroup(widget.groupId, m.id)) {
      _changed = true;
      await _load();
    } else {
      _say(l.grpRemoveFailed);
    }
  }

  Future<void> _deleteClass() async {
    final l = context.l10n;
    final ok = await _confirm(l.grpDeleteTitle(widget.groupName),
        l.grpDeleteText, l.commonDelete);
    if (!ok) return;
    if (await _svc.deleteGroup(widget.groupId)) {
      _say(l.grpDeleted);
      if (mounted) Navigator.pop(context, true);
    } else {
      _say(l.grpDeleteFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final members = _members;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) Navigator.pop(context, _changed);
      },
      child: Scaffold(
        backgroundColor: s.bg,
        appBar: AppBar(
          backgroundColor: s.bg,
          elevation: 0,
          leading: IconButton(
            icon: Icon(PhosphorIconsRegular.arrowLeft, color: s.onStrong),
            onPressed: () => Navigator.pop(context, _changed),
          ),
          title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.groupName),
                if (members != null)
                  Text(l.instStudentCount(members.length),
                      style: WinType.labelS(s.onMuted)),
              ]),
          actions: [
            IconButton(
              tooltip: l.grpDeleteAction,
              icon: Icon(PhosphorIconsRegular.trash, color: s.onMuted),
              onPressed: _deleteClass,
            ),
          ],
        ),
        body: _failed
            ? WinErrorState(message: l.commonLoadError, onRetry: _load)
            : members == null
                ? const WinLoading()
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                    children: [
                      _addForm(s, l),
                      const SizedBox(height: 16),
                      if (members.isEmpty)
                        WinEmptyState(
                            title: l.instGroupNoMembers,
                            message: l.grpNoMembersText)
                      else
                        for (final m in members) ...[
                          _memberCard(s, l, m),
                          const SizedBox(height: 8),
                        ],
                    ],
                  ),
      ),
    );
  }

  Widget _addForm(WinScheme s, AppLocalizations l) => WinCard(
        padding: const EdgeInsets.all(14),
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(l.grpAddLabel, style: WinType.titleS(s.onStrong)),
          const SizedBox(height: 10),
          TextField(
            key: const ValueKey('grp-add-email'),
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            autocorrect: false,
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(labelText: l.grpAddHint),
            onChanged: (_) => setState(() {}),
            onSubmitted: (_) => _add(),
          ),
          const SizedBox(height: 10),
          WinButton(l.grpAddButton,
              small: true,
              loading: _adding,
              icon: PhosphorIconsRegular.userPlus,
              onTap: _email.text.trim().isEmpty ? null : _add),
          const SizedBox(height: 8),
          Text(l.grpFootNote, style: WinType.labelS(s.onFaint)),
        ]),
      );

  Widget _memberCard(WinScheme s, AppLocalizations l, ApiGroupMember m) {
    final scoreColor = !m.hasScore
        ? s.onFaint
        : m.averageScore >= 70
            ? WinColors.success
            : m.averageScore >= 50
                ? WinColors.warn
                : WinColors.error;
    final who = m.fullName.isNotEmpty ? m.fullName : (m.email ?? '');
    return WinCard(
      padding: const EdgeInsets.all(12),
      child: Row(children: [
        Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: scoreColor, width: 2)),
          child: WinAvatar(who, size: 36),
        ),
        const SizedBox(width: 12),
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(who, style: WinType.titleM(s.onStrong)),
          if (m.email != null && m.email != who)
            Text(m.email!, style: WinType.labelS(s.onFaint)),
          Text(l.grpQuizWeek(m.activityScore),
              style: WinType.labelS(s.onMuted)),
        ])),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: scoreColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(WinRadii.full),
          ),
          child: Text(
              m.hasScore ? WinFormat.grade20(m.averageScore) : l.grpNoScore,
              style: WinType.archivo(
                  size: 14, weight: FontWeight.w700, color: scoreColor)),
        ),
        IconButton(
          tooltip: l.grpRemove,
          icon: Icon(PhosphorIconsRegular.userMinus, color: s.onMuted),
          onPressed: () => _remove(m),
        ),
      ]),
    );
  }
}
