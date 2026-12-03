import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/l10n/l10n.dart';
import 'package:winplus/shared/institution_code_card.dart';
import 'package:winplus/widgets/win_widgets.dart';

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';

// « J'ai un code d'etablissement » sur le mobile (03/12/2026, etape 1.2) :
// l'eleve ou le parent saisit le code personnel remis par l'etablissement.
Finder _bouton(String libelle) => find.widgetWithText(WinButton, libelle);

void main() {
  late FauxReseau faux;

  setUpAll(initialiserDates);
  setUp(() => faux = preparerEnvironnement(prefs: {'user_role': 'student'}));

  Future<void> monterCarte(WidgetTester tester, {VoidCallback? onClaimed}) async {
    await monterEcran(tester, Scaffold(body: SingleChildScrollView(
        padding: const EdgeInsets.all(16), child: InstitutionCodeCard(onClaimed: onClaimed))));
    await pomper(tester, const Duration(seconds: 1));
  }

  testWidgets('bouton inactif tant que le code n\'a pas 8 caracteres ; envoi du code normalise', (tester) async {
    faux.repond('POST', '/institution-invites/claim', {
      'success': true,
      'data': {'joinedAs': 'student', 'institutionName': 'Groupe Excellence', 'groupName': 'Tle D'},
    });
    var rappele = 0;
    await monterCarte(tester, onClaimed: () => rappele++);
    final l = L10n.current;
    expect(tester.widget<WinButton>(_bouton(l.instCodeSubmit)).onTap, isNull);
    await tester.enterText(find.byType(TextField), 'abcd-234');
    await pomper(tester);
    expect(tester.widget<WinButton>(_bouton(l.instCodeSubmit)).onTap, isNull);
    await tester.enterText(find.byType(TextField), 'abcd-2345');
    await pomper(tester);
    await tester.tap(_bouton(l.instCodeSubmit));
    await reseau(tester);
    await pomper(tester);
    expect(faux.recues('POST', '/institution-invites/claim').single.data, {'code': 'ABCD2345'});
    expect(find.text(l.instCodeStudentDone('Groupe Excellence', 'Tle D')), findsOneWidget);
    expect(rappele, 1);
  });

  testWidgets('code inconnu : message du serveur affiche', (tester) async {
    faux.repond('POST', '/institution-invites/claim',
        {'success': false, 'error': 'Code inconnu. Vérifiez-le auprès de votre établissement.'}, statut: 404);
    await monterCarte(tester);
    await tester.enterText(find.byType(TextField), 'ZZZZ9999');
    await pomper(tester);
    await tester.tap(_bouton(L10n.current.instCodeSubmit));
    await reseau(tester);
    await pomper(tester);
    expect(find.text('Code inconnu. Vérifiez-le auprès de votre établissement.'), findsOneWidget);
  });
}
