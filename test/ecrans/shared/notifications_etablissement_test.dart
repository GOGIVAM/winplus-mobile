import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/app_state.dart';
import 'package:winplus/data/models.dart' show WinRole;
import 'package:winplus/l10n/l10n.dart';
import 'package:winplus/services/user_service.dart';
import 'package:winplus/shared/announcements_feed.dart';
import 'package:winplus/shared/bulletin_view.dart';
import 'package:winplus/shared/logbook_screens.dart';
import 'package:winplus/shared/my_timetable_screen.dart';
import 'package:winplus/shared/notification_targets.dart';
import 'package:winplus/student/my_homework_screen.dart';
import 'package:winplus/student/notifications_screen.dart';

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';

/// Lot 5 (étape 16f) : une notification de l'établissement ouvre le bon écran.
void main() {
  late FauxReseau faux;
  setUpAll(initialiserDates);
  setUp(() {
    faux = preparerEnvironnement();
    UserService.instance.resetNotifications();
  });

  test('table des destinations selon le type et le rôle', () {
    final l = lookupAppLocalizations(const Locale('fr'));
    Type? cible(String? type, WinRole role) => institutionNotificationTarget(type, role, l)?.runtimeType;
    expect(cible('InstitutionAnnouncement', WinRole.student), AnnouncementsFeedScreen);
    expect(cible('InstitutionAnnouncement', WinRole.parent), AnnouncementsFeedScreen);
    expect(cible('InstitutionHomework', WinRole.student), MyHomeworkScreen);
    expect(cible('InstitutionMockExam', WinRole.student), MyHomeworkScreen);
    expect(cible('PrepaMockContest', WinRole.student), MyHomeworkScreen);
    expect(cible('InstitutionHomework', WinRole.parent), isNull);
    expect(cible('InstitutionBulletin', WinRole.parent), MyBulletinsScreen);
    expect(cible('ClassLogbookEntry', WinRole.student), MyLogbookScreen);
    expect(cible('ClassTimetableSlot', WinRole.parent), MyTimetableScreen);
    expect(cible('ClassTimetableSlot', WinRole.teacher), MyTimetableScreen);
    expect(cible('InstitutionAnnouncement', WinRole.teacher), isNull);
    expect(cible('Inconnu', WinRole.student), isNull);
    expect(cible(null, WinRole.student), isNull);
  });

  testWidgets('élève : la notification d\'un cahier de textes ouvre son fil', (tester) async {
    faux.repond('GET', '/notifications', {
      'data': [
        {'id': 9, 'title': 'Cahier de textes : Maths', 'type': 'ClassLogbook', 'isRead': false,
         'createdAt': DateTime.now().toUtc().toIso8601String(), 'relatedEntityType': 'ClassLogbookEntry', 'relatedEntityId': 4},
      ],
      'unread': 1,
    });
    faux.repond('PUT', '/notifications/9/read', {'success': true});
    faux.repond('POST', '/notifications/9/read', {'success': true});
    faux.repond('GET', '/logbook/mine', {'data': [], 'success': true});
    await monterEcran(tester, const NotificationsScreen(), etat: WinAppState()..setRole(WinRole.student));
    await tester.tap(find.text('Cahier de textes : Maths'));
    await pomper(tester);
    await pomper(tester, const Duration(milliseconds: 500));
    await reseau(tester);
    expect(find.byType(MyLogbookScreen), findsOneWidget);
  });
}
