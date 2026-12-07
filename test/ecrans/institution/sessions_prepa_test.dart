import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/institution/institution_tabs.dart';
import 'package:winplus/institution/session_exam_screen.dart';
import 'package:winplus/l10n/l10n.dart';
import 'package:winplus/services/institution_service.dart';
import 'package:winplus/services/session_exam.dart';
import 'package:winplus/student/exam_coach_screen.dart';
import 'package:winplus/student/study_groups_screen.dart';
import 'package:winplus/widgets/win_widgets.dart';

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';

/// Mode prépa, lot 3 étape 9 (07/12/2026), comme le site : une session vise un
/// examen à une date (compte à rebours) ; l'établissement le choisit (concours
/// du calendrier possible), le candidat le voit dans ses groupes et ouvre le
/// Coach d'examen réglé sur cet examen.
void main() {
  late FauxReseau faux;
  setUpAll(initialiserDates);
  setUp(() => faux = preparerEnvironnement(prefs: {'user_role': 'institution'}));

  DateTime jour(int n) {
    final d = DateTime.now().add(Duration(days: n));
    return DateTime(d.year, d.month, d.day);
  }

  String iso(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Map<String, dynamic> examen(String type, int dans) =>
      {'type': type, 'label': type, 'date': '${iso(jour(dans))}T00:00:00Z', 'daysLeft': dans};

  Map<String, dynamic> session({Map<String, dynamic>? exam}) =>
      {'id': 7, 'name': 'Prépa BAC C 2027', 'memberCount': 12, 'level': 'Terminale', 'exam': exam};

  Future<void> monterOnglet(WidgetTester tester) async {
    telephone(tester);
    tester.view.physicalSize = const Size(800, 3000);
    await monter(tester, ecran(const Scaffold(body: InstitutionGroupsTab())));
    await reseau(tester);
  }

  test('compte à rebours au calendrier : J-n, jour même, passé', () {
    final l = L10n.current;
    final e = SessionExam.fromJson(examen('BAC_C', 185))!;
    expect(e.daysLeft(), 185);
    expect(sessionExamCountdown(l, e), l.prepDaysLeft(185));
    expect(sessionExamCountdown(l, SessionExam.fromJson(examen('BEPC', 0))!), l.prepExamToday);
    expect(sessionExamCountdown(l, SessionExam.fromJson(examen('BEPC', -2))!), l.prepExamPast);
    expect(SessionExam.fromJson(null), isNull);
    expect(SessionExam.fromJson({'type': null, 'date': null}), isNull);
  });

  testWidgets('prépa : examen visé et compte à rebours, candidats, bouton Examen visé', (tester) async {
    faux.repond('GET', '/institution/onboarding', {'institution': {'mode': 'prepa', 'verified': true}});
    faux.repond('GET', '/institution/groups', [session(exam: examen('BAC_C', 185))]);
    await monterOnglet(tester);
    final l = L10n.current;
    final e = SessionExam.fromJson(examen('BAC_C', 185));
    expect(find.text(sessionExamLine(l, e)), findsOneWidget);
    expect(find.textContaining(l.prepDaysLeft(185)), findsOneWidget);
    expect(find.text(l.prepCandidates(12)), findsOneWidget);
    expect(find.widgetWithText(WinButton, l.prepExamTarget), findsOneWidget);
  });

  testWidgets('école : ni examen ni bouton, vocabulaire des élèves', (tester) async {
    faux.repond('GET', '/institution/onboarding', {'institution': {'mode': 'ecole', 'verified': true}});
    faux.repond('GET', '/institution/groups', [session()]);
    await monterOnglet(tester);
    final l = L10n.current;
    expect(find.text(l.prepNoExam), findsNothing);
    expect(find.widgetWithText(WinButton, l.prepExamTarget), findsNothing);
    expect(find.text(l.instDashStudentsCount(12)), findsOneWidget);
  });

  testWidgets('modifier : concours du calendrier, sa date remplit le champ, enregistrement', (tester) async {
    final date = jour(60);
    faux.repond('GET', '/concours-events', [
      {'id': 40, 'slug': 'ensp', 'name': 'Concours ENSP', 'year': date.year, 'examDate': '${iso(date)}T00:00:00Z'},
    ]);
    faux.repond('PUT', '/institution/groups/7/exam', {'success': true, 'exam': examen('CONCOURS', 60)});
    Object? resultat;
    telephone(tester);
    tester.view.physicalSize = const Size(800, 3000);
    await monter(tester, ecran(lanceur(SessionExamScreen(group: ApiGroup.fromJson(session())), surResultat: (r) => resultat = r)));
    await ouvrir(tester);
    final l = L10n.current;
    // Sans date, un examen est refusé avant l'envoi.
    await tester.tap(find.widgetWithText(WinChip, 'BEPC'));
    await pomper(tester);
    await tester.tap(find.widgetWithText(WinButton, l.prepSave));
    await pomper(tester);
    expect(find.text(l.prepNeedDate), findsOneWidget);
    expect(faux.recues('PUT', '/institution/groups/7/exam'), isEmpty);

    await tester.tap(find.widgetWithText(WinChip, 'Concours'));
    await pomper(tester);
    await tester.tap(find.widgetWithText(WinChip, 'Concours ENSP ${date.year}'));
    await pomper(tester);
    expect(find.text(WinFormat.date(date)), findsOneWidget);
    await tester.tap(find.widgetWithText(WinButton, l.prepSave));
    await reseau(tester);
    final corps = faux.recues('PUT', '/institution/groups/7/exam').single.data as Map;
    expect(corps, {'examType': 'CONCOURS', 'examDate': iso(date), 'concoursEventId': 40});
    await pomper(tester, const Duration(milliseconds: 400));
    expect(resultat, true);
  });

  testWidgets('« Aucun examen » retire l\'examen (tout à null)', (tester) async {
    faux.repond('PUT', '/institution/groups/7/exam', {'success': true, 'exam': null});
    telephone(tester);
    tester.view.physicalSize = const Size(800, 3000);
    await monter(tester, ecran(lanceur(SessionExamScreen(group: ApiGroup.fromJson(session(exam: examen('BEPC', 30)))))));
    await ouvrir(tester);
    final l = L10n.current;
    await tester.tap(find.widgetWithText(WinChip, l.prepExamNone));
    await pomper(tester);
    await tester.tap(find.widgetWithText(WinButton, l.prepSave));
    await reseau(tester);
    final corps = faux.recues('PUT', '/institution/groups/7/exam').single.data as Map;
    expect(corps, {'examType': null, 'examDate': null, 'concoursEventId': null});
  });

  testWidgets('candidat : examen, compte à rebours et Coach réglé sur l\'examen et la date', (tester) async {
    faux.repond('GET', '/study-groups/me', {'data': [
      {'id': 7, 'name': 'Prépa BAC C 2027', 'joinCode': 'ABCD1234', 'isOwner': false, 'memberCount': 12, 'exam': examen('BAC_C', 185)},
    ]});
    await monterEcran(tester, const StudyGroupsScreen());
    final l = L10n.current;
    expect(find.text('Bac C'), findsOneWidget);
    expect(find.text(l.prepDaysLeft(185)), findsOneWidget);
    tester.widget<WinButton>(find.widgetWithText(WinButton, l.prepCoach)).onTap!();
    await pomper(tester);
    await pomper(tester, const Duration(milliseconds: 400));
    final coach = tester.widget<ExamCoachScreen>(find.byType(ExamCoachScreen));
    expect(coach.initialExamType, 'BAC_C');
    expect(coach.initialExamDate, jour(185));
  });
}
