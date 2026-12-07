import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/l10n/l10n.dart';
import 'package:winplus/parent/child_school_work_card.dart';
import 'package:winplus/services/parent_service.dart';

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';

// Devoirs et examens blancs de l'enfant dans l'espace parent mobile (03/12/2026, etape 1.5).
void main() {
  late FauxReseau faux;

  setUpAll(initialiserDates);
  setUp(() => faux = preparerEnvironnement(prefs: {'user_role': 'parent'}));

  const enfant = ApiChild(id: 42, firstName: 'Lina', lastName: 'Mballa');

  Future<void> monterCarte(WidgetTester tester) async {
    await monterEcran(tester, const Scaffold(body: SingleChildScrollView(child: ChildSchoolWorkCard(child: enfant))));
    await reseau(tester);
    await pomper(tester, const Duration(seconds: 1));
  }

  testWidgets('etat des devoirs et resultat de l\'examen blanc, pour l\'enfant designe', (tester) async {
    faux.repond('GET', '/institution/homework/mine', {
      'success': true,
      'data': [
        {'id': 1, 'title': 'Fractions', 'dueDate': '2026-12-10T10:00:00Z', 'groupName': 'Tle D', 'status': 'done', 'myScore': 82},
        {'id': 2, 'title': 'Dissertation', 'dueDate': '2026-12-02T10:00:00Z', 'groupName': 'Tle D', 'status': 'missing', 'myScore': null},
      ],
    });
    faux.repond('GET', '/institution/mock-exams/mine', {
      'success': true,
      'data': [
        {'id': 7, 'title': 'BAC blanc', 'opensAt': '2026-12-12T08:00:00Z', 'status': 'submitted', 'published': true, 'score': 64, 'rank': 3, 'total': 40},
      ],
    });
    await monterCarte(tester);
    final l = L10n.current;
    expect(find.text(l.parentSchoolWorkTitle('Lina')), findsOneWidget);
    expect(find.text(l.parentSchoolWorkDoneScore(82)), findsOneWidget);
    expect(find.text(l.parentSchoolWorkMissing), findsOneWidget);
    expect(find.text(l.parentSchoolWorkExamResult(64, '3', '40')), findsOneWidget);
    expect(faux.recues('GET', '/institution/homework/mine').single.queryParameters['childId'], '42');
  });

  testWidgets('rien a montrer : aucune carte', (tester) async {
    faux.repond('GET', '/institution/homework/mine', {'success': true, 'data': []});
    faux.repond('GET', '/institution/mock-exams/mine', {'success': true, 'data': []});
    await monterCarte(tester);
    expect(find.text(L10n.current.parentSchoolWorkTitle('Lina')), findsNothing);
  });

  testWidgets('seances : prochaine seance, presence, observation et compte rendu', (tester) async {
    final demain = DateTime.now().add(const Duration(days: 1)).toUtc().toIso8601String();
    final hier = DateTime.now().subtract(const Duration(days: 1)).toUtc().toIso8601String();
    faux.repond('GET', '/institution/homework/mine', {'success': true, 'data': []});
    faux.repond('GET', '/institution/mock-exams/mine', {'success': true, 'data': []});
    faux.repond('GET', '/institution/sessions/mine', {
      'success': true,
      'data': [
        {'id': 2, 'groupName': 'Groupe Maths', 'startsAt': demain, 'durationMinutes': 90, 'topic': 'Limites'},
        {'id': 1, 'groupName': 'Groupe Maths', 'startsAt': hier, 'durationMinutes': 90, 'topic': 'Suites',
         'report': 'Suites arithmetiques', 'homeworkText': 'Exercices 1 a 4', 'status': 'absent', 'note': 'Malade'},
      ],
    });
    await monterCarte(tester);
    final l = L10n.current;
    expect(find.text(l.parentSchoolWorkTitle('Lina')), findsOneWidget);
    expect(find.text(l.parentSessionNext), findsOneWidget);
    expect(find.text(l.clsAbsent), findsOneWidget);
    expect(
        find.text([l.parentSessionNote('Malade'), l.parentSessionReport('Suites arithmetiques'), l.parentSessionHomework('Exercices 1 a 4')].join(' · ')),
        findsOneWidget);
    expect(faux.recues('GET', '/institution/sessions/mine').single.queryParameters['childId'], '42');
  });
}
