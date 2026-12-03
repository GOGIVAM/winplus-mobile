import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/institution/getting_started_card.dart';
import 'package:winplus/institution/license_screen.dart';
import 'package:winplus/l10n/l10n.dart';

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';

// Guide de demarrage selon le mode sur le mobile (03/12/2026, etape 1.3).
void main() {
  late FauxReseau faux;

  setUpAll(initialiserDates);
  setUp(() => faux = preparerEnvironnement(prefs: {'user_role': 'institution'}));

  Map<String, dynamic> reponse(String mode, List<String> faites, List<String> cles) => {
        'success': true,
        'data': {
          'mode': mode,
          'steps': [for (final k in cles) {'key': k, 'done': faites.contains(k), 'count': 0}],
          'done': faites.length,
          'total': cles.length,
        },
      };

  Future<void> monterCarte(WidgetTester tester) async {
    await monterEcran(tester, const Scaffold(body: SingleChildScrollView(child: InstitutionGettingStartedCard())));
    await reseau(tester);
    await pomper(tester, const Duration(seconds: 1));
  }

  testWidgets('groupe de tutorat : vocabulaire du mode et progression', (tester) async {
    faux.repond('GET', '/institution/onboarding/checklist',
        reponse('tutorat', ['groups'], ['profile', 'groups', 'students', 'timetable', 'homework', 'license']));
    await monterCarte(tester);
    final l = L10n.current;
    expect(find.text(l.instStartTitleTutoring), findsOneWidget);
    expect(find.text(l.instStartProgress(1, 6)), findsOneWidget);
    expect(find.text(l.instStartGroupsTutoring), findsOneWidget);
    expect(find.text(l.instStartTimetableTutoring), findsOneWidget);
  });

  testWidgets('prepa : sessions et candidats ; l\'etape licence ouvre l\'ecran de licence', (tester) async {
    faux.repond('GET', '/institution/onboarding/checklist',
        reponse('prepa', [], ['groups', 'students', 'license']));
    faux.repond('GET', '/institution/license', {'license': null, 'trialAvailable': true, 'grid': {}});
    await monterCarte(tester);
    final l = L10n.current;
    expect(find.text(l.instStartGroupsPrepa), findsOneWidget);
    expect(find.text(l.instStartStudentsPrepa), findsOneWidget);
    await tester.ensureVisible(find.text(l.instStartLicense));
    await pomper(tester);
    await tester.tap(find.text(l.instStartLicense));
    await reseau(tester);
    await pomper(tester, const Duration(seconds: 1));
    expect(find.byType(LicenseScreen), findsOneWidget);
  });

  testWidgets('tout est fait : rien n\'est affiche', (tester) async {
    faux.repond('GET', '/institution/onboarding/checklist',
        reponse('ecole', ['groups', 'license'], ['groups', 'license']));
    await monterCarte(tester);
    expect(find.text(L10n.current.instStartTitleSchool), findsNothing);
  });
}
