import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../l10n/l10n.dart';
import '../../student/tutors/tutor_public_profile_screen.dart';
import '../../theme/win_colors.dart';
import '../../theme/win_theme.dart';
import '../../theme/win_typography.dart';

/// Répétiteur recommandé par WinAI (30/11/2026), choisi par le serveur dans
/// la recherche publique des répétiteurs.
class WinAITutorCard {
  final int userId;
  final String name;
  final String? avatarUrl;
  final num? fromHourlyRateXaf;
  final num? averageRating;
  final int reviewCount;
  final List<String> subjects;
  final List<String> levels;
  final bool isDiplomaVerified;
  final bool offersOnline;
  final DateTime? nextAvailableSlot;

  /// Matière pour laquelle il est recommandé : préremplie sur sa fiche.
  final String? subject;

  const WinAITutorCard({
    required this.userId,
    required this.name,
    this.avatarUrl,
    this.fromHourlyRateXaf,
    this.averageRating,
    this.reviewCount = 0,
    this.subjects = const [],
    this.levels = const [],
    this.isDiplomaVerified = false,
    this.offersOnline = false,
    this.nextAvailableSlot,
    this.subject,
  });

  /// Carte du flux (camelCase) ou enregistrée avec le message par le service
  /// WinAI (snake_case).
  static WinAITutorCard? fromJson(Map<String, dynamic> j) {
    Object? pick(String camel, String snake) => j[camel] ?? j[snake];
    final id = pick('userId', 'user_id');
    if (id is! num || id <= 0) return null;
    List<String> strings(Object? v) =>
        v is List ? v.whereType<String>().toList() : const [];
    return WinAITutorCard(
      userId: id.toInt(),
      name: (j['name'] ?? '').toString(),
      avatarUrl: pick('avatarUrl', 'avatar_url') as String?,
      fromHourlyRateXaf: pick('fromHourlyRateXaf', 'from_hourly_rate_xaf') as num?,
      averageRating: pick('averageRating', 'average_rating') as num?,
      reviewCount: (pick('reviewCount', 'review_count') as num?)?.toInt() ?? 0,
      subjects: strings(j['subjects']),
      levels: strings(j['levels']),
      isDiplomaVerified: pick('isDiplomaVerified', 'is_diploma_verified') == true,
      offersOnline: pick('offersOnline', 'offers_online') == true,
      nextAvailableSlot: DateTime.tryParse(
          (pick('nextAvailableSlot', 'next_available_slot') ?? '').toString()),
      subject: j['subject'] as String?,
    );
  }

  /// Liste de cartes : tableau JSON, ou chaîne JSON (pièce jointe « tutors »).
  static List<WinAITutorCard> listFrom(Object? raw) {
    var v = raw;
    if (v is String) {
      try {
        v = jsonDecode(v);
      } catch (_) {
        return const [];
      }
    }
    if (v is! List) return const [];
    return v
        .whereType<Map>()
        .map((m) => WinAITutorCard.fromJson(Map<String, dynamic>.from(m)))
        .whereType<WinAITutorCard>()
        .toList();
  }

  /// Cartes enregistrées avec un message (pièces jointes de type « tutors »).
  static List<WinAITutorCard> fromAttachments(Object? attachments) {
    if (attachments is! List) return const [];
    for (final a in attachments.whereType<Map>()) {
      if (a['type'] == 'tutors') return listFrom(a['data']);
    }
    return const [];
  }
}

/// Cartes sous la réponse de WinAI : chacune ouvre la fiche du répétiteur.
class WinAITutorCards extends StatelessWidget {
  final List<WinAITutorCard> tutors;
  const WinAITutorCards(this.tutors, {super.key});

  @override
  Widget build(BuildContext context) {
    if (tutors.isEmpty) return const SizedBox.shrink();
    final s = WinTheme.of(context);
    final l = context.l10n;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SizedBox(height: 10),
      Text(l.winaiTutorsHeading, style: WinType.labelM(s.onStrong)),
      for (final t in tutors)
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: InkWell(
            borderRadius: BorderRadius.circular(WinRadii.md),
            onTap: () => Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => TutorPublicProfileScreen(
                    userId: t.userId,
                    initialTopics: t.subject == null ? const [] : [t.subject!]))),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: s.cardBg,
                border: Border.all(color: s.cardBorder),
                borderRadius: BorderRadius.circular(WinRadii.md),
              ),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: s.surface2,
                  backgroundImage: t.avatarUrl == null ? null : NetworkImage(t.avatarUrl!),
                  child: t.avatarUrl == null
                      ? Icon(PhosphorIconsRegular.chalkboardTeacher, size: 18, color: s.onMuted)
                      : null,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(t.name, style: WinType.titleS(s.onStrong)),
                    if (t.subjects.isNotEmpty)
                      Text(
                          [t.subjects.take(3).join(', '), if (t.levels.isNotEmpty) t.levels.take(2).join(', ')]
                              .join(' · '),
                          style: WinType.labelM(s.onMuted),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                    Text(
                        [
                          if (t.fromHourlyRateXaf != null) l.winaiTutorsFrom(WinFormat.xaf(t.fromHourlyRateXaf!)),
                          if (t.averageRating != null && t.reviewCount > 0)
                            '★ ${t.averageRating!.toStringAsFixed(1)} (${t.reviewCount})'
                          else
                            l.winaiTutorsNoReview,
                          if (t.isDiplomaVerified) l.winaiTutorsDiploma,
                          if (t.offersOnline) l.winaiTutorsOnline,
                        ].join(' · '),
                        style: WinType.labelM(s.onMuted)),
                    if (t.nextAvailableSlot != null)
                      Text(
                          l.winaiTutorsNextSlot(
                              '${WinFormat.dateShort(t.nextAvailableSlot!)} ${WinFormat.time(t.nextAvailableSlot!)}'),
                          style: WinType.labelM(s.onMuted)),
                    const SizedBox(height: 2),
                    Text(l.winaiTutorsOpen, style: WinType.labelM(s.primary)),
                  ]),
                ),
              ]),
            ),
          ),
        ),
    ]);
  }
}
