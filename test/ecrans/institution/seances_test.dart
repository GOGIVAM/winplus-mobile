import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/institution/sessions_screen.dart';
import 'package:winplus/l10n/l10n.dart';
import 'package:winplus/widgets/win_widgets.dart';

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';

/// Séances, appel et compte rendu (03/12/2026, lot 2 du chantier des trois modes).
void main() {
  late FauxReseau faux;
  setUpAll(initialiserDates);
  setUp(() => faux = preparerEnvironnement());

  final demain = DateTime.now().add(const Duration(days: 1)).toUtc().toIso8601String();
  final avant = DateTime.now().subtract(const Duration(days: 7)).toUtc().toIso8601String();

  testWidgets('liste : séances à venir et passées, appel et compte rendu', (tester) async {
    faux.repond('GET', '/institution/sessions', {'data': [
      {'id': 2, 'studyGroupId': 7, 'groupName': 'Groupe Maths', 'startsAt': demain, 'durationMinutes': 90, 'topic': 'Limites', 'taken': false},
      {'id': 1, 'studyGroupId': 7, 'groupName': 'Groupe Maths', 'startsAt': avant, 'durationMinutes': 60, 'topic': 'Suites',
       'taken': true, 'present': 5, 'absent': 1, 'reportSentAt': avant},
    ], 'success': true});
    await monterEcran(tester, const InstitutionSessionsScreen());
    final l = L10n.current;
    expect(find.text(l.clsUpcoming), findsOneWidget);
    expect(find.text(l.clsPast), findsOneWidget);
    expect(find.text('Limites · ${l.clsMinutes(90)} · ${l.clsNotTaken}'), findsOneWidget);
    expect(find.text('Suites · ${l.clsMinutes(60)} · ${l.clsCounts(5, 1)} · ${l.clsReportSent}'), findsOneWidget);
  });

  testWidgets('planifier : groupe et date obligatoires ; série de 4 semaines', (tester) async {
    faux.repond('GET', '/institution/groups', [{'id': 7, 'name': 'Groupe Maths', 'level': 'Tle'}]);
    faux.repond('POST', '/institution/sessions', {'data': {'created': 4}, 'success': true});
    tester.view.physicalSize = const Size(800, 3000);
    await monterEcran(tester, const SessionFormScreen());
    tester.view.physicalSize = const Size(800, 3000);
    await pomper(tester);
    final l = L10n.current;
    await tester.tap(find.widgetWithText(WinButton, l.clsSchedule));
    await pomper(tester);
    expect(find.text(l.clsNeedGroup), findsOneWidget);
    await tester.tap(find.widgetWithText(WinChip, 'Groupe Maths'));
    await tester.tap(find.widgetWithText(WinButton, l.clsSchedule));
    await pomper(tester);
    expect(find.text(l.clsNeedDate), findsOneWidget);

    // Date et heure : sélecteurs standards de Flutter (OK, OK).
    await tester.tap(find.text(l.clsChooseDate));
    await pomper(tester, const Duration(milliseconds: 400));
    await tester.tap(find.text('OK'));
    await pomper(tester, const Duration(milliseconds: 400));
    await tester.tap(find.text('OK'));
    await pomper(tester, const Duration(milliseconds: 400));
    await tester.tap(find.widgetWithText(WinChip, l.clsWeeks(4)));
    await tester.enterText(find.byType(TextField), 'Suites');
    await tester.tap(find.widgetWithText(WinButton, l.clsSchedule));
    await reseau(tester);
    final corps = faux.recues('POST', '/institution/sessions').single.data as Map;
    expect(corps['studyGroupId'], 7);
    expect(corps['durationMinutes'], 90);
    expect(corps['repeatWeeks'], 3);
    expect(corps['topic'], 'Suites');
    final debut = DateTime.parse(corps['startsAt'] as String).toLocal();
    expect([debut.hour, debut.minute], [16, 0]);
  });

  testWidgets('feuille : appel avec observation, compte rendu envoyé après confirmation', (tester) async {
    faux.repond('GET', '/institution/sessions/5', {'data': {
      'id': 5, 'groupName': 'Groupe Maths', 'startsAt': demain, 'durationMinutes': 90, 'topic': 'Suites',
      'students': [
        {'studentId': 11, 'name': 'Awa Ndi', 'status': null, 'note': null},
        {'studentId': 12, 'name': 'Paul Eto', 'status': null, 'note': null},
      ],
    }, 'success': true});
    faux.repond('PUT', '/institution/sessions/5/attendance', {'data': {'parentsNotified': 1}, 'success': true});
    faux.repond('PUT', '/institution/sessions/5/report', {'success': true});
    tester.view.physicalSize = const Size(800, 4000);
    await monterEcran(tester, const SessionSheetScreen(sessionId: 5));
    tester.view.physicalSize = const Size(800, 4000);
    await pomper(tester);
    final l = L10n.current;

    // Paul : absent, avec une observation.
    await tester.tap(find.widgetWithText(WinChip, l.clsAbsent).last);
    await tester.enterText(find.byKey(const ValueKey('note-12')), 'Malade');
    await tester.tap(find.widgetWithText(WinButton, l.clsSaveAttendance));
    await reseau(tester);
    expect(faux.recues('PUT', '/institution/sessions/5/attendance').single.data, {
      'items': [
        {'studentId': 11, 'status': 'present', 'note': null},
        {'studentId': 12, 'status': 'absent', 'note': 'Malade'},
      ],
    });
    expect(find.text(l.clsAttendanceSavedNotified(1)), findsOneWidget);

    // Compte rendu : envoi impossible tant qu'il est vide ; Annuler n'envoie rien.
    await pomper(tester, const Duration(seconds: 5));
    expect(tester.widget<WinButton>(find.widgetWithText(WinButton, l.clsSend)).onTap, isNull);
    await tester.enterText(find.byKey(const ValueKey('report')), 'Suites arithmétiques');
    await tester.enterText(find.byKey(const ValueKey('homework')), 'Exercices 1 à 4');
    await pomper(tester);
    await tester.tap(find.widgetWithText(WinButton, l.clsSend));
    await pomper(tester, const Duration(milliseconds: 400));
    expect(find.text(l.clsSendTitle), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, l.commonCancel));
    await pomper(tester, const Duration(milliseconds: 400));
    expect(faux.recues('PUT', '/institution/sessions/5/report'), isEmpty);

    await tester.tap(find.widgetWithText(WinButton, l.clsSend));
    await pomper(tester, const Duration(milliseconds: 400));
    await tester.tap(find.widgetWithText(TextButton, l.clsSend));
    await reseau(tester);
    expect(faux.recues('PUT', '/institution/sessions/5/report').single.data,
        {'report': 'Suites arithmétiques', 'homeworkText': 'Exercices 1 à 4', 'send': true});
  });
}
