import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/auth/reset_password_screen.dart';
import 'package:winplus/services/deep_links.dart';
import 'package:winplus/services/visio_service.dart';
import 'package:winplus/shared/visio/visio_screen.dart';

/// Liens du site ouverts dans l'application : seul le lien « mot de passe
/// oublié » a un écran mobile, sur les hôtes du site.
void main() {
  test('lien de reinitialisation : ecran du nouveau mot de passe avec le jeton decode', () {
    final page = DeepLinks.pageFor(Uri.parse('https://winplus.cm/reset-password/abc%2B123'));
    expect(page, isA<ResetPasswordScreen>());
    expect((page! as ResetPasswordScreen).token, 'abc+123');
  });

  test('www et integration sont acceptes', () {
    expect(DeepLinks.pageFor(Uri.parse('https://www.winplus.cm/reset-password/t')), isA<ResetPasswordScreen>());
    expect(DeepLinks.pageFor(Uri.parse('https://integration.winplus.cm/reset-password/t')), isA<ResetPasswordScreen>());
  });

  test('lien d\'un cours en direct : ecran de la visio pour la seance ou le tutorat', () {
    final seance = DeepLinks.pageFor(Uri.parse('https://winplus.cm/visio/seance/12'));
    expect(seance, isA<VisioScreen>());
    expect((seance! as VisioScreen).type, VisioType.seance);
    expect((seance as VisioScreen).id, 12);
    final tutorat = DeepLinks.pageFor(Uri.parse('https://integration.winplus.cm/visio/tutorat/5'));
    expect((tutorat! as VisioScreen).type, VisioType.tutorat);
    expect(DeepLinks.pageFor(Uri.parse('https://winplus.cm/visio/autre/5')), isNull);
    expect(DeepLinks.pageFor(Uri.parse('https://winplus.cm/visio/seance/abc')), isNull);
  });

  test('lien en identifiant public (uuid) : salle ou fiche a resoudre par le serveur', () {
    const u = '3f2b8c1e-9a4d-4e21-8b6f-0c1d2e3f4a5b';
    expect(DeepLinks.pageFor(Uri.parse('https://winplus.cm/visio/tutorat/$u')), isNull);
    final salle = DeepLinks.refPublique(Uri.parse('https://winplus.cm/visio/tutorat/$u'))!;
    expect(salle.$1, VisioType.tutorat);
    expect(salle.$2, u);
    final fiche = DeepLinks.refPublique(Uri.parse('https://www.winplus.cm/sessions/$u'))!;
    expect(fiche.$1, VisioType.seance);
    expect(DeepLinks.refPublique(Uri.parse('https://winplus.cm/visio/seance/12')), isNull);
    expect(DeepLinks.refPublique(Uri.parse('https://winplus.cm/visio/autre/$u')), isNull);
    expect(DeepLinks.refPublique(Uri.parse('https://exemple.com/sessions/$u')), isNull);
    expect(DeepLinks.refPublique(Uri.parse('https://winplus.cm/sessions/abc')), isNull);
  });

  test('autre hote, autre chemin ou jeton absent : rien n\'est ouvert', () {
    expect(DeepLinks.pageFor(Uri.parse('https://exemple.com/reset-password/t')), isNull);
    expect(DeepLinks.pageFor(Uri.parse('https://winplus.cm/verify/ABC')), isNull);
    expect(DeepLinks.pageFor(Uri.parse('https://winplus.cm/reset-password/')), isNull);
    expect(DeepLinks.pageFor(Uri.parse('https://winplus.cm/reset-password/a/b')), isNull);
  });
}
