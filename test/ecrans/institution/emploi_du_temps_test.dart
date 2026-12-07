import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/institution/timetable_screen.dart';
import 'package:winplus/l10n/l10n.dart';
import 'package:winplus/services/institution_service.dart';
import 'package:winplus/services/timetable_service.dart';
import 'package:winplus/shared/my_timetable_screen.dart';
import 'package:winplus/widgets/win_widgets.dart';

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';

/// Lot 5 (étape 16, parité mobile) : emploi du temps des classes.
void main() {
  late FauxReseau faux;
  setUpAll(initialiserDates);
  setUp(() => faux = preparerEnvironnement());

  const tleC = {
    'id': 1,
    'name': 'Tle C',
    'level': 'Tle',
    'teachers': [
      {'id': 50, 'firstName': 'Paul', 'lastName': 'Mbarga'}
    ],
  };

  testWidgets('établissement : cours de la classe jour par jour, enseignant et salle', (tester) async {
    faux.repond('GET', '/institution/groups', [tleC]);
    faux.repond('GET', '/timetable/classes/1', [
      {'id': 7, 'studyGroupId': 1, 'dayOfWeek': 2, 'startTime': '10:00', 'endTime': '12:00', 'subject': 'Physique', 'teacher': 'Paul Mbarga', 'room': 'B2'},
      {'id': 6, 'studyGroupId': 1, 'dayOfWeek': 1, 'startTime': '07:30', 'endTime': '09:30', 'subject': 'Mathématiques'},
      {'id': 9, 'studyGroupId': 1, 'dayOfWeek': 0, 'startTime': '', 'endTime': '', 'subject': 'incomplet'},
    ]);
    await monterEcran(tester, const InstitutionTimetableScreen());
    final l = L10n.current;
    expect(find.widgetWithText(WinChip, 'Tle C'), findsOneWidget);
    expect(find.text('07:30 – 09:30 · ${timetableSubjectLabel('Mathématiques')}'), findsOneWidget);
    expect(find.text('Paul Mbarga · ${l.ttbRoomOf('B2')}'), findsOneWidget);
    expect(find.textContaining('incomplet'), findsNothing);
  });

  testWidgets('aucune classe : invitation à en créer une', (tester) async {
    faux.repond('GET', '/institution/groups', []);
    await monterEcran(tester, const InstitutionTimetableScreen());
    expect(find.text(L10n.current.ttbNoClassTitle), findsOneWidget);
  });

  testWidgets('ajouter un cours : matière obligatoire, puis corps envoyé', (tester) async {
    faux.repond('POST', '/timetable/classes/1/slots', {'success': true});
    tester.view.physicalSize = const Size(800, 3000);
    await monterEcran(tester, SlotFormScreen(group: ApiGroup.fromJson(tleC)));
    tester.view.physicalSize = const Size(800, 3000);
    await pomper(tester);
    final l = L10n.current;
    await tester.tap(find.widgetWithText(WinButton, l.commonSave));
    await pomper(tester);
    expect(find.text(l.ttbNeedSubject), findsOneWidget);
    await tester.tap(find.widgetWithText(WinChip, 'Maths'));
    await tester.tap(find.widgetWithText(WinChip, 'Paul Mbarga'));
    await tester.enterText(find.byType(TextField), 'B2');
    await pomper(tester);
    await tester.tap(find.widgetWithText(WinButton, l.commonSave));
    await reseau(tester);
    expect(faux.recues('POST', '/timetable/classes/1/slots').single.data, {
      'dayOfWeek': 1,
      'startTime': '07:30',
      'endTime': '09:30',
      'subject': 'Mathématiques',
      'teacherUserId': 50,
      'room': 'B2',
    });
  });

  testWidgets('modifier un cours : PUT /timetable/slots/{id}', (tester) async {
    faux.repond('PUT', '/timetable/slots/6', {'success': true});
    tester.view.physicalSize = const Size(800, 3000);
    await monterEcran(
        tester,
        SlotFormScreen(
          group: ApiGroup.fromJson(tleC),
          slot: const TimetableSlot(
              id: 6, studyGroupId: 1, dayOfWeek: 3, startTime: '08:00', endTime: '10:00', subject: 'Physique', teacherUserId: 50),
        ));
    tester.view.physicalSize = const Size(800, 3000);
    await pomper(tester);
    final l = L10n.current;
    expect(find.text(l.ttbEditTitle), findsOneWidget);
    await tester.tap(find.widgetWithText(WinChip, 'Chimie'));
    await pomper(tester);
    await tester.tap(find.widgetWithText(WinButton, l.commonSave));
    await reseau(tester);
    final body = faux.recues('PUT', '/timetable/slots/6').single.data as Map;
    expect(body['dayOfWeek'], 3);
    expect(body['subject'], 'Chimie');
    expect(body['teacherUserId'], 50);
    expect(body['room'], null);
  });

  testWidgets('élève : semaine à partir d\'aujourd\'hui, cours en train de se dérouler signalé', (tester) async {
    // Mercredi 3 décembre 2025, 10:30.
    final now = DateTime(2025, 12, 3, 10, 30);
    faux.repond('GET', '/timetable/mine', [
      {'id': 1, 'studyGroupId': 1, 'dayOfWeek': 1, 'startTime': '07:30', 'endTime': '09:30', 'subject': 'Chimie', 'groupName': 'Tle C'},
      {'id': 2, 'studyGroupId': 1, 'dayOfWeek': 3, 'startTime': '10:00', 'endTime': '12:00', 'subject': 'Physique', 'groupName': 'Tle C'},
    ]);
    await monterEcran(tester, MyTimetableScreen(now: now));
    final l = L10n.current;
    expect(find.text(l.ttbToday), findsOneWidget);
    expect(find.widgetWithText(WinBadge, l.ttbLive), findsOneWidget);
    // Mercredi d'abord, lundi ensuite.
    final today = tester.getTopLeft(find.text(l.ttbToday)).dy;
    final monday = tester.getTopLeft(find.text(WinFormat.weekdayCap(1))).dy;
    expect(today, lessThan(monday));
  });

  testWidgets('élève sans emploi du temps : message clair', (tester) async {
    faux.repond('GET', '/timetable/mine', []);
    await monterEcran(tester, const MyTimetableScreen());
    expect(find.text(L10n.current.ttbMineEmptyTitle), findsOneWidget);
  });
}
