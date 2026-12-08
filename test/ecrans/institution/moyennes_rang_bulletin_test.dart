import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/institution/report_results_screen.dart';
import 'package:winplus/l10n/l10n.dart';
import 'package:winplus/services/institution_service.dart';
import 'package:winplus/shared/notification_targets.dart';
import 'package:winplus/shared/student_grades_screen.dart';
import 'package:winplus/data/models.dart' show WinRole;

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';

/// Mode École, lot 4 étapes 13c/d/e (08/12/2026), comme le site : moyennes,
/// rang et bulletin PDF calculés depuis les notes ; publication par
/// l'établissement ; l'élève et le parent ne voient moyenne, rang et bulletin
/// qu'après publication.
void main() {
  late FauxReseau faux;
  setUpAll(initialiserDates);

  Map<String, dynamic> classe(String? publishedAt, {Map<String, dynamic>? period}) => {
        'groupId': 7, 'groupName': '6e A', 'year': '2026-2027',
        'period': period ?? {'id': 3, 'kind': 'term', 'name': 'Trimestre 1'},
        'columns': ['Séquence 1', 'Séquence 2'], 'publishedAt': publishedAt,
        'stats': {'students': 4, 'ranked': 3, 'classAverage': 12.5, 'highest': 15.25, 'lowest': 9, 'passed': 2, 'passRate': 66.67},
        'subjects': [],
      };

  Map<String, dynamic> eleve(int id, String name, double? avg, int? rank,
          {bool tie = false, String? distinction, String? appreciation = 'fair'}) =>
      {
        'studentId': id, 'name': name, 'average': avg, 'rank': rank, 'exAequo': tie,
        'appreciation': appreciation, 'distinction': distinction,
        'absences': {'total': 3, 'justified': 1, 'unjustified': 2},
        'subjects': [
          {'subject': 'Mathématiques', 'coefficient': 4, 'average': avg, 'rank': 1, 'exAequo': false, 'appreciation': appreciation},
        ],
      };

  Map<String, dynamic> resultats(String? publishedAt) => {
        'data': {
          'class': classe(publishedAt),
          'students': [
            eleve(1, 'Awa Ngono', 15.25, 1, tie: true, distinction: 'encouragements', appreciation: 'good'),
            eleve(2, 'Lina Bika', 15.25, 1, tie: true, distinction: 'encouragements', appreciation: 'good'),
            eleve(3, 'Paul Eto', 7.5, 3, distinction: 'warning', appreciation: 'weak'),
            eleve(4, 'Jean Mba', null, null, appreciation: null),
          ],
        },
        'success': true,
      };

  const groupe = ApiGroup(id: 7, name: '6e A', level: '6e');

  Future<void> haut(WidgetTester tester, Widget w) async {
    telephone(tester);
    tester.view.physicalSize = const Size(800, 4000);
    await monter(tester, ecran(w));
    await reseau(tester);
  }

  group('établissement', () {
    setUp(() => faux = preparerEnvironnement(prefs: {'user_role': 'institution'}));

    testWidgets('statistiques, classement avec ex aequo, non classé, distinction et absences', (tester) async {
      faux.repond('GET', '/institution/report-cards/results', resultats(null));
      await haut(tester, const ReportResultsScreen(group: groupe, periodId: 3, title: 'Trimestre 1'));
      final l = L10n.current;
      expect(find.text(l.rcNotPublished), findsOneWidget);
      expect(find.text(l.rcClassAverage('12.50')), findsOneWidget);
      expect(find.text(l.rcHighLow('15.25', '9.00')), findsOneWidget);
      expect(find.text(l.rcPassRate('66.67')), findsOneWidget);
      expect(find.text(l.rcRanked('3', '4')), findsOneWidget);
      expect(find.text('${l.rcRankTieOf('1', '3')} · ${l.rcAverage('15.25')} · ${l.rcApprGood}'), findsNWidgets(2));
      expect(find.text('${l.rcRankOf('3', '3')} · ${l.rcAverage('7.50')} · ${l.rcApprWeak}'), findsOneWidget);
      expect(find.text(l.rcUnranked), findsOneWidget);
      expect(find.text(l.rcDistEncouragements), findsNWidgets(2));
      expect(find.text(l.rcDistWarning), findsOneWidget);
      expect(find.text(l.rcAbsences('3', '2')), findsNWidgets(4));
      final q = faux.recues('GET', '/institution/report-cards/results').single.queryParameters;
      expect(q['groupId'], 7);
      expect(q['periodId'], 3);
    });

    testWidgets('publier après confirmation', (tester) async {
      faux.repond('GET', '/institution/report-cards/results', resultats(null));
      faux.repond('POST', '/institution/report-cards/publish', {'data': {'published': true, 'students': 4}, 'success': true});
      await haut(tester, const ReportResultsScreen(group: groupe, periodId: 3, title: 'Trimestre 1'));
      final l = L10n.current;
      await tester.tap(find.text(l.rcPublish));
      await reseau(tester);
      expect(find.text(l.rcPublishText('4')), findsOneWidget);
      await tester.tap(find.widgetWithText(TextButton, l.commonConfirm));
      await reseau(tester);
      expect(faux.recues('POST', '/institution/report-cards/publish').single.data, {'groupId': 7, 'periodId': 3});
    });

    testWidgets('bilan annuel publié : retrait de la publication sans periodId', (tester) async {
      faux.repond('GET', '/institution/report-cards/results', resultats('2026-12-08T08:00:00Z'));
      faux.repond('DELETE', '/institution/report-cards/publish', {'data': {'published': false}, 'success': true});
      await haut(tester, const ReportResultsScreen(group: groupe, periodId: null, title: 'Bilan annuel'));
      final l = L10n.current;
      expect(find.text(l.rcNotPublished), findsNothing);
      await tester.tap(find.text(l.rcUnpublish));
      await reseau(tester);
      await tester.tap(find.widgetWithText(TextButton, l.commonConfirm));
      await reseau(tester);
      final q = faux.recues('DELETE', '/institution/report-cards/publish').single.queryParameters;
      expect(q['groupId'], 7);
      expect(q.containsKey('periodId'), isFalse);
      expect(faux.recues('GET', '/institution/report-cards/results').first.queryParameters.containsKey('periodId'), isFalse);
    });
  });

  group('élève et parent', () {
    Map<String, dynamic> notes() => {'data': {'year': '2026-2027', 'classes': [
          {'groupId': 7, 'groupName': '6e A', 'periods': [
            {'id': 1, 'name': 'Séquence 1', 'ordinal': 1, 'parentPeriodId': 3, 'grades': [{'subject': 'Mathématiques', 'score': 15}]},
          ]},
        ]}, 'success': true};

    Map<String, dynamic> mes({bool vide = false}) => {
          'data': {'year': '2026-2027', 'reports': vide ? [] : [
            {'class': classe('2026-12-08T08:00:00Z'), 'student': eleve(1, 'Awa Ngono', 15.25, 1, tie: true, distinction: 'encouragements', appreciation: 'good')},
          ]},
          'success': true,
        };

    testWidgets('élève : bulletin publié avec moyenne, rang ex aequo, appréciation et distinction', (tester) async {
      faux = preparerEnvironnement(prefs: {'user_role': 'student'});
      faux.repond('GET', '/institution/grades/mine', notes());
      faux.repond('GET', '/institution/report-cards/mine', mes());
      await haut(tester, const StudentGradesScreen());
      final l = L10n.current;
      expect(find.text(l.rcMyTitle), findsOneWidget);
      expect(find.text('Trimestre 1 · 6e A'), findsOneWidget);
      expect(find.text('${l.rcAverage('15.25')} · ${l.rcRankTieOf('1', '3')} · ${l.rcApprGood}'), findsOneWidget);
      expect(find.text(l.rcClassAverage('12.50')), findsOneWidget);
      expect(find.text(l.rcDistEncouragements), findsOneWidget);
      expect(find.text(l.rcPdfStudent), findsOneWidget);
      expect(find.text('Séquence 1'), findsOneWidget);
    });

    testWidgets('parent : bulletins de l\'enfant avec childId ; rien sans bulletin publié', (tester) async {
      faux = preparerEnvironnement(prefs: {'user_role': 'parent'});
      faux.repond('GET', '/institution/grades/mine', notes());
      faux.repond('GET', '/institution/report-cards/mine', mes(vide: true));
      await haut(tester, const StudentGradesScreen(childId: 'enfant-1'));
      final l = L10n.current;
      expect(faux.recues('GET', '/institution/report-cards/mine').single.queryParameters['childId'], 'enfant-1');
      expect(find.text(l.rcMyTitle), findsNothing);
      expect(find.text('Séquence 1'), findsOneWidget);
    });

    testWidgets('bulletins indisponibles : les notes restent affichées', (tester) async {
      faux = preparerEnvironnement(prefs: {'user_role': 'student'});
      faux.repond('GET', '/institution/grades/mine', notes());
      faux.repond('GET', '/institution/report-cards/mine', {'error': 'panne'}, statut: 500);
      await haut(tester, const StudentGradesScreen());
      expect(find.text('Séquence 1'), findsOneWidget);
      expect(find.text(L10n.current.rcMyTitle), findsNothing);
    });

    test('notification de bulletin : Mes notes pour l\'élève, rien pour un autre rôle', () {
      final l = L10n.current;
      expect(institutionNotificationTarget('SchoolReport', WinRole.student, l), isA<StudentGradesScreen>());
      expect(institutionNotificationTarget('SchoolReport', WinRole.teacher, l), isNull);
    });
  });
}
