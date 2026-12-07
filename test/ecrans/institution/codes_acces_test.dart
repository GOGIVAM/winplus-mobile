import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/institution/invite_codes_screen.dart';
import 'package:winplus/l10n/l10n.dart';
import 'package:winplus/widgets/win_widgets.dart';

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';

/// Lot 5 (étape 16d, parité mobile) : codes d'accès des élèves.
void main() {
  late FauxReseau faux;
  setUpAll(initialiserDates);
  setUp(() => faux = preparerEnvironnement());

  Map<String, dynamic> code(int id, String nom, String classe, String c,
          {bool eleve = false, bool parent = false, String? matricule}) =>
      {
        'id': id, 'code': c, 'studentName': nom, 'level': '6e', 'groupName': classe, 'matricule': matricule,
        'studentJoined': eleve, 'parentJoined': parent,
      };

  final liste = {
    'data': [
      code(1, 'Ada Eto', '6e A', 'K7P2Q9XM', matricule: 'M-001'),
      code(2, 'Bob Nku', '6e A', 'H3W8R5TB', eleve: true, parent: true),
      code(3, 'Cleo Abe', '6e B', 'Z4N6V2LC'),
    ],
    'total': 3,
    'joined': 1,
    'success': true,
  };

  testWidgets('liste : résumé, états, filtre par classe', (tester) async {
    faux.repond('GET', '/institution/invites', liste);
    await monterEcran(tester, const InviteCodesScreen());
    final l = L10n.current;
    expect(find.text(l.invSummary(3, 1)), findsOneWidget);
    expect(find.text('K7P2Q9XM'), findsOneWidget);
    expect(find.text('6e A · M-001'), findsOneWidget);
    expect(find.widgetWithText(WinBadge, l.invJoined), findsOneWidget);
    expect(find.widgetWithText(WinBadge, l.invParentJoined), findsOneWidget);
    // Un code déjà utilisé ne se retire pas.
    expect(find.widgetWithText(TextButton, l.invRevoke), findsNWidgets(2));
    await tester.tap(find.widgetWithText(WinChip, '6e B'));
    await pomper(tester);
    expect(find.text('Cleo Abe'), findsOneWidget);
    expect(find.text('Ada Eto'), findsNothing);
  });

  testWidgets('copie d\'un code dans le presse-papiers', (tester) async {
    String? copie;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') copie = (call.arguments as Map)['text'] as String?;
      return null;
    });
    faux.repond('GET', '/institution/invites', liste);
    await monterEcran(tester, const InviteCodesScreen());
    await tester.tap(find.text('K7P2Q9XM'));
    await pomper(tester);
    expect(copie, 'K7P2Q9XM');
    expect(find.text(L10n.current.invCopied('Ada Eto')), findsOneWidget);
  });

  testWidgets('retrait après confirmation ; code déjà utilisé : message', (tester) async {
    faux.repond('GET', '/institution/invites', liste);
    faux.repond('DELETE', '/institution/invites/1', {'success': true});
    faux.repond('DELETE', '/institution/invites/3', {'error': 'x'}, statut: 409);
    await monterEcran(tester, const InviteCodesScreen());
    final l = L10n.current;
    await tester.tap(find.widgetWithText(TextButton, l.invRevoke).first);
    await pomper(tester);
    expect(find.text(l.invRevokeText('Ada Eto')), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, l.invRevoke).last);
    await reseau(tester);
    expect(faux.recues('DELETE', '/institution/invites/1'), hasLength(1));
    await tester.tap(find.widgetWithText(TextButton, l.invRevoke).last);
    await pomper(tester);
    await tester.tap(find.widgetWithText(TextButton, l.invRevoke).last);
    await reseau(tester);
    expect(faux.recues('DELETE', '/institution/invites/3'), hasLength(1));
    expect(find.text(l.invRevokeUsed), findsOneWidget);
  });

  testWidgets('aucun code : explication ; panne : erreur', (tester) async {
    faux.repond('GET', '/institution/invites', {'data': [], 'total': 0, 'joined': 0});
    await monterEcran(tester, const InviteCodesScreen());
    expect(find.text(L10n.current.invEmptyTitle), findsOneWidget);
    faux.repond('GET', '/institution/invites', {'error': 'x'}, statut: 500);
    await monterEcran(tester, const InviteCodesScreen(key: ValueKey('b')));
    expect(find.text(L10n.current.commonLoadError), findsOneWidget);
  });
}
