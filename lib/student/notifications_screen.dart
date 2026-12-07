import 'package:flutter/material.dart';
import '../shared/notifications_ai_summary.dart';
import '../l10n/l10n.dart';
import '../services/background_notifications.dart';
import '../services/user_service.dart';
import '../widgets/instant_notifications_tile.dart';
import '../theme/win_colors.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_widgets.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../widgets/win_screen.dart';
import 'dart:async';
import '../app_state.dart';
import '../data/models.dart' show WinRole;
import '../shared/notification_targets.dart';
import '../teacher/course_stats_screen.dart';
import '../theme/win_motion.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});
  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  static const _page = 20;
  static const _maxLimit = 100;

  List<ApiNotification>? _notifs;
  int _total = 0;
  bool _loadingMore = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final page = await UserService.instance.getNotificationsPage(limit: _page);
      if (mounted) {
        setState(() {
          _notifs = page.items;
          _total = page.total;
        });
      }
    } catch (_) {
      // Panne au premier chargement : erreur et Réessayer, pas « tout est à
      // jour ». Un rechargement raté garde la liste affichée.
      if (mounted && _notifs == null) setState(() => _error = true);
    }
  }

  bool _error = false;

  void _retry() {
    setState(() => _error = false);
    _load();
  }

  /// Suite de la liste depuis le serveur (avant, seules les 20 premières
  /// étaient visibles). Jusqu'à 100, la première page est relue en plus
  /// grand : l'ordre « non lues d'abord » bouge quand on lit, une page 2
  /// décalée ferait des trous ou des doublons.
  Future<void> _loadMore() async {
    final current = _notifs ?? [];
    if (_loadingMore || current.length >= _total) return;
    setState(() => _loadingMore = true);
    try {
      final NotificationPage page;
      List<ApiNotification> merged;
      if (current.length + _page <= _maxLimit) {
        page = await UserService.instance
            .getNotificationsPage(limit: current.length + _page);
        merged = page.items;
      } else {
        page = await UserService.instance.getNotificationsPage(
            page: current.length ~/ _maxLimit + 1, limit: _maxLimit);
        final seen = current.map((n) => n.id).toSet();
        merged = [...current, ...page.items.where((n) => !seen.contains(n.id))];
      }
      if (mounted) {
        setState(() {
          _notifs = merged;
          _total = page.total;
        });
      }
    } catch (_) {
      // Hors ligne : la liste déjà affichée reste.
    } finally {
      if (mounted) setState(() => _loadingMore = false);
    }
  }

  Future<void> _markAllRead() async {
    final ok = await UserService.instance.markAllNotificationsRead();
    if (!mounted) return;
    if (ok) {
      setState(() {
        _notifs = _notifs?.map((n) => n.copyWith(isRead: true)).toList();
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
                L10n.current.studentNotifMarkFailed)),
      );
    }
  }

  /// Écran de l'objet d'une notification, ou null (pas de lien connu).
  Widget? _target(ApiNotification n) {
    final role = WinAppScope.of(context).role;
    final id = n.relatedEntityId;
    // Alerte « élèves inactifs » du professeur : suivi de la formation.
    if (id != null && n.relatedEntityType?.toLowerCase() == 'course' && role == WinRole.teacher) {
      return CourseStatsScreen(courseId: id, title: n.title);
    }
    // Lot 5 (16f) : annonces, devoirs, bulletins, cahier de textes, cours.
    return institutionNotificationTarget(n.relatedEntityType, role, context.l10n);
  }

  Future<void> _openNotification(ApiNotification n) async {
    final target = _target(n);
    if (target != null) {
      unawaited(Navigator.push(context, WinPageRoute(builder: (_) => target)));
    }
    if (n.isRead) return;
    // Optimiste : la carte et le badge changent tout de suite, le serveur
    // donne ensuite le compte exact.
    setState(() {
      _notifs = _notifs
          ?.map((x) => x.id == n.id ? x.copyWith(isRead: true) : x)
          .toList();
    });
    final ok = await UserService.instance.markNotificationRead(n.id);
    if (!ok && mounted) {
      // Échec réseau : on remet l'état réel plutôt que de laisser un faux "lu".
      setState(() {
        _notifs = _notifs
            ?.map((x) => x.id == n.id ? x.copyWith(isRead: false) : x)
            .toList();
      });
    }
  }

  Color _dotColor(String type, WinScheme s) => switch (type) {
        'ai' => s.primary,
        'achievement' => WinColors.gold,
        'success' => WinColors.success,
        'warning' || 'warn' => WinColors.warn,
        'error' => WinColors.error,
        _ => s.onFaint,
      };

  IconData _icon(String type) => switch (type) {
        'ai' => winAIIconData,
        'achievement' => PhosphorIconsRegular.trophy,
        'success' => PhosphorIconsRegular.checkCircle,
        'warning' || 'warn' => PhosphorIconsRegular.warning,
        'error' => PhosphorIconsRegular.warningCircle,
        _ => PhosphorIconsRegular.bell,
      };

  String _relativeTime(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) return context.l10n.studentNotifJustNow;
    if (diff.inMinutes < 60) return context.l10n.studentNotifMinutesAgo(diff.inMinutes);
    if (diff.inHours < 24) return context.l10n.studentNotifHoursAgo(diff.inHours);
    if (diff.inDays == 1) return context.l10n.commonYesterday;
    return context.l10n.studentHistDaysAgo(diff.inDays);
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);

    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(
        backgroundColor: s.bg,
        elevation: 0,
        leading: IconButton(
          icon: Icon(PhosphorIconsRegular.arrowLeft, color: s.onStrong),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(context.l10n.studentNotifTitle),
        actions: [
          TextButton(
            onPressed: _markAllRead,
            child: Text(context.l10n.studentNotifReadAll,
                style: WinType.labelM(s.primary)
                    .copyWith(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
      body: Column(children: [
        // Réglage commun aux quatre profils : l'écran s'ouvre par la cloche.
        if (BackgroundNotifications.supported)
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 4, 16, 4),
            child: InstantNotificationsTile(),
          ),
        Expanded(child: _buildBody(s)),
      ]),
    );
  }

  Widget _buildBody(WinScheme s) {
    if (_error) {
      return WinErrorState(message: context.l10n.commonLoadError, onRetry: _retry);
    }
    if (_notifs == null)
      return const WinLoading();

    // Les notifications lues restent listées (avant, une liste entièrement
    // lue disparaissait derrière « Tout est à jour ! »).
    if (_notifs!.isEmpty) {
      return WinEmptyState(
          icon: PhosphorIconsRegular.checkCircle,
          title: context.l10n.studentNotifAllCaughtUp);
    }

    final groups = <String, List<ApiNotification>>{};
    for (final n in _notifs!) {
      final diff = DateTime.now().difference(n.createdAt);
      final key = diff.inDays == 0
          ? context.l10n.commonToday
          : diff.inDays == 1
              ? context.l10n.commonYesterday
              : context.l10n.studentHistDaysAgo(diff.inDays);
      groups.putIfAbsent(key, () => []).add(n);
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        // Lot 7 : résumé WinAI des non lues (3 ou plus), masquable.
        NotificationsAiSummary(unread: _notifs!.where((n) => !n.isRead).toList()),
        ...groups.entries
          .map((entry) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(entry.key,
                        style: WinType.titleS(s.onFaint)
                            .copyWith(letterSpacing: 0.8)),
                  ),
                  ...entry.value.map((n) {
                    final unread = !n.isRead;
                    final color = _dotColor(n.type, s);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: WinCard(
                        bg: unread ? s.primaryContainer : null,
                        onTap: () => _openNotification(n),
                        child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: color.withValues(alpha: 0.12),
                                  shape: BoxShape.circle,
                                ),
                                child:
                                    winIcon(_icon(n.type), size: 20, color: color),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                  child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                    Row(children: [
                                      Expanded(
                                          child: Text(n.title,
                                              style: WinType.titleM(s.onStrong)
                                                  .copyWith(
                                                      fontWeight: unread
                                                          ? FontWeight.w700
                                                          : FontWeight.w600))),
                                      if (unread)
                                        Container(
                                          width: 8,
                                          height: 8,
                                          decoration: BoxDecoration(
                                              color: s.primary,
                                              shape: BoxShape.circle),
                                        ),
                                    ]),
                                    if (n.body != null) ...[
                                      const SizedBox(height: 2),
                                      Text(n.body!,
                                          style: WinType.bodyS(s.onMuted)),
                                    ],
                                    const SizedBox(height: 4),
                                    Text(_relativeTime(n.createdAt),
                                        style: WinType.labelS(s.onFaint)),
                                  ])),
                            ]),
                      ),
                    );
                  }),
                ],
              )),
        if (_notifs!.length < _total)
          Center(
            child: _loadingMore
                ? const Padding(
                    padding: EdgeInsets.all(12),
                    child: CircularProgressIndicator())
                : TextButton(
                    onPressed: _loadMore,
                    child: Text(context.l10n.studentNotifSeeMore,
                        style: WinType.labelM(s.primary)
                            .copyWith(fontWeight: FontWeight.w600)),
                  ),
          ),
      ],
    );
  }
}
