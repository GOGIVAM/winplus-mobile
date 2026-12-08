import 'package:flutter/widgets.dart';

import '../data/models.dart' show WinRole;
import '../l10n/l10n.dart';
import '../student/my_homework_screen.dart';
import 'announcements_feed.dart';
import 'bulletin_view.dart';
import 'logbook_screens.dart';
import 'my_timetable_screen.dart';
import 'student_grades_screen.dart';

/// Écran ouvert par une notification de l'établissement (lot 5, étape 16f),
/// d'après le type d'objet que le serveur lui attache (relatedEntityType) et
/// le rôle du compte. Null : pas d'écran connu, la notification est
/// seulement marquée comme lue.
///
/// Types posés par le serveur : InstitutionAnnouncement, InstitutionHomework,
/// InstitutionMockExam, PrepaMockContest, InstitutionBulletin,
/// ClassLogbookEntry, ClassTimetableSlot, SchoolReport (bulletin publié : Mes
/// notes de l'élève ; le parent le retrouve dans le suivi de l'enfant).
Widget? institutionNotificationTarget(String? relatedType, WinRole role, AppLocalizations l) {
  final student = role == WinRole.student;
  final parent = role == WinRole.parent;
  return switch (relatedType?.toLowerCase()) {
    'institutionannouncement' when student || parent => const AnnouncementsFeedScreen(),
    // Devoirs, examens blancs et concours blancs se retrouvent dans « Mes
    // devoirs » de l'élève ; le parent les suit dans l'onglet de l'enfant.
    'institutionhomework' || 'institutionmockexam' || 'prepamockcontest' when student =>
      const MyHomeworkScreen(),
    'institutionbulletin' when student || parent => const MyBulletinsScreen(),
    'schoolreport' when student => const StudentGradesScreen(),
    'classlogbookentry' when student || parent => const MyLogbookScreen(),
    'classtimetableslot' when student || parent => const MyTimetableScreen(),
    'classtimetableslot' when role == WinRole.teacher => MyTimetableScreen(title: l.ttbTeacherTitle),
    _ => null,
  };
}
