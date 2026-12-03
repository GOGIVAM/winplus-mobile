import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/auth/complete_profile_screen.dart';
import 'package:winplus/auth/onboarding_success_screen.dart';
import 'package:winplus/l10n/l10n.dart';
import 'package:winplus/widgets/win_widgets.dart';

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';

// Inscription d'un etablissement sur le mobile (03/12/2026), comme le site :
// mode (etablissement scolaire, cours de prepa, groupe de tutorat), type pour
// une ecole, nom, ville, puis cycles ; espace cree tout de suite, verifie
// ensuite par l'equipe WinPlus.
Finder _bouton(String libelle) => find.widgetWithText(WinButton, libelle);

void main() {
  late FauxReseau faux;

  setUpAll(initialiserDates);
  setUp(() {
    faux = preparerEnvironnement(prefs: {'user_role': 'institution'});
    faux.repond('GET', '/institution/onboarding',
        {'data': {'attached': false, 'institution': null}, 'success': true});
  });

  // Premier changement de style d'un texte apres le montage : l'echec de
  // chargement des polices google_fonts (sans reseau en test) relance la mise
  // en page pendant le dessin et declenche l'assertion « debugSize == size »
  // du TextPainter (meme symptome que le premier test de profil_initial_test).
  // Seule cette assertion est ignoree ; toute autre erreur fait echouer.
  Future<void> toucher(WidgetTester tester, Finder f) async {
    await tester.ensureVisible(f);
    await pomper(tester);
    await tester.tap(f);
    await pomper(tester);
    final e = tester.takeException();
    if (e != null && !'$e'.contains('debugSize == size')) throw e;
  }

  Future<void> remplirEtape1(WidgetTester tester, String mode, {String nom = 'Groupe Excellence'}) async {
    await toucher(tester, find.text(mode));
    await tester.enterText(find.byType(WinTextField).at(0), nom);
    await tester.enterText(find.byType(WinTextField).at(1), 'Douala');
    await pomper(tester);
  }

  testWidgets('les trois modes ; le type n\'est demande que pour un etablissement scolaire', (tester) async {
    await monterEcran(tester, const CompleteProfileScreen());
    await pomper(tester, const Duration(seconds: 1)); // polices chargées en tâche de fond
    final l = L10n.current;
    expect(find.text(l.instModeTitle), findsOneWidget);
    for (final m in [l.instModeSchool, l.instModePrepa, l.instModeTutoring]) {
      expect(find.text(m), findsOneWidget);
    }
    expect(find.text(l.instOnbTypeLabel), findsNothing);
    await toucher(tester, find.text(l.instModeSchool));
    expect(find.text(l.instOnbTypeLabel), findsOneWidget);
    expect(find.text(l.instTypeLycee), findsOneWidget);
    await toucher(tester, find.text(l.instModePrepa));
    expect(find.text(l.instOnbTypeLabel), findsNothing);
  });

  testWidgets('nom et ville obligatoires ; ecole : type obligatoire', (tester) async {
    await monterEcran(tester, const CompleteProfileScreen());
    await pomper(tester, const Duration(seconds: 1)); // polices chargées en tâche de fond
    final l = L10n.current;
    expect(tester.widget<WinButton>(_bouton(l.commonContinue)).onTap, isNull);
    await remplirEtape1(tester, l.instModeSchool);
    expect(tester.widget<WinButton>(_bouton(l.commonContinue)).onTap, isNull,
        reason: 'pas encore de type');
    await toucher(tester, find.text(l.instTypeLycee));
    expect(tester.widget<WinButton>(_bouton(l.commonContinue)).onTap, isNotNull);
  });

  testWidgets('groupe de tutorat : mode, type et cycles envoyes, espace cree et annonce en verification', (tester) async {
    faux.repond('PUT', '/institution/onboarding',
        {'data': {'attached': true, 'created': true, 'verified': false, 'mode': 'tutorat'}, 'success': true});
    await monterEcran(tester, const CompleteProfileScreen());
    await pomper(tester, const Duration(seconds: 1)); // polices chargées en tâche de fond
    final l = L10n.current;
    await remplirEtape1(tester, l.instModeTutoring);
    await toucher(tester, _bouton(l.commonContinue));
    await pomper(tester, const Duration(milliseconds: 400));
    expect(find.text(l.instOnbCyclesTitle), findsOneWidget);
    expect(tester.widget<WinButton>(_bouton(l.authFinish)).onTap, isNull);
    await toucher(tester, find.text(l.instCycleSecondary));
    await toucher(tester, _bouton(l.authFinish));
    await reseau(tester);
    await pomper(tester, const Duration(milliseconds: 600));

    final envoi = faux.recues('PUT', '/institution/onboarding').single.data as Map;
    expect(envoi['mode'], 'tutorat');
    expect(envoi['type'], 'groupe_tutorat');
    expect(envoi['name'], 'Groupe Excellence');
    expect(envoi['city'], 'Douala');
    expect(envoi['cycles'], ['secondaire']);
    expect(find.byType(OnboardingSuccessScreen), findsOneWidget);
    expect(find.text(l.instOnbCreated), findsOneWidget);
  });

  testWidgets('meme nom dans la meme ville : demande a l\'equipe annoncee', (tester) async {
    faux.repond('PUT', '/institution/onboarding',
        {'data': {'attached': false, 'reason': 'exists'}, 'success': true});
    await monterEcran(tester, const CompleteProfileScreen());
    await pomper(tester, const Duration(seconds: 1)); // polices chargées en tâche de fond
    final l = L10n.current;
    await remplirEtape1(tester, l.instModePrepa, nom: 'Prépa Polytech');
    await toucher(tester, _bouton(l.commonContinue));
    await pomper(tester, const Duration(milliseconds: 400));
    await toucher(tester, find.text(l.instCycleSecondary));
    await toucher(tester, _bouton(l.authFinish));
    await reseau(tester);
    await pomper(tester, const Duration(milliseconds: 600));
    expect((faux.recues('PUT', '/institution/onboarding').single.data as Map)['type'], 'centre_concours');
    expect(find.text(l.instOnbExists), findsOneWidget);
  });
}
