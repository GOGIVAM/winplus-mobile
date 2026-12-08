import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter_custom_tabs/flutter_custom_tabs.dart' as custom_tabs;
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// Ouverture d'une page du site dans le navigateur du téléphone, et partage
/// d'un lien par les applications installées (WhatsApp, e-mail, copie...).
class ExternalLinks {
  ExternalLinks._();

  /// Teal du logo WinPlus, pour la barre de l'onglet intégré.
  static const Color _teal = Color(0xFF33BBAF);

  /// Ouvre [url] dans le navigateur. `false` si aucune application ne peut
  /// l'ouvrir : l'appelant affiche alors un message ou propose de copier.
  static Future<bool> open(String url) async {
    try {
      return await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }

  /// Ouvre la salle de visio.
  ///
  /// Android : onglet intégré (Chrome Custom Tabs) à la barre teal WinPlus,
  /// sans quitter l'application ; la caméra, le micro et le partage d'écran de
  /// Jitsi y fonctionnent comme dans Chrome.
  /// iOS : Safari plein écran (SFSafariViewController bloque la caméra/micro de
  /// getUserMedia, ce qui casserait le cours), donc le navigateur du système.
  ///
  /// `false` si l'ouverture échoue : l'appelant propose de rouvrir.
  static Future<bool> openVisio(String url) async {
    if (Platform.isIOS) return open(url);
    try {
      await custom_tabs.launchUrl(
        Uri.parse(url),
        customTabsOptions: custom_tabs.CustomTabsOptions(
          colorSchemes: custom_tabs.CustomTabsColorSchemes.defaults(toolbarColor: _teal),
          shareState: custom_tabs.CustomTabsShareState.off,
          showTitle: true,
          urlBarHidingEnabled: true,
        ),
      );
      return true;
    } catch (_) {
      // Pas de Custom Tabs disponible : navigateur externe en secours.
      return open(url);
    }
  }

  /// Partage [url] par la feuille de partage du système. [subject] sert de
  /// titre (e-mail, par exemple).
  static Future<void> share(String url, {String? subject}) async {
    try {
      await SharePlus.instance.share(ShareParams(uri: Uri.parse(url), subject: subject));
    } catch (_) {
      // Rien à faire : la feuille de partage est un plus.
    }
  }
}
