import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/l10n/l10n.dart';
import 'package:winplus/shared/meetings_screen.dart';
import 'package:winplus/widgets/win_widgets.dart';

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';

// Rendez-vous parent-professeur sur le mobile (01/12/2026), comme la page du
// site : le parent réserve un créneau d'un enseignant de ses enfants,
// l'enseignant publie ses créneaux ; un rendez-vous en visio se rejoint dans
// la visio WinPlus.
void main() {
  late FauxReseau faux;

  setUpAll(initialiserDates);
  setUp(() => faux = preparerEnvironnement());

  Map<String, dynamic> rdv(int id, String mode, {bool asTeacher = false}) => {
        'id': id,
        'startsAt': '2026-12-02T15:00:00Z',
        'durationMinutes': 15,
        'mode': mode,
        'location': mode == 'presentiel' ? 'Salle 3' : null,
        'topic': 'Bulletin',
        'teacher': 'Prof IT',
        'parent': 'Papa IT',
        'child': 'Lina IT',
        'asTeacher': asTeacher,
        'visioPath': mode == 'visio' ? '/visio/rdv/$id' : null,
      };

  Future<void> tapVisible(WidgetTester tester, Finder f) async {
    await tester.ensureVisible(f);
    await pomper(tester);
    await tester.tap(f);
    await reseau(tester);
  }

  group('parent', () {
    setUp(() {
      faux.repond('GET', '/meetings/mine', {'data': [rdv(5, 'visio'), rdv(6, 'presentiel')]});
      faux.repond('GET', '/meetings/teachers', {
        'data': [
          {
            'id': 86,
            'name': 'Prof IT',
            'children': [
              {'id': 78, 'first': 'Lina', 'className': '3e A'}
            ],
            'freeSlots': 1,
            'nextSlot': '2026-12-03T09:00:00Z',
          }
        ]
      });
    });

    testWidgets('rendez-vous à venir : « Rejoindre la visio » pour celui en visio seulement', (tester) async {
      await monterEcran(tester, const MeetingsScreen(teacher: false));
      final l = L10n.current;
      expect(find.text(l.meetingsJoin), findsOneWidget);
      expect(find.text(l.meetingsCancel), findsNWidgets(2));
      // Liste paresseuse : la carte de l'enseignant est sous les rendez-vous.
      await tester.scrollUntilVisible(find.text('Prof IT'), 200, scrollable: find.byType(Scrollable).first);
      expect(find.text('Prof IT'), findsOneWidget);
      expect(find.textContaining(l.meetingsFreeSlots(1)), findsOneWidget);
    });

    testWidgets('choisir un créneau libre et réserver pour l\'enfant', (tester) async {
      faux.repond('GET', '/meetings/teachers/86/slots', {
        'data': [
          {'id': 9, 'startsAt': '2026-12-03T09:00:00Z', 'durationMinutes': 15, 'mode': 'visio', 'location': null}
        ]
      });
      faux.repond('POST', '/meetings/book', {'data': {'id': 12}, 'success': true});
      await monterEcran(tester, const MeetingsScreen(teacher: false));
      await tapVisible(tester, find.text('Prof IT'));
      await pomper(tester, const Duration(milliseconds: 400));
      await reseau(tester);
      final l = L10n.current;
      expect(find.text(l.meetingsWith('Prof IT')), findsOneWidget);
      await tester.tap(find.byType(WinChip).first);
      await pomper(tester);
      expect(find.text(l.meetingsJoinHint), findsOneWidget);
      await tapVisible(tester, find.text(l.meetingsBook));
      final envoi = faux.recues('POST', '/meetings/book').single.data;
      expect(envoi, {'slotId': 9, 'childId': 78, 'topic': ''});
      // Retour à la liste, rechargée.
      await pomper(tester, const Duration(milliseconds: 400));
      await reseau(tester);
      expect(faux.recues('GET', '/meetings/mine'), hasLength(2));
    });

    testWidgets('annuler un rendez-vous après confirmation', (tester) async {
      faux.repond('POST', '/meetings/5/cancel', {'success': true});
      await monterEcran(tester, const MeetingsScreen(teacher: false));
      final l = L10n.current;
      await tapVisible(tester, find.text(l.meetingsCancel).first);
      await tester.tap(find.descendant(of: find.byType(AlertDialog), matching: find.text(l.meetingsCancel)));
      await reseau(tester);
      expect(faux.recues('POST', '/meetings/5/cancel'), hasLength(1));
    });
  });

  group('enseignant', () {
    setUp(() {
      faux.repond('GET', '/meetings/mine', {'data': [rdv(5, 'visio', asTeacher: true)]});
      faux.repond('GET', '/meetings/slots/mine', {
        'data': [
          {'id': 1, 'startsAt': '2026-12-02T15:00:00Z', 'durationMinutes': 15, 'mode': 'visio', 'location': null,
            'meeting': {'id': 5, 'parent': 'Papa IT', 'child': 'Lina IT', 'topic': 'Bulletin'}},
          {'id': 2, 'startsAt': '2026-12-02T15:15:00Z', 'durationMinutes': 15, 'mode': 'visio', 'location': null, 'meeting': null},
        ]
      });
    });

    testWidgets('créneaux réservés et libres, bouton de la visio', (tester) async {
      await monterEcran(tester, const MeetingsScreen(teacher: true));
      final l = L10n.current;
      expect(find.text(l.meetingsJoin), findsOneWidget);
      expect(find.text(l.meetingsParentOf('Papa IT', 'Lina IT')), findsNothing,
          reason: 'la ligne « qui » est jointe aux autres informations');
      expect(find.textContaining(l.meetingsParentOf('Papa IT', 'Lina IT')), findsOneWidget);
      await tester.scrollUntilVisible(find.text(l.meetingsFree), 200, scrollable: find.byType(Scrollable).first);
      expect(find.text(l.meetingsFree), findsOneWidget);
      expect(find.text('Papa IT · « Bulletin »'), findsOneWidget);
    });

    testWidgets('publier des créneaux en visio : pas de lien à fournir', (tester) async {
      faux.repond('POST', '/meetings/slots', {'data': {'created': 6}, 'success': true});
      await monterEcran(tester, const MeetingsScreen(teacher: true));
      final l = L10n.current;
      await tapVisible(tester, find.text(l.meetingsModeVisio));
      expect(find.text(l.meetingsVisioNote), findsOneWidget);
      expect(find.text(l.meetingsPlace), findsNothing);
      await tapVisible(tester, find.text(l.meetingsPublish));
      final envoi = faux.recues('POST', '/meetings/slots').single.data as Map;
      expect(envoi['mode'], 'visio');
      expect(envoi['location'], isNull);
      expect(envoi['count'], 6);
      expect(envoi['durationMinutes'], 15);
      expect(faux.recues('GET', '/meetings/slots/mine'), hasLength(2));
    });
  });
}
