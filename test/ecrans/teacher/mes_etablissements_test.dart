import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/l10n/l10n.dart';
import 'package:winplus/teacher/teacher_institutions_screen.dart';
import 'package:winplus/widgets/win_widgets.dart';

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';

/// Lot 5 (étape 16e, parité mobile) : établissements de l'enseignant.
void main() {
  late FauxReseau faux;
  setUpAll(initialiserDates);
  setUp(() => faux = preparerEnvironnement());

  void serveur({List<Object> invitations = const [], List<Object> affiliations = const [], List<Object> classes = const []}) {
    faux.repond('GET', '/institution-network/affiliation/pending', invitations);
    faux.repond('GET', '/institution-network/affiliation/mine', affiliations);
    faux.repond('GET', '/logbook/teacher/classes', {'data': classes, 'success': true});
  }

  testWidgets('invitation reçue : accepter envoie le PUT et recharge', (tester) async {
    serveur(invitations: [
      {'id': 7, 'status': 'pending', 'institution': {'id': 3, 'name': 'Lycée de Biyem-Assi', 'city': 'Yaoundé'}},
    ]);
    faux.repond('PUT', '/institution-network/affiliation/7/accept', {'success': true});
    await monterEcran(tester, const TeacherInstitutionsScreen());
    final l = L10n.current;
    expect(find.text('Lycée de Biyem-Assi'), findsOneWidget);
    expect(find.text('Yaoundé · ${l.tinInviteText}'), findsOneWidget);
    await tester.tap(find.widgetWithText(WinButton, l.tinAccept));
    await reseau(tester);
    expect(faux.recues('PUT', '/institution-network/affiliation/7/accept'), hasLength(1));
    expect(faux.recues('GET', '/institution-network/affiliation/pending').length, greaterThan(1));
    expect(find.text(l.tinAccepted), findsOneWidget);
  });

  testWidgets('refuser une invitation', (tester) async {
    serveur(invitations: [
      {'id': 8, 'institution': {'id': 4, 'name': 'Prépa Excellence'}},
    ]);
    faux.repond('PUT', '/institution-network/affiliation/8/reject', {'success': true});
    await monterEcran(tester, const TeacherInstitutionsScreen());
    await tester.tap(find.widgetWithText(WinButton, L10n.current.tinReject));
    await reseau(tester);
    expect(faux.recues('PUT', '/institution-network/affiliation/8/reject'), hasLength(1));
  });

  testWidgets('affiliations avec leurs classes ; quitter après confirmation', (tester) async {
    serveur(affiliations: [
      {'id': 11, 'institution': {'id': 3, 'name': 'Lycée de Biyem-Assi', 'city': 'Yaoundé'}},
      {'id': 12, 'institution': {'id': 5, 'name': 'Collège Vogt'}},
    ], classes: [
      {'id': 1, 'name': 'Tle C', 'level': 'Tle', 'students': 32, 'institutionName': 'Lycée de Biyem-Assi'},
    ]);
    faux.repond('DELETE', '/institution-network/affiliation/12', {'success': true});
    await monterEcran(tester, const TeacherInstitutionsScreen());
    final l = L10n.current;
    expect(find.text(l.tinMine), findsOneWidget);
    expect(find.text('Tle C'), findsOneWidget);
    expect(find.text(l.tinNoClass), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, l.tinLeave).last);
    await pomper(tester);
    expect(find.text(l.tinLeaveTitle('Collège Vogt')), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, l.tinLeave).last);
    await reseau(tester);
    expect(faux.recues('DELETE', '/institution-network/affiliation/12'), hasLength(1));
  });

  testWidgets('rien : explication ; panne : erreur', (tester) async {
    serveur();
    await monterEcran(tester, const TeacherInstitutionsScreen());
    expect(find.text(L10n.current.tinEmptyTitle), findsOneWidget);
    faux.repond('GET', '/institution-network/affiliation/mine', {'error': 'x'}, statut: 500);
    await monterEcran(tester, const TeacherInstitutionsScreen(key: ValueKey('b')));
    expect(find.text(L10n.current.commonLoadError), findsOneWidget);
  });
}
