import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/institution/prepa_results_screen.dart';
import 'package:winplus/l10n/l10n.dart';
import 'package:winplus/services/prepa_results_service.dart';
import 'package:winplus/shared/my_prepa_progress_card.dart';
import 'package:winplus/shared/prepa_rates_section.dart';
import 'package:winplus/widgets/win_widgets.dart';

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';

/// Mode prépa, lot 3 étape 11 (07/12/2026), comme le site : progression vers
/// l'objectif, résultats réels saisis par l'établissement, taux de réussite
/// publié au choix de l'établissement (à partir de 5 présents, filtré par le
/// serveur) et affiché sur la page d'un concours.
void main() {
  late FauxReseau faux;
  setUpAll(initialiserDates);
  setUp(() => faux = preparerEnvironnement(prefs: {'user_role': 'institution'}));

  Map<String, dynamic> progression(double? last, double? trend, double? target) => {
        'points': last == null
            ? []
            : [
                {'title': 'CB n°1', 'average': last - (trend ?? 0)},
                {'title': 'CB n°2', 'average': last},
              ],
        'last': last, 'trend': trend, 'target': target,
        'gap': last != null && target != null ? last - target : null,
      };

  final exam = {'type': 'BAC_C', 'label': 'Baccalauréat C', 'date': '2027-06-10T00:00:00Z'};

  Map<String, dynamic> overview(bool publish) => {
        'data': {
          'publishSuccessRate': publish, 'minPresented': 5,
          'rates': [
            {'examLabel': 'Baccalauréat C', 'year': 2026, 'admitted': 8, 'absent': 1, 'presented': 10, 'rate': 80, 'publishable': true},
            {'examLabel': 'Baccalauréat D', 'year': 2026, 'admitted': 2, 'absent': 0, 'presented': 3, 'rate': 67, 'publishable': false},
          ],
          'sessions': [
            {'id': 7, 'name': 'Prépa Bac C 2027', 'exam': exam, 'year': 2027, 'candidates': [
              {'studentId': 11, 'name': 'Awa Ndi', 'progress': progression(12.5, 1.5, 12), 'result': null},
              {'studentId': 12, 'name': 'Paul Eto', 'progress': progression(null, null, null),
               'result': {'outcome': 'echoue', 'mention': null, 'year': 2027}},
            ]},
          ],
        },
        'success': true,
      };

  Future<void> haut(WidgetTester tester, Widget w) async {
    telephone(tester);
    tester.view.physicalSize = const Size(800, 4000);
    await monter(tester, ecran(w));
    await reseau(tester);
  }

  test('écart signé au dixième', () {
    expect(signedMark(1.5), '+1,5');
    expect(signedMark(-2), '−2');
    expect(signedMark(0.04), '0');
  });

  testWidgets('taux par examen et par année, publiable à partir de 5 présents, publication au choix', (tester) async {
    faux.repond('GET', '/institution/prepa-results', overview(false));
    faux.repond('PUT', '/institution/prepa-results/settings', {'success': true});
    await haut(tester, const PrepaResultsScreen());
    final l = L10n.current;
    expect(find.text('Baccalauréat C · 2026'), findsOneWidget);
    expect(find.text('80 %'), findsOneWidget);
    expect(find.text('${l.rrAdmittedOf(8, 10)} · ${l.rrAbsents(1)}'), findsOneWidget);
    expect(find.text(l.rrNotPublishable(5)), findsOneWidget);
    expect(find.text(l.rrPrivate), findsOneWidget);
    expect(find.textContaining(l.rrEntered(1, 2)), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('publier-taux')));
    await reseau(tester);
    expect((faux.recues('PUT', '/institution/prepa-results/settings').single.data as Map)['publishSuccessRate'], true);
    expect(find.text(l.rrPublic), findsOneWidget);
  });

  testWidgets('session : progression de chaque candidat et saisie des résultats avec mention', (tester) async {
    faux.repond('PUT', '/institution/prepa-results/7/results', {'success': true});
    final ses = ResultsSession.fromJson(Map<String, dynamic>.from((overview(true)['data'] as Map)['sessions'][0] as Map));
    await haut(tester, lanceur(PrepaSessionResultsScreen(session: ses)));
    await ouvrir(tester);
    final l = L10n.current;
    expect(find.text('${l.rrLast('12,5')} · ${l.rrTrend('+1,5')} · ${l.rrTarget('12')}'), findsOneWidget);
    expect(find.text(l.rrAboveTarget('+0,5')), findsOneWidget);
    expect(find.text(l.rrNoContest), findsOneWidget);
    // Mention seulement une fois un résultat choisi.
    expect(find.byKey(const ValueKey('mention-11')), findsNothing);
    expect(find.byKey(const ValueKey('mention-12')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('resultat-11-admis')));
    await pomper(tester);
    await tester.enterText(find.byKey(const ValueKey('mention-11')), 'Mention Bien');
    await tester.tap(find.byKey(const ValueKey('resultat-12-aucun')));
    await pomper(tester);
    tester.widget<WinButton>(find.widgetWithText(WinButton, l.rrSave)).onTap!();
    await reseau(tester);
    final corps = faux.recues('PUT', '/institution/prepa-results/7/results').single.data as Map;
    expect(corps['results'], [
      {'studentId': 11, 'outcome': 'admis', 'mention': 'Mention Bien'},
      {'studentId': 12, 'outcome': null, 'mention': null},
    ]);
  });

  testWidgets('candidat : objectif, écart et compte à rebours', (tester) async {
    faux.repond('GET', '/institution/prepa-results/progress', {'data': [
      {'groupId': 7, 'groupName': 'Prépa Bac C 2027', 'exam': exam, 'progress': progression(11, -1, 12), 'result': null},
    ], 'success': true});
    await monterEcran(tester, const Scaffold(body: SingleChildScrollView(child: MyPrepaProgressCard())));
    final l = L10n.current;
    expect(find.text(l.rrMyTitle), findsOneWidget);
    expect(find.text(l.rrToGo('1')), findsOneWidget);
    expect(find.textContaining('${l.rrLast('11')} · ${l.rrTrend('−1')} · ${l.rrTarget('12')}'), findsOneWidget);
    expect(find.text('CB n°1 12/20 · CB n°2 11/20'), findsOneWidget);
  });

  testWidgets('parent : progression de l\'enfant (childId) et résultat réel avec mention', (tester) async {
    faux.repond('GET', '/institution/prepa-results/progress', {'data': [
      {'groupId': 7, 'groupName': 'Prépa Bac C 2027', 'exam': exam, 'progress': progression(11, -1, 12),
       'result': {'outcome': 'admis', 'mention': 'Mention Bien', 'year': 2027}},
    ], 'success': true});
    await monterEcran(tester, const Scaffold(body: SingleChildScrollView(child: MyPrepaProgressCard(childId: 11))));
    expect(find.text('${L10n.current.rrAdmitted} · Mention Bien'), findsOneWidget);
    expect(faux.recues('GET', '/institution/prepa-results/progress').single.queryParameters['childId'], 11);
  });

  testWidgets('sans session de prépa : rien', (tester) async {
    faux.repond('GET', '/institution/prepa-results/progress', {'data': [], 'success': true});
    await monterEcran(tester, const Scaffold(body: MyPrepaProgressCard()));
    expect(find.text(L10n.current.rrMyTitle), findsNothing);
  });

  testWidgets('page d\'un concours : prépas qui publient, admis, présents et année ; rien sinon', (tester) async {
    faux.repond('GET', '/prepa-results/public', {'data': [
      {'institutionName': 'Prépa Excellence', 'city': 'Yaoundé', 'examLabel': 'Baccalauréat C', 'year': 2026, 'admitted': 8, 'presented': 10, 'rate': 80},
    ], 'success': true});
    await monterEcran(tester, const Scaffold(body: SingleChildScrollView(child: PrepaRatesSection(slug: 'bac', name: 'BAC'))));
    final l = L10n.current;
    expect(find.text(l.rrPublicTitle('BAC')), findsOneWidget);
    expect(find.text('Prépa Excellence'), findsOneWidget);
    expect(find.text('80 %'), findsOneWidget);
    expect(find.text(l.rrPublicDetail(8, 10, 'Baccalauréat C', '2026')), findsOneWidget);
    expect(faux.recues('GET', '/prepa-results/public').single.queryParameters['concours'], 'bac');
  });

  testWidgets('page d\'un concours sans taux publié : rien', (tester) async {
    faux.repond('GET', '/prepa-results/public', {'data': [], 'success': true});
    await monterEcran(tester, const Scaffold(body: PrepaRatesSection(slug: 'essec', name: 'ESSEC')));
    expect(find.text(L10n.current.rrPublicTitle('ESSEC')), findsNothing);
  });
}
