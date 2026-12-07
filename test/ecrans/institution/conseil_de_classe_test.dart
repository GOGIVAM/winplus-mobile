import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/institution/class_council_screen.dart';
import 'package:winplus/l10n/l10n.dart';
import 'package:winplus/widgets/win_widgets.dart';

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';

/// Lot 5 (étape 16g, parité mobile) : conseil de classe.
void main() {
  late FauxReseau faux;
  setUpAll(initialiserDates);
  setUp(() => faux = preparerEnvironnement());

  Map<String, dynamic> bulletin(int id, String nom, double? moyenne) => {
        'studentId': id, 'studentName': nom, 'average': moyenne, 'classAverage': 60.0,
        'quizCount': 4, 'homeworkGiven': 2, 'homeworkDone': 1, 'activeDays': 9, 'subjects': [],
      };

  Future<void> preparer(WidgetTester tester) async {
    faux.repond('GET', '/institution/groups', [
      {'id': 3, 'name': 'Tle C', 'memberCount': 2, 'level': 'Tle'},
    ]);
    faux.repond('POST', '/institution/bulletins/class-preview', {
      'data': [bulletin(1, 'Ada Eto', 80), bulletin(2, 'Bob Nku', null)],
      'success': true,
    });
    tester.view.physicalSize = const Size(800, 3200);
    await monterEcran(tester, const ClassCouncilScreen());
    tester.view.physicalSize = const Size(800, 3200);
    await pomper(tester);
    final l = L10n.current;
    expect(find.widgetWithText(WinButton, l.ccPrepare), findsOneWidget);
    await tester.tap(find.widgetWithText(WinChip, 'Tle C (2)'));
    await pomper(tester);
    await tester.tap(find.widgetWithText(WinButton, l.ccPrepare));
    await reseau(tester);
  }

  testWidgets('préparer : classe et période envoyées, élèves classés', (tester) async {
    await preparer(tester);
    final d = faux.recues('POST', '/institution/bulletins/class-preview').single.data as Map;
    expect(d['groupId'], 3);
    expect(d['from'], isA<String>());
    final l = L10n.current;
    expect(find.text('Ada Eto'), findsOneWidget);
    expect(find.text('16/20 · ${l.ccRowMeta(4, '1/2', 9)}'), findsOneWidget);
    expect(find.text('—'), findsWidgets);
  });

  testWidgets('WinAI remplit les appréciations vides seulement', (tester) async {
    faux.repond('POST', '/institution/bulletins/appreciation', {'data': {'appreciation': 'Bon trimestre.'}});
    await preparer(tester);
    await tester.enterText(find.byKey(const ValueKey('cc-app-1')), 'Excellent travail.');
    await tester.tap(find.widgetWithText(WinButton, L10n.current.ccSuggestAll));
    await reseau(tester);
    final envois = faux.recues('POST', '/institution/bulletins/appreciation');
    expect(envois, hasLength(1));
    expect((envois.single.data as Map)['studentId'], 2);
    expect(find.text('Excellent travail.'), findsOneWidget);
    expect(find.text('Bon trimestre.'), findsOneWidget);
  });

  testWidgets('partager tout : nom de période exigé, puis un envoi par élève', (tester) async {
    faux.repond('POST', '/institution/bulletins', {'data': {'id': 1, 'parents': 1}});
    await preparer(tester);
    final l = L10n.current;
    await tester.tap(find.widgetWithText(WinButton, l.ccShareAll));
    await pomper(tester);
    expect(find.text(l.bullNeedLabel), findsOneWidget);
    await tester.enterText(find.byKey(const ValueKey('cc-label')), '1er trimestre');
    await tester.tap(find.widgetWithText(WinButton, l.ccShareAll));
    await pomper(tester);
    await tester.tap(find.widgetWithText(TextButton, l.ccShare));
    await reseau(tester);
    final envois = faux.recues('POST', '/institution/bulletins');
    expect(envois, hasLength(2));
    expect((envois.first.data as Map)['periodLabel'], '1er trimestre');
    expect(find.text(l.ccShared(2)), findsOneWidget);
  });
}
