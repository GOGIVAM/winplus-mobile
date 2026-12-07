import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../l10n/l10n.dart';
import '../services/invite_codes_service.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_screen.dart';
import '../widgets/win_widgets.dart';

/// Codes d'accès des élèves (lot 5, étape 16d, comme InstitutionInviteCodes
/// du site) : un code par élève importé sans compte, à remettre à l'élève et
/// à son parent. Filtre par classe, état (inscrit, en attente, parent relié),
/// copie d'un code, partage de la liste (à la place de l'export et de
/// l'impression du site), retrait d'un code pas encore utilisé.
class InviteCodesScreen extends StatefulWidget {
  const InviteCodesScreen({super.key});

  @override
  State<InviteCodesScreen> createState() => _InviteCodesScreenState();
}

class _InviteCodesScreenState extends State<InviteCodesScreen> {
  final _svc = InviteCodesService.instance;
  List<InviteCode>? _items;
  bool _failed = false;
  String? _group;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (_failed) setState(() => _failed = false);
    try {
      final items = await _svc.list();
      if (!mounted) return;
      setState(() {
        _items = items;
        if (_group != null && !items.any((i) => i.groupName == _group)) _group = null;
      });
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  List<InviteCode> get _shown =>
      (_items ?? const []).where((i) => _group == null || i.groupName == _group).toList();

  void _say(String text) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));

  Future<void> _copy(InviteCode i) async {
    await Clipboard.setData(ClipboardData(text: i.code));
    if (mounted) _say(context.l10n.invCopied(i.studentName));
  }

  /// Liste en texte, une ligne par élève, prête à envoyer ou imprimer.
  String listText(AppLocalizations l) => [
        l.invShareHeader,
        for (final i in _shown)
          [
            i.studentName,
            if (i.groupName != null) i.groupName!,
            if (i.matricule != null) i.matricule!,
            i.code,
          ].join(' · '),
        '',
        l.invHowTo,
      ].join('\n');

  Future<void> _share() async {
    final l = context.l10n;
    await SharePlus.instance.share(ShareParams(text: listText(l), subject: l.invTitle));
  }

  Future<void> _revoke(InviteCode i) async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
          context: context,
          builder: (d) => AlertDialog(
            title: Text(l.invRevokeTitle),
            content: Text(l.invRevokeText(i.studentName)),
            actions: [
              TextButton(onPressed: () => Navigator.pop(d, false), child: Text(l.commonCancel)),
              TextButton(onPressed: () => Navigator.pop(d, true), child: Text(l.invRevoke)),
            ],
          ),
        ) ==
        true;
    if (!ok) return;
    try {
      await _svc.revoke(i.id);
      await _load();
    } on InviteRevokeRefused catch (e) {
      if (!mounted) return;
      _say(e.alreadyUsed ? l.invRevokeUsed : l.invRevokeError);
      if (e.alreadyUsed) await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final items = _items;
    final groups = {for (final i in items ?? const <InviteCode>[]) if (i.groupName != null) i.groupName!}.toList()
      ..sort();
    final shown = _shown;

    Widget body;
    if (_failed) {
      body = WinErrorState(message: l.commonLoadError, onRetry: _load);
    } else if (items == null) {
      body = const WinLoading();
    } else if (items.isEmpty) {
      body = WinEmptyState(
          title: l.invEmptyTitle, message: l.invEmptyText, icon: PhosphorIconsRegular.key);
    } else {
      body = RefreshIndicator(
        onRefresh: _load,
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 32), children: [
          Text(l.invSummary(items.length, items.where((i) => i.studentJoined).length),
              style: WinType.labelM(s.onMuted)),
          if (groups.length > 1) ...[
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, children: [
              WinChip(l.invAllGroups, active: _group == null, onTap: () => setState(() => _group = null)),
              for (final g in groups)
                WinChip(g, active: _group == g, onTap: () => setState(() => _group = g)),
            ]),
          ],
          const SizedBox(height: 12),
          for (final i in shown) ...[
            _card(s, l, i),
            const SizedBox(height: 8),
          ],
          const SizedBox(height: 8),
          Text(l.invHowTo, style: WinType.labelS(s.onFaint)),
        ]),
      );
    }

    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(
        title: Text(l.invTitle),
        actions: [
          if (shown.isNotEmpty)
            IconButton(
              tooltip: l.invShare,
              icon: Icon(PhosphorIconsRegular.shareNetwork, color: s.onMuted),
              onPressed: _share,
            ),
        ],
      ),
      body: SafeArea(child: body),
    );
  }

  Widget _card(WinScheme s, AppLocalizations l, InviteCode i) => WinCard(
        padding: const EdgeInsets.fromLTRB(14, 10, 6, 10),
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(i.studentName, style: WinType.titleS(s.onStrong)),
              if (i.groupName != null || i.matricule != null)
                Text([if (i.groupName != null) i.groupName!, if (i.matricule != null) i.matricule!].join(' · '),
                    style: WinType.labelS(s.onMuted)),
              const SizedBox(height: 6),
              InkWell(
                onTap: () => _copy(i),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text(i.code,
                      style: WinType.archivo(size: 16, weight: FontWeight.w700, color: s.onStrong)
                          .copyWith(letterSpacing: 2)),
                  const SizedBox(width: 6),
                  Icon(PhosphorIconsRegular.copy, size: 16, color: s.onFaint, semanticLabel: l.invCopy),
                ]),
              ),
              const SizedBox(height: 6),
              Wrap(spacing: 6, runSpacing: 4, children: [
                WinBadge(i.studentJoined ? l.invJoined : l.invWaiting,
                    color: i.studentJoined ? BadgeColor.success : BadgeColor.neutral),
                if (i.parentJoined) WinBadge(l.invParentJoined, color: BadgeColor.teal),
              ]),
            ]),
          ),
          if (!i.studentJoined)
            TextButton(onPressed: () => _revoke(i), child: Text(l.invRevoke)),
        ]),
      );
}
