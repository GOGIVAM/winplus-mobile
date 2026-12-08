import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/institution/reports_screen.dart';
import 'package:winplus/l10n/l10n.dart';
import 'package:winplus/services/institution_reports_service.dart';
import 'package:winplus/widgets/win_widgets.dart';

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';

/// Lot 5 (étape 16h, parité mobile) : les quatre rapports à exporter.
void main() {
  late FauxReseau faux;
  setUpAll(initialiserDates);
  setUp(() => faux = preparerEnvironnement());

  test('CSV : colonnes de la première ligne, séparateur « ; », guillemets', () {
    expect(reportCsv(const []), '');
    expect(
        reportCsv([
          {'group': 'Tle C', 'students': 30, 'avgScore': 62},
          {'group': 'Sans "groupe"; ici', 'students': 2, 'avgScore': null},
        ]),
        'group;students;avgScore\nTle C;30;62\n"Sans ""groupe""; ici";2;');
  });

  Future<void> monter(WidgetTester tester) async {
    faux.repond('GET', '/institution/me', {'data': {'id': 4, 'name': 'Lycée'}, 'success': true});
    tester.view.physicalSize = const Size(800, 3200);
    await monterEcran(tester, const ReportsScreen());
    tester.view.physicalSize = const Size(800, 3200);
    await reseau(tester);
  }

  Finder generer(int i) => find.widgetWithText(WinButton, L10n.current.irpGenerate).at(i);

  testWidgets('par classe sur 90 jours : requête et résumé du rapport prêt', (tester) async {
    faux.repond('POST', '/institution/4/reports', {
      'type': 'group', 'periodDays': 90, 'generatedAt': '2026-12-07T10:00:00Z',
      'report': [
        {'group': 'Tle C', 'students': 30, 'quizzes': 120, 'avgScore': 62},
        {'group': '1re D', 'students': 25, 'quizzes': 80, 'avgScore': 55},
      ],
    });
    await monter(tester);
    final l = L10n.current;
    await tester.tap(find.widgetWithText(WinChip, l.irpDays(90)));
    await pomper(tester);
    await tester.tap(generer(1));
    await reseau(tester);
    final q = faux.recues('POST', '/institution/4/reports').single.queryParameters;
    expect(q['type'], 'group');
    expect(q['period'], 90);
    expect(find.textContaining(l.irpGroup), findsWidgets);
    expect(find.widgetWithText(WinButton, l.irpShareCsv), findsOneWidget);
  });

  testWidgets('rapport individuel : élève exigé, choisi dans l\'annuaire', (tester) async {
    faux.repond('GET', '/institution/4/students', {
      'data': [
        {'id': 1, 'studentId': 77, 'firstName': 'Ada', 'lastName': 'Eto', 'email': 'ada@x.cm'},
      ],
      'total': 1,
    });
    faux.repond('POST', '/institution/4/reports', {'report': {'student': 'Ada Eto', 'avgScore': 70}});
    await monter(tester);
    final l = L10n.current;
    await tester.tap(generer(3));
    await pomper(tester);
    expect(find.text(l.irpNeedStudent), findsOneWidget);
    expect(faux.recues('POST', '/institution/4/reports'), isEmpty);
    await tester.enterText(find.byKey(const ValueKey('irp-search')), 'Ada');
    await reseau(tester);
    await tester.tap(find.text('Ada Eto'));
    await pomper(tester);
    await tester.tap(generer(3));
    await reseau(tester);
    final q = faux.recues('POST', '/institution/4/reports').single.queryParameters;
    expect(q['type'], 'individual');
    expect(q['studentId'], 77);
  });

  testWidgets('refus du serveur : message d\'erreur', (tester) async {
    faux.repond('POST', '/institution/4/reports', {'error': 'x'}, statut: 500);
    await monter(tester);
    await tester.tap(generer(0));
    await reseau(tester);
    expect(find.text(L10n.current.irpError), findsOneWidget);
  });
}
