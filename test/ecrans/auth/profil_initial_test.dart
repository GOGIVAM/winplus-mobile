import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/auth/complete_profile_screen.dart';
import 'package:winplus/auth/onboarding_success_screen.dart';
import 'package:winplus/l10n/l10n.dart';
import 'package:winplus/widgets/win_widgets.dart';
import 'package:winplus/widgets/win_mascot.dart';

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';

Finder _bouton(String libelle) => find.widgetWithText(WinButton, libelle);

void main() {
  late FauxReseau faux;

  setUpAll(initialiserDates);

  void sessionRole(String role) => faux = preparerEnvironnement(prefs: {'user_role': role});

  group('Eleve', () {
    setUp(() => sessionRole('student'));

    /// Écran haut : toutes les cartes et pastilles restent visibles sans défiler.
    Future<void> monterProfil(WidgetTester tester) async {
      tester.view.physicalSize = const Size(800, 3200);
      await monterEcran(tester, const CompleteProfileScreen());
      tester.view.physicalSize = const Size(800, 3200);
      await pomper(tester);
    }

    Future<void> toucher(WidgetTester tester, Finder f) async {
      await tester.tap(f);
      await pomper(tester);
    }

    testWidgets('etape 1 : enseignement, puis classe ; « Continuer » inactif tant que rien n\'est choisi', (tester) async {
      await monterProfil(tester);
      final l = L10n.current;
      expect(find.text(l.cpfTitleSystem), findsOneWidget);
      expect(find.text(l.cpfSubSystem), findsOneWidget);
      for (final t in [l.cpfSysPrimary, l.cpfSysGeneral, l.cpfSysTechnical, l.cpfSysAnglo, l.cpfSysHigher, l.cpfSysConcours]) {
        expect(find.text(t), findsOneWidget);
      }
      expect(find.text(l.authDobOptional), findsNothing, reason: 'la date de naissance est demandee a la derniere etape');
      expect(find.byTooltip(l.cpfPrevStep), findsNothing);
      expect(tester.widget<WinButton>(_bouton(l.commonContinue)).onTap, isNull);
      await toucher(tester, find.text(l.cpfSysGeneral));
      expect(find.text(l.cpfTitleClass), findsOneWidget);
      expect(tester.widget<WinButton>(_bouton(l.commonContinue)).onTap, isNull);
      expect(find.byTooltip(l.cpfPrevStep), findsOneWidget);
    });

    testWidgets('Terminale C : classe, serie puis objectif ; profil et « Mon programme » enregistres, ecran de succes', (tester) async {
      faux.repond('PUT', '/users/profile', {});
      faux.repond('PUT', '/curriculum/me/selection', {});
      await monterProfil(tester);
      final l = L10n.current;
      await toucher(tester, find.text(l.cpfSysGeneral));
      await toucher(tester, find.text('Terminale'));
      expect(find.text(l.cpfTitleSeries), findsOneWidget);
      expect(find.text(l.cpfSeriesC), findsOneWidget);
      await toucher(tester, find.text('C'));
      expect(find.text(l.authStudentGoalTitle), findsOneWidget);
      expect(find.text(l.authDobOptional), findsOneWidget);
      expect(tester.widget<WinButton>(_bouton(l.authFinish)).onTap, isNull);
      await toucher(tester, find.text('Baccalauréat C'));
      await tester.tap(_bouton(l.authFinish));
      await reseau(tester);
      await pomper(tester, const Duration(milliseconds: 500));
      expect(faux.recues('PUT', '/users/profile').single.data,
          {'level': 'Terminale C', 'specialization': 'Série C', 'targetExam': 'Baccalauréat C'});
      expect(faux.recues('PUT', '/curriculum/me/selection').single.data, {'level': 'tle', 'series': 'C'});
      expect(find.byType(OnboardingSuccessScreen), findsOneWidget);
    });

    testWidgets('revenir en arriere et changer de classe remplace le choix et son objectif', (tester) async {
      faux.repond('PUT', '/users/profile', {});
      faux.repond('PUT', '/curriculum/me/selection', {});
      await monterProfil(tester);
      final l = L10n.current;
      await toucher(tester, find.text(l.cpfSysGeneral));
      await toucher(tester, find.text('3ème'));
      await toucher(tester, find.text('BEPC'));
      await toucher(tester, find.byTooltip(l.cpfPrevStep));
      expect(find.text(l.cpfTitleClass), findsOneWidget);
      await toucher(tester, find.text('4ème'));
      expect(tester.widget<WinButton>(_bouton(l.authFinish)).onTap, isNull, reason: 'une autre classe efface l\'objectif');
      await toucher(tester, find.text('BEPC'));
      await tester.tap(_bouton(l.authFinish));
      await reseau(tester);
      expect(faux.recues('PUT', '/users/profile').single.data,
          {'level': '4ème', 'specialization': '', 'targetExam': 'BEPC'});
      expect(faux.recues('PUT', '/curriculum/me/selection').single.data, {'level': '4e', 'series': null});
    });

    testWidgets('objectif concours : directement les concours, sans classe ni « Mon programme »', (tester) async {
      faux.repond('PUT', '/users/profile', {});
      await monterProfil(tester);
      final l = L10n.current;
      await toucher(tester, find.text(l.cpfSysConcours));
      expect(find.text(l.authStudentGoalTitle), findsOneWidget);
      await toucher(tester, find.text('ENSP Yaoundé'));
      await tester.tap(_bouton(l.authFinish));
      await reseau(tester);
      expect(faux.recues('PUT', '/users/profile').single.data,
          {'level': 'Préparation Concours', 'specialization': 'Préparation Concours', 'targetExam': 'ENSP Yaoundé'});
      expect(faux.recues('PUT', '/curriculum/me/selection'), isEmpty);
    });

    testWidgets('superieur : parcours, annee, filiere trouvee par la recherche, diplome vise', (tester) async {
      faux.repond('PUT', '/users/profile', {});
      faux.repond('PUT', '/curriculum/me/selection', {});
      await monterProfil(tester);
      final l = L10n.current;
      await toucher(tester, find.text(l.cpfSysHigher));
      expect(find.text(l.cpfTitleTrack), findsOneWidget);
      expect(find.text(l.cpfTrackUniversityHint), findsOneWidget);
      await toucher(tester, find.text('Université'));
      expect(find.text(l.cpfTitleYear), findsOneWidget);
      await toucher(tester, find.text('Licence 1'));
      expect(find.text(l.cpfTitleFiliere), findsOneWidget);
      await tester.enterText(find.byType(TextField).first, 'introuvable');
      await pomper(tester);
      expect(find.text(l.cpfNoFiliere), findsOneWidget);
      await tester.enterText(find.byType(TextField).first, 'droit priv');
      await pomper(tester);
      await toucher(tester, find.text('Droit privé'));
      await toucher(tester, find.text('Licence'));
      await tester.tap(_bouton(l.authFinish));
      await reseau(tester);
      expect(faux.recues('PUT', '/users/profile').single.data,
          {'level': 'Licence 1', 'specialization': 'Droit privé', 'targetExam': 'Licence'});
      expect(faux.recues('PUT', '/curriculum/me/selection').single.data, {'level': 'l1', 'series': null});
    });
  });

  group('Autres roles', () {
    testWidgets('etablissement deja rattache : pas de questionnaire, ecran de succes directement', (tester) async {
      sessionRole('institution');
      faux.repond('GET', '/institution/onboarding', {
        'data': {'attached': true, 'institution': {'id': 4, 'name': 'Lycée X', 'mode': 'ecole', 'verified': true}},
        'success': true,
      });
      await monterEcran(tester, const CompleteProfileScreen());
      expect(find.byType(OnboardingSuccessScreen), findsOneWidget);
      expect(find.text(L10n.current.authSuccessInstitution), findsOneWidget);
    });

    testWidgets('professeur : questionnaire sur les matieres enseignees, « Continuer » inactif', (tester) async {
      sessionRole('teacher');
      await monterEcran(tester, const CompleteProfileScreen());
      final l = L10n.current;
      expect(find.text(l.authTeacherSubjectsTitle), findsOneWidget);
      expect(find.text(l.authTeacherSubjectsHint), findsOneWidget);
      expect(tester.widget<WinButton>(_bouton(l.commonContinue)).onTap, isNull);
      expect(find.byType(OnboardingSuccessScreen), findsNothing);
    });

    testWidgets('parent : questionnaire dedie, pas l\'ecran de succes', (tester) async {
      sessionRole('parent');
      await monterEcran(tester, const CompleteProfileScreen());
      expect(find.byType(OnboardingSuccessScreen), findsNothing);
      expect(find.text(L10n.current.authStudentLevelTitle), findsNothing);
      expect(find.text(L10n.current.authTeacherSubjectsTitle), findsNothing);
      expect(find.byType(WinButton), findsWidgets);
    });

    testWidgets('role inconnu ou absent : parcours eleve par defaut', (tester) async {
      sessionRole('autre');
      await monterEcran(tester, const CompleteProfileScreen());
      expect(find.text(L10n.current.cpfTitleSystem), findsOneWidget);
    });

    testWidgets('chargement du role : indicateur avant lecture de la session', (tester) async {
      sessionRole('student');
      telephone(tester);
      await monter(tester, ecran(const CompleteProfileScreen()));
      expect(find.byType(WinLoadingState), findsOneWidget);
      await reseau(tester);
      expect(find.byType(WinLoadingState), findsNothing);
    });
  });
}
