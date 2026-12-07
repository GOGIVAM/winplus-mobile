import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/institution/mock_exams_screen.dart';
import 'package:winplus/institution/prepa_contests_screen.dart';
import 'package:winplus/l10n/l10n.dart';
import 'package:winplus/services/prepa_contests_service.dart';
import 'package:winplus/shared/my_prepa_contests_card.dart';
import 'package:winplus/widgets/win_widgets.dart';

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';

/// Mode prépa, lot 3 étape 10 (07/12/2026), comme le site : concours blancs à
/// plusieurs épreuves (coefficients, note sur 20, classement, admissibilité
/// simulée), saisie des copies papier, publication ; résultats du candidat.
void main() {
  late FauxReseau faux;
  setUpAll(initialiserDates);
  setUp(() => faux = preparerEnvironnement(prefs: {'user_role': 'institution'}));

  Map<String, dynamic> detail({bool published = false}) => {
        'id': 9, 'title': 'Concours blanc ENSP n°1', 'published': published, 'admitCount': 1, 'passMark': 10, 'eliminatoryMark': 5,
        'papers': [
          {'id': 1, 'subject': 'Mathématiques', 'coefficient': 4, 'maxMark': 20, 'mockExamId': null, 'mockExamTitle': null, 'online': false},
          {'id': 2, 'subject': 'Physique', 'coefficient': 2, 'maxMark': 20, 'mockExamId': 30, 'mockExamTitle': 'Physique en ligne', 'online': true},
        ],
        'paperAverages': [{'paperId': 1, 'average': 14.5, 'noted': 2}, {'paperId': 2, 'average': 12, 'noted': 2}],
        'candidates': 2, 'ranked': 2, 'admissible': 1, 'admissionBar': 14.67,
        'rows': [
          {'studentId': 11, 'name': 'Awa Ndi', 'groupName': 'Prépa ENSP', 'average': 14.67, 'partialAverage': 14.67, 'rank': 1, 'status': 'ranked',
           'admissible': true, 'eliminated': false,
           'marks': [{'paperId': 1, 'mark': 14, 'absent': false, 'source': 'entered'}, {'paperId': 2, 'mark': 16, 'absent': false, 'source': 'online'}]},
          {'studentId': 12, 'name': 'Paul Eto', 'groupName': 'Prépa ENSP', 'average': 12.67, 'partialAverage': 12.67, 'rank': 2, 'status': 'ranked',
           'admissible': false, 'eliminated': false,
           'marks': [{'paperId': 1, 'mark': 15, 'absent': false, 'source': 'entered'}, {'paperId': 2, 'mark': 8, 'absent': false, 'source': 'online'}]},
        ],
      };

  Future<void> haut(WidgetTester tester, Widget w) async {
    telephone(tester);
    tester.view.physicalSize = const Size(800, 4000);
    await monter(tester, ecran(w));
    await reseau(tester);
  }

  test('note sur 20 à deux décimales au plus, virgule en français', () {
    expect(contestMark(14.666), '14,67');
    expect(contestMark(14.5), '14,5');
    expect(contestMark(12), '12');
    expect(contestMark(null), '–');
  });

  testWidgets('examens blancs en mode prépa : accès aux concours blancs ; école : non', (tester) async {
    faux.repond('GET', '/institution/mock-exams', {'data': [], 'success': true});
    faux.repond('GET', '/institution/onboarding', {'institution': {'mode': 'prepa'}});
    await monterEcran(tester, const MockExamsScreen());
    expect(find.text(L10n.current.pcTitle), findsOneWidget);
  });

  testWidgets('école : pas d\'accès aux concours blancs', (tester) async {
    faux.repond('GET', '/institution/mock-exams', {'data': [], 'success': true});
    faux.repond('GET', '/institution/onboarding', {'institution': {'mode': 'ecole'}});
    await monterEcran(tester, const MockExamsScreen());
    expect(find.text(L10n.current.pcTitle), findsNothing);
  });

  testWidgets('créer : session, épreuves avec matière et coefficient, épreuve en ligne, places', (tester) async {
    faux.repond('GET', '/institution/groups', [{'id': 7, 'name': 'Prépa ENSP', 'level': 'Terminale', 'memberCount': 2}]);
    faux.repond('GET', '/institution/mock-exams', {'data': [
      {'id': 30, 'title': 'Physique en ligne', 'groups': [], 'expected': 2, 'submitted': 2, 'durationMinutes': 60},
    ], 'success': true});
    faux.repond('POST', '/institution/prepa-contests', {'data': {'id': 9}, 'success': true});
    Object? resultat;
    await haut(tester, lanceur(const PrepaContestFormScreen(), surResultat: (r) => resultat = r));
    await ouvrir(tester);
    final l = L10n.current;
    // Sans titre : refusé avant l'envoi.
    await tester.tap(find.widgetWithText(WinButton, l.pcCreate));
    await pomper(tester);
    expect(find.text(l.pcNeedTitle), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Concours blanc ENSP n°1');
    await tester.tap(find.widgetWithText(WinChip, 'Prépa ENSP'));
    await tester.tap(find.widgetWithText(WinChip, 'Maths').first);
    await tester.tap(find.widgetWithText(WinChip, '4').first);
    await tester.tap(find.widgetWithText(WinButton, l.pcAddPaper));
    await pomper(tester);
    await tester.tap(find.widgetWithText(WinChip, 'Physique').last);
    await tester.tap(find.widgetWithText(WinChip, '2').last);
    await tester.tap(find.widgetWithText(WinChip, l.pcOnline('Physique en ligne')).last);
    await tester.enterText(find.widgetWithText(TextField, l.pcPlacesLabel), '1');
    await pomper(tester);
    await tester.tap(find.widgetWithText(WinButton, l.pcCreate));
    await reseau(tester);
    final corps = faux.recues('POST', '/institution/prepa-contests').single.data as Map;
    expect(corps['title'], 'Concours blanc ENSP n°1');
    expect(corps['groupIds'], [7]);
    expect(corps['papers'], [
      {'subject': 'Mathématiques', 'coefficient': 4.0, 'maxMark': 20.0, 'mockExamId': null},
      {'subject': 'Physique', 'coefficient': 2.0, 'maxMark': null, 'mockExamId': 30},
    ]);
    expect(corps['admitCount'], 1);
    await pomper(tester, const Duration(milliseconds: 400));
    expect(resultat, 9);
  });

  testWidgets('détail : classement et admissibilité, publication après confirmation', (tester) async {
    faux.repond('GET', '/institution/prepa-contests/9', {'data': detail(), 'success': true});
    faux.repond('POST', '/institution/prepa-contests/9/publish', {'success': true});
    await haut(tester, const PrepaContestScreen(contestId: 9));
    final l = L10n.current;
    expect(find.text(l.pcKpiRanked(2, 2)), findsOneWidget);
    expect(find.text(l.pcKpiBar('14,67')), findsOneWidget);
    expect(find.text('14,67/20'), findsOneWidget);
    expect(find.text(l.pcAdmissible), findsOneWidget);
    expect(find.text(l.pcNotAdmissible), findsOneWidget);
    expect(find.text('Mathématiques 14 · Physique 16'), findsOneWidget);

    tester.widget<WinButton>(find.widgetWithText(WinButton, l.pcPublish)).onTap!();
    await pomper(tester, const Duration(milliseconds: 400));
    expect(faux.recues('POST', '/institution/prepa-contests/9/publish'), isEmpty);
    await tester.tap(find.descendant(of: find.byType(AlertDialog), matching: find.widgetWithText(TextButton, l.pcPublish)));
    await reseau(tester);
    expect(faux.recues('POST', '/institution/prepa-contests/9/publish'), hasLength(1));
  });

  testWidgets('saisie des notes d\'une épreuve : note sur le barème, absent', (tester) async {
    faux.repond('PUT', '/institution/prepa-contests/9/papers/1/marks', {'success': true});
    final c = ContestDetail.fromJson(detail());
    await haut(tester, lanceur(PrepaContestMarksScreen(contest: c, paper: c.papers.first)));
    await ouvrir(tester);
    final l = L10n.current;
    expect(find.widgetWithText(TextField, '14'), findsOneWidget);
    await tester.enterText(find.byKey(const ValueKey('note-11')), '15,5');
    await tester.tap(find.widgetWithText(WinChip, l.pcAbsent).last);
    await pomper(tester);
    await tester.tap(find.widgetWithText(WinButton, l.pcSaveMarks));
    await reseau(tester);
    final corps = faux.recues('PUT', '/institution/prepa-contests/9/papers/1/marks').single.data as Map;
    expect(corps['marks'], [
      {'studentId': 11, 'mark': 15.5, 'absent': false},
      {'studentId': 12, 'mark': null, 'absent': true},
    ]);
  });

  testWidgets('candidat : notes, moyenne, rang et admissibilité une fois publiés ; à venir sinon', (tester) async {
    faux.repond('GET', '/institution/prepa-contests/mine', {'data': [
      {'id': 9, 'title': 'Concours blanc ENSP n°1', 'published': true,
       'papers': [{'id': 1, 'subject': 'Mathématiques', 'coefficient': 4, 'online': false}],
       'result': {'average': 14.67, 'rank': 1, 'status': 'ranked', 'admissible': true, 'eliminated': false, 'ranked': 2,
                  'admissibleCount': 1, 'admissionBar': 14.67, 'marks': [{'paperId': 1, 'mark': 14, 'absent': false}]}},
      {'id': 10, 'title': 'Concours blanc ENSP n°2', 'published': false,
       'papers': [{'id': 3, 'subject': 'Physique', 'coefficient': 2, 'online': false}], 'result': null},
    ], 'success': true});
    await monterEcran(tester, const Scaffold(body: MyPrepaContestsCard()));
    final l = L10n.current;
    expect(find.text('${l.pcMyAverage('14,67')} · ${l.pcMyRank(1, 2)} · ${l.pcMyBar('14,67')}'), findsOneWidget);
    expect(find.text('Mathématiques (${l.pcCoef('4')}) 14'), findsOneWidget);
    expect(find.text(l.pcAdmissible), findsOneWidget);
    expect(find.text(l.pcWaiting), findsOneWidget);
    expect(find.text('Physique (${l.pcCoef('2')})'), findsOneWidget);
  });

  testWidgets('aucun concours blanc : rien', (tester) async {
    faux.repond('GET', '/institution/prepa-contests/mine', {'data': [], 'success': true});
    await monterEcran(tester, const Scaffold(body: MyPrepaContestsCard()));
    expect(find.text(L10n.current.pcTitle), findsNothing);
  });
}
