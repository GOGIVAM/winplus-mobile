import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/institution/prepa_fees_screen.dart';
import 'package:winplus/l10n/l10n.dart';
import 'package:winplus/services/prepa_fees_service.dart';
import 'package:winplus/shared/my_prepa_fees_card.dart';
import 'package:winplus/widgets/win_widgets.dart';

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';

/// Mode prépa, lot 3 étape 12 (07/12/2026), comme le site : frais de session en
/// tranches datées, payés en Mobile Money par le candidat ou un parent
/// (crédités à l'établissement sans commission), paiements notés hors ligne,
/// remboursement d'un paiement en ligne et retrait des frais encaissés.
void main() {
  late FauxReseau faux;
  setUpAll(initialiserDates);
  setUp(() => faux = preparerEnvironnement(prefs: {'user_role': 'institution'}));

  Map<String, dynamic> tranche(int id, String label, int amount, String due, int covered, {bool late = false}) =>
      {'id': id, 'label': label, 'amountXaf': amount, 'dueDate': due, 'coveredXaf': covered, 'paid': covered >= amount, 'late': late};

  Map<String, dynamic> statut(int paid, bool late) {
    final t1 = tranche(1, 'Inscription', 30000, '2026-11-01T00:00:00Z', paid < 30000 ? paid : 30000, late: late && paid < 30000);
    final t2 = tranche(2, 'Solde', 70000, '2027-02-01T00:00:00Z', paid > 30000 ? paid - 30000 : 0);
    final next = [t1, t2].where((t) => t['paid'] != true).firstOrNull;
    return {'totalXaf': 100000, 'paidXaf': paid, 'remainingXaf': 100000 - paid, 'overdueXaf': 0, 'tranches': [t1, t2], 'next': next};
  }

  Map<String, dynamic> session() => {
        'id': 7, 'name': 'Prépa ENSP 2027',
        'installments': [
          {'id': 1, 'label': 'Inscription', 'amountXaf': 30000, 'dueDate': '2026-11-01T00:00:00Z'},
          {'id': 2, 'label': 'Solde', 'amountXaf': 70000, 'dueDate': '2027-02-01T00:00:00Z'},
        ],
        'totals': {'expectedXaf': 200000, 'paidXaf': 70000, 'lateCandidates': 1},
        'candidates': [
          {'studentId': 11, 'name': 'Awa Ndi', 'status': statut(40000, false), 'pendingXaf': 0, 'payments': [
            {'id': 'p-on', 'amountXaf': 40000, 'method': 'online', 'status': 'paid', 'paidAt': '2026-11-20T00:00:00Z', 'byParent': true},
          ]},
          {'studentId': 12, 'name': 'Paul Eto', 'status': statut(30000, false), 'pendingXaf': 0, 'payments': [
            {'id': 'p-off', 'amountXaf': 30000, 'method': 'cash', 'status': 'paid', 'paidAt': '2026-10-30T00:00:00Z'},
          ]},
        ],
      };

  Map<String, dynamic> overview() => {
        'data': {
          'withdrawableXaf': 40000, 'walletAvailableXaf': 90000, 'minimumPayoutXaf': 500,
          'payouts': [
            {'kind': 'refund', 'amountXaf': 10000, 'createdAt': '2026-12-05T00:00:00Z', 'status': 'completed', 'operator': 'orange', 'phone': '…0001'},
          ],
          'sessions': [session()],
        },
        'success': true,
      };

  Future<void> haut(WidgetTester tester, Widget w) async {
    telephone(tester);
    tester.view.physicalSize = const Size(800, 4000);
    await monter(tester, ecran(w));
    await reseau(tester);
  }

  Finder champDuDialogue(int i) => find.descendant(of: find.byType(AlertDialog), matching: find.byType(TextField)).at(i);
  Finder boutonDuDialogue(String texte) => find.descendant(of: find.byType(AlertDialog), matching: find.widgetWithText(TextButton, texte));

  test('numéro Mobile Money : 9 chiffres commençant par 6, préfixe 237 accepté', () {
    expect(momoDigits('+237 677 00 00 01'), '677000001');
    expect(isMomo('699000001'), isTrue);
    expect(isMomo('12345'), isFalse);
    expect(isMomo('599000001'), isFalse);
  });

  testWidgets('établissement : frais retirables, sorties, sessions et retards', (tester) async {
    faux.repond('GET', '/institution/prepa-fees', overview());
    await haut(tester, const PrepaFeesScreen());
    final l = L10n.current;
    expect(find.text(l.pfWithdrawable), findsOneWidget);
    expect(find.text(WinFormat.xaf(40000)), findsOneWidget);
    expect(find.text(l.pfWalletHint(WinFormat.xaf(90000))), findsOneWidget);
    expect(find.textContaining('${l.pfKindRefund} · ${WinFormat.xaf(10000)}'), findsOneWidget);
    expect(find.text(l.pfTransferDone), findsOneWidget);
    expect(find.text('Prépa ENSP 2027'), findsOneWidget);
    expect(find.text('${l.pfPerCandidate(WinFormat.xaf(100000))} · ${l.pfCollected(WinFormat.xaf(70000), WinFormat.xaf(200000))}'), findsOneWidget);
    expect(find.text(l.pfLateCount(1)), findsOneWidget);
  });

  testWidgets('établissement : retrait plafonné par les frais encaissés', (tester) async {
    faux.repond('GET', '/institution/prepa-fees', overview());
    faux.repond('POST', '/institution/prepa-fees/payout', {'success': true});
    await haut(tester, const PrepaFeesScreen());
    final l = L10n.current;

    tester.widget<WinButton>(find.widgetWithText(WinButton, l.pfPayout)).onTap!();
    await pomper(tester);
    await tester.enterText(champDuDialogue(0), '699000001');
    await tester.enterText(champDuDialogue(1), '40001');
    await tester.tap(boutonDuDialogue(l.pfPayout));
    await reseau(tester);
    expect(faux.recues('POST', '/institution/prepa-fees/payout'), isEmpty);

    tester.widget<WinButton>(find.widgetWithText(WinButton, l.pfPayout)).onTap!();
    await pomper(tester);
    await tester.enterText(champDuDialogue(0), '+237 699 00 00 01');
    await tester.enterText(champDuDialogue(1), '40000');
    await tester.tap(boutonDuDialogue(l.pfPayout));
    await reseau(tester);
    final corps = faux.recues('POST', '/institution/prepa-fees/payout').single.data as Map;
    expect(corps['operator'], 'mtn');
    expect(corps['phone'], '699000001');
    expect(corps['amountXaf'], 40000);
  });

  testWidgets('session : paiement noté hors ligne, retrait d\'un paiement noté, remboursement d\'un paiement en ligne', (tester) async {
    faux.repond('GET', '/institution/prepa-fees', overview());
    faux.repond('POST', '/institution/prepa-fees/7/payments', {'success': true});
    faux.repond('DELETE', '/institution/prepa-fees/payments/p-off', {'success': true});
    faux.repond('POST', '/institution/prepa-fees/payments/p-on/refund', {'success': true});
    await haut(tester, lanceur(PrepaSessionFeesScreen(session: FeeSession.fromJson(session()))));
    await ouvrir(tester);
    final l = L10n.current;
    expect(find.text(l.pfPaidOf(WinFormat.xaf(40000), WinFormat.xaf(100000))), findsOneWidget);
    expect(find.textContaining('${l.pfMethodOnline} (${l.pfByParent})'), findsOneWidget);

    // Paul Eto : 70 000 à payer ; un montant trop grand ne part pas.
    await tester.tap(find.widgetWithText(TextButton, l.pfRecord).last);
    await pomper(tester);
    await tester.enterText(champDuDialogue(0), '70001');
    await tester.tap(boutonDuDialogue(l.pfRecordSave));
    await reseau(tester);
    expect(faux.recues('POST', '/institution/prepa-fees/7/payments'), isEmpty);

    await tester.tap(find.widgetWithText(TextButton, l.pfRecord).last);
    await pomper(tester);
    await tester.enterText(champDuDialogue(0), '70000');
    await tester.enterText(champDuDialogue(1), 'Reçu 13');
    await tester.tap(boutonDuDialogue(l.pfRecordSave));
    await reseau(tester);
    expect(faux.recues('POST', '/institution/prepa-fees/7/payments').single.data,
        {'studentId': 12, 'amountXaf': 70000, 'method': 'cash', 'note': 'Reçu 13'});

    await tester.tap(find.byTooltip(l.pfRemoveLabel(WinFormat.xaf(30000), 'Paul Eto')));
    await pomper(tester);
    await tester.tap(boutonDuDialogue(l.pfRemove));
    await reseau(tester);
    expect(faux.recues('DELETE', '/institution/prepa-fees/payments/p-off'), hasLength(1));

    await tester.tap(find.widgetWithText(TextButton, l.pfRefund));
    await pomper(tester);
    await tester.enterText(champDuDialogue(0), 'Désistement');
    await tester.tap(boutonDuDialogue(l.pfRefund));
    await reseau(tester);
    expect(faux.recues('POST', '/institution/prepa-fees/payments/p-on/refund').single.data, {'reason': 'Désistement'});
  });

  Map<String, dynamic> mine(int paid, bool late) => {
        'data': [
          {'groupId': 'g-7', 'groupName': 'Prépa ENSP 2027', 'institutionName': 'Prépa Excellence', 'status': statut(paid, late),
           'pendingXaf': 0, 'minimumOnlineXaf': 100, 'payments': []},
        ],
        'success': true,
      };

  testWidgets('candidat : tranche en retard et paiement Mobile Money', (tester) async {
    faux.repond('GET', '/institution/prepa-fees/mine', mine(10000, true));
    faux.repond('POST', '/institution/prepa-fees/pay', {'success': true});
    await monterEcran(tester, const Scaffold(body: SingleChildScrollView(child: MyPrepaFeesCard())));
    final l = L10n.current;
    expect(find.text(l.pfMyTitle), findsOneWidget);
    expect(find.text('Prépa ENSP 2027 · Prépa Excellence'), findsOneWidget);
    expect(find.text(l.pfLate), findsOneWidget);
    expect(find.text(l.pfPaidOfMine(WinFormat.xaf(10000), WinFormat.xaf(100000))), findsOneWidget);

    tester.widget<WinButton>(find.widgetWithText(WinButton, l.pfPay)).onTap!();
    await pomper(tester);
    // Montant proposé : le reste de la tranche en retard.
    expect(tester.widget<TextField>(champDuDialogue(0)).controller!.text, '20000');
    await tester.enterText(champDuDialogue(1), '677000001');
    await tester.tap(boutonDuDialogue(l.pfPayNow));
    await reseau(tester);
    expect(faux.recues('POST', '/institution/prepa-fees/pay').single.data, {'groupId': 'g-7', 'amountXaf': 20000, 'phone': '677000001'});
  });

  testWidgets('parent : frais de l\'enfant (childId), payés pour lui', (tester) async {
    faux.repond('GET', '/institution/prepa-fees/mine', mine(30000, false));
    faux.repond('POST', '/institution/prepa-fees/pay', {'success': true});
    await monterEcran(tester, const Scaffold(body: SingleChildScrollView(child: MyPrepaFeesCard(childId: 11))));
    expect(faux.recues('GET', '/institution/prepa-fees/mine').first.queryParameters['childId'], 11);
    tester.widget<WinButton>(find.widgetWithText(WinButton, L10n.current.pfPay)).onTap!();
    await pomper(tester);
    await tester.enterText(champDuDialogue(1), '699000001');
    await tester.tap(boutonDuDialogue(L10n.current.pfPayNow));
    await reseau(tester);
    expect(faux.recues('POST', '/institution/prepa-fees/pay').single.data,
        {'groupId': 'g-7', 'childId': '11', 'amountXaf': 70000, 'phone': '699000001'});
  });

  testWidgets('tout payé : pas de bouton Payer ; sans frais : rien', (tester) async {
    faux.repond('GET', '/institution/prepa-fees/mine', mine(100000, false));
    await monterEcran(tester, const Scaffold(body: SingleChildScrollView(child: MyPrepaFeesCard())));
    expect(find.text(L10n.current.pfAllPaid), findsOneWidget);
    expect(find.widgetWithText(WinButton, L10n.current.pfPay), findsNothing);
  });

  testWidgets('sans frais fixés : rien', (tester) async {
    faux.repond('GET', '/institution/prepa-fees/mine', {'data': [], 'success': true});
    await monterEcran(tester, const Scaffold(body: MyPrepaFeesCard()));
    expect(find.text(L10n.current.pfMyTitle), findsNothing);
  });
}
