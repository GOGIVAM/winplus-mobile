import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/l10n/l10n.dart';
import 'package:winplus/shared/logbook_screens.dart';
import 'package:winplus/widgets/win_widgets.dart';

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';

/// Lot 5 (étape 16, parité mobile) : cahier de textes.
void main() {
  late FauxReseau faux;
  setUpAll(initialiserDates);
  setUp(() => faux = preparerEnvironnement());

  Map<String, Object?> entree(int id, {bool mine = false, String? hw, String? due}) => {
        'id': id,
        'studyGroupId': 4,
        'subject': 'Mathématiques',
        'lessonDate': '2025-12-01',
        'content': 'Limites de fonctions $id',
        'homeworkText': hw,
        'homeworkDue': due,
        'groupName': 'Tle C',
        'author': 'Paul Mbarga',
        'mine': mine,
      };

  testWidgets('enseignant : ses classes, ses séances modifiables, nouvelle séance', (tester) async {
    faux.repond('GET', '/logbook/teacher/classes', [
      {'id': 4, 'name': 'Tle C', 'students': 32, 'institutionName': 'Lycée de Bonamoussadi'},
    ]);
    faux.repond('GET', '/logbook/classes/4', [entree(1, mine: true, hw: 'Exercice 3', due: '2025-12-05')]);
    await monterEcran(tester, const TeacherLogbookScreen());
    final l = L10n.current;
    expect(find.text('Lycée de Bonamoussadi'), findsOneWidget);
    expect(find.text('Limites de fonctions 1'), findsOneWidget);
    expect(find.textContaining('Exercice 3'), findsOneWidget);
    expect(find.byTooltip(l.commonDelete), findsOneWidget);
    expect(find.text(l.lbkAdd), findsOneWidget);
  });

  testWidgets('écrire une séance : contenu obligatoire, puis corps envoyé', (tester) async {
    faux.repond('POST', '/logbook/classes/4', {'success': true});
    tester.view.physicalSize = const Size(800, 3000);
    await monterEcran(tester, const LogbookFormScreen(groupId: 4, className: 'Tle C'));
    tester.view.physicalSize = const Size(800, 3000);
    await pomper(tester);
    final l = L10n.current;
    await tester.tap(find.widgetWithText(WinChip, 'Maths'));
    await pomper(tester);
    await tester.tap(find.widgetWithText(WinButton, l.commonSave));
    await pomper(tester);
    expect(find.text(l.lbkNeedContent), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, 'Derivees');
    await tester.enterText(find.byType(TextField).last, 'Exercices 1 et 2');
    await pomper(tester);
    await tester.tap(find.widgetWithText(WinButton, l.commonSave));
    await reseau(tester);
    final body = faux.recues('POST', '/logbook/classes/4').single.data as Map;
    expect(body['subject'], 'Mathématiques');
    expect(body['content'], 'Derivees');
    expect(body['homeworkText'], 'Exercices 1 et 2');
    expect(body['homeworkDue'], null);
    expect(body['lessonDate'], matches(RegExp(r'^\d{4}-\d{2}-\d{2}$')));
  });

  testWidgets('établissement : lecture seule, peut retirer une séance', (tester) async {
    faux.repond('GET', '/institution/groups', [
      {'id': 4, 'name': 'Tle C', 'level': 'Tle', 'teachers': [{'id': 50, 'firstName': 'Paul', 'lastName': 'Mbarga'}]},
    ]);
    faux.repond('GET', '/logbook/classes/4', [entree(2)]);
    faux.repond('DELETE', '/logbook/entries/2', {'success': true});
    await monterEcran(tester, const InstitutionLogbookScreen());
    final l = L10n.current;
    expect(find.text('Paul Mbarga'), findsOneWidget);
    expect(find.text(l.lbkAdd), findsNothing);
    await tester.tap(find.byTooltip(l.commonDelete));
    await pomper(tester, const Duration(milliseconds: 400));
    await tester.tap(find.widgetWithText(TextButton, l.commonDelete));
    await reseau(tester);
    expect(faux.recues('DELETE', '/logbook/entries/2'), hasLength(1));
  });

  testWidgets('élève ou parent : travail à faire puis derniers cours', (tester) async {
    faux.repond('GET', '/logbook/mine', [
      entree(1),
      entree(2, hw: 'Exercice 3', due: '2025-12-10'),
      entree(3, hw: 'Ancien devoir', due: '2025-11-20'),
    ]);
    await monterEcran(tester, MyLogbookScreen(now: DateTime(2025, 12, 3)));
    final l = L10n.current;
    expect(faux.recues('GET', '/logbook/mine').single.queryParameters['days'], 30);
    final todo = tester.getTopLeft(find.text(l.lbkTodo)).dy;
    final recent = tester.getTopLeft(find.text(l.lbkRecent)).dy;
    final exo = tester.getTopLeft(find.textContaining('Exercice 3')).dy;
    final ancien = tester.getTopLeft(find.textContaining('Ancien devoir')).dy;
    expect(todo < exo && exo < recent, isTrue);
    expect(ancien, greaterThan(recent));
  });
}
