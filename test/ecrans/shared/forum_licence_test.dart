import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:winplus/data/models.dart' show fmtXaf;
import 'package:winplus/institution/license_screen.dart';
import 'package:winplus/l10n/l10n.dart';
import 'package:winplus/shared/forum/forum_screen.dart';
import 'package:winplus/shared/forum/new_thread_screen.dart';
import 'package:winplus/shared/forum/thread_detail_screen.dart';
import 'package:winplus/widgets/win_widgets.dart';

import '../../helpers/ecran.dart';
import '../../helpers/faux_reseau.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

Finder _bouton(String libelle) => find.widgetWithText(WinButton, libelle);

void main() {
  late FauxReseau faux;

  setUp(() => faux = preparerEnvironnement());

  group('forumCategoryLabel', () {
    testWidgets('traduit les quatre categories et laisse les autres telles quelles', (tester) async {
      await monterEcran(tester, const SizedBox());
      final l = L10n.current;
      expect(forumCategoryLabel(l, 'Questions'), l.forumCatQuestions);
      expect(forumCategoryLabel(l, 'Discussions'), l.forumCatDiscussions);
      expect(forumCategoryLabel(l, 'Ressources'), l.forumCatResources);
      expect(forumCategoryLabel(l, 'Aide'), l.forumCatHelp);
      expect(forumCategoryLabel(l, 'Autre'), 'Autre');
    });
  });

  group('ForumScreen', () {
    testWidgets('sujets : titre, auteur, reponses, votes, badge « resolu » et role', (tester) async {
      faux.repond('GET', '/forums/threads', {
        'threads': [
          {'id': 1, 'title': 'Comment factoriser ?', 'authorName': 'Ada', 'authorRole': 'student', 'repliesCount': 3, 'upvotes': 5, 'isSolved': true},
          {'id': 2, 'title': 'Ressources BAC', 'authorName': 'Lycee', 'authorRole': 'institution', 'isVerifiedInstitution': true},
        ],
        'total': 2,
      });
      await monterEcran(tester, const ForumScreen());
      final l = L10n.current;
      expect(find.text('Comment factoriser ?'), findsOneWidget);
      expect(find.text('Ada'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      expect(find.text('5'), findsOneWidget);
      expect(find.text(l.forumSolved), findsOneWidget);
      expect(find.text(l.roleStudent), findsOneWidget);
      expect(find.byIcon(PhosphorIconsFill.sealCheck), findsOneWidget);
      expect(faux.requetes.single.queryParameters, {'page': 1, 'pageSize': 20});
    });

    testWidgets('categorie sans sujet : message dedie', (tester) async {
      faux.repond('GET', '/forums/threads', {'threads': [], 'total': 0});
      await monterEcran(tester, const ForumScreen());
      expect(find.text(L10n.current.forumEmptyCategory), findsOneWidget);
    });

    testWidgets('erreur serveur : le message d\'erreur remplace la liste', (tester) async {
      faux.repond('GET', '/forums/threads', {}, statut: 500);
      await monterEcran(tester, const ForumScreen());
      expect(chargement, findsNothing);
      expect(find.text(L10n.current.forumEmptyCategory), findsNothing);
      expect(find.textContaining('500'), findsOneWidget);
    });

    testWidgets('choisir une categorie recharge avec le filtre ; « Toutes » l\'enleve', (tester) async {
      faux.repond('GET', '/forums/threads', {'threads': [], 'total': 0});
      await monterEcran(tester, const ForumScreen());
      // Les categories defilent a l'horizontale : on amene chacune a l'ecran.
      final bande = find.byWidgetPredicate((w) => w is Scrollable && w.axisDirection == AxisDirection.right).first;
      Future<void> categorie(String libelle, double pas) async {
        await tester.scrollUntilVisible(find.text(libelle), pas, scrollable: bande);
        await tester.ensureVisible(find.text(libelle));
        await pomper(tester);
      }

      await categorie(L10n.current.forumCatHelp, 80);
      await tester.tap(find.text(L10n.current.forumCatHelp));
      await reseau(tester);
      expect(faux.requetes.last.queryParameters['category'], 'Aide');
      await categorie(L10n.current.forumAll, -80);
      await tester.tap(find.text(L10n.current.forumAll));
      await reseau(tester);
      expect(faux.requetes.last.queryParameters.containsKey('category'), isFalse);
    });

    testWidgets('le bouton « + » ouvre la creation de sujet', (tester) async {
      faux.repond('GET', '/forums/threads', {'threads': [], 'total': 0});
      await monterEcran(tester, const ForumScreen());
      await tester.tap(find.byIcon(PhosphorIconsRegular.plus));
      await pomper(tester);
      await pomper(tester, const Duration(milliseconds: 400));
      expect(find.byType(NewThreadScreen), findsOneWidget);
    });

    testWidgets('toucher un sujet ouvre son detail', (tester) async {
      faux.repond('GET', '/forums/threads', {
        'threads': [
          {'id': 7, 'title': 'Sujet sept', 'authorName': 'Ada'},
        ],
        'total': 1,
      });
      faux.repond('GET', '/forums/threads/7/posts', []);
      await monterEcran(tester, const ForumScreen());
      await tester.tap(find.text('Sujet sept'));
      await reseau(tester);
      expect(find.byType(ThreadDetailScreen), findsOneWidget);
    });
  });

  group('NewThreadScreen', () {
    testWidgets('titre ou contenu vide : rien n\'est publie', (tester) async {
      await monterEcran(tester, const NewThreadScreen());
      await tester.ensureVisible(_bouton(L10n.current.forumPublish));
      await pomper(tester);
      await tester.tap(_bouton(L10n.current.forumPublish));
      await reseau(tester);
      expect(faux.requetes, isEmpty);
      await tester.enterText(find.byType(TextField).at(0), 'Mon sujet');
      await tester.tap(_bouton(L10n.current.forumPublish));
      await reseau(tester);
      expect(faux.requetes, isEmpty, reason: 'le contenu manque encore');
    });

    testWidgets('publication : categorie par defaut « Questions » et textes rognes', (tester) async {
      faux.repond('POST', '/forums/threads', {});
      await monterEcran(tester, const NewThreadScreen());
      await tester.enterText(find.byType(TextField).at(0), '  Mon sujet ');
      await tester.enterText(find.byType(TextField).at(1), ' Le contenu ');
      await tester.tap(find.text(L10n.current.forumCatHelp));
      await pomper(tester);
      await tester.ensureVisible(_bouton(L10n.current.forumPublish));
      await pomper(tester);
      await tester.tap(_bouton(L10n.current.forumPublish));
      await reseau(tester);
      expect(faux.recues('POST', '/forums/threads').single.data, {'title': 'Mon sujet', 'content': 'Le contenu', 'category': 'Aide'});
    });

    testWidgets('echec serveur : message dans la barre d\'information, l\'ecran reste', (tester) async {
      await monterEcran(tester, const NewThreadScreen());
      await tester.enterText(find.byType(TextField).at(0), 'Sujet');
      await tester.enterText(find.byType(TextField).at(1), 'Contenu');
      await tester.ensureVisible(_bouton(L10n.current.forumPublish));
      await pomper(tester);
      await tester.tap(_bouton(L10n.current.forumPublish));
      await reseau(tester);
      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.byType(NewThreadScreen), findsOneWidget);
    });
  });

  group('LicenseScreen', () {
    testWidgets('serveur en erreur : message du serveur ou message par defaut', (tester) async {
      faux.repond('GET', '/institution/license', {'error': 'Acces refuse'}, statut: 403);
      await monterEcran(tester, const LicenseScreen());
      expect(find.text('Acces refuse'), findsOneWidget);
    });

    testWidgets('erreur sans message : texte par defaut', (tester) async {
      faux.repond('GET', '/institution/license', {}, statut: 500);
      await monterEcran(tester, const LicenseScreen());
      expect(find.text(L10n.current.instLicenseUnavailable), findsOneWidget);
      // L'erreur se relance sans quitter l'ecran.
      expect(_bouton(L10n.current.commonRetry), findsOneWidget);
    });

    Map<String, dynamic> licence([Map<String, dynamic> en = const {}]) => {
          'license': {
            'status': 'active', 'studentSeats': 100, 'studentSeatsUsed': 40, 'teacherSeats': 5, 'teacherSeatsUsed': 2,
            'aiBudgetUsedPercent': 12, 'autoRenew': true, 'totalPriceTtc': 150000,
            'startDate': '2026-01-05T12:00:00Z', 'endDate': '2027-01-05T12:00:00Z', ...en,
          },
          'seats': [
            {'id': 11, 'kind': 'student', 'name': 'Ada Eto'},
            {'id': 12, 'kind': 'teacher', 'userId': 9},
          ],
        };

    testWidgets('licence en cours : etat en pastille, dates lisibles, places utilisees et liberation d\'une place', (tester) async {
      faux.repond('GET', '/institution/license', licence());
      faux.repond('DELETE', '/institution/license/seats/11', {'message': 'Place liberee'});
      await monterEcran(tester, const LicenseScreen());
      final l = L10n.current;
      expect(find.widgetWithText(WinBadge, l.teacherVerifActive), findsOneWidget);
      expect(find.text(l.instLicensePeriod(WinFormat.date(DateTime.utc(2026, 1, 5, 12)), WinFormat.date(DateTime.utc(2027, 1, 5, 12)))), findsOneWidget);
      expect(find.text(l.instLicenseUsedOf('40', '100')), findsOneWidget);
      expect(find.text(l.instLicenseUsedOf('2', '5')), findsOneWidget);
      expect(find.text(WinFormat.percent(12)), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Ada Eto'), 300, scrollable: find.byType(Scrollable).first);
      expect(find.text(l.instLicenseAccount('9'), skipOffstage: false), findsOneWidget);
      await tester.tap(find.text(l.instLicenseRelease).first);
      await reseau(tester);
      expect(faux.recues('DELETE', '/institution/license/seats/11'), hasLength(1));
      expect(find.text('Place liberee'), findsOneWidget);
    });

    testWidgets('jours restants : comptes jusqu\'a la fin de la licence', (tester) async {
      final fin = DateTime.now().add(const Duration(days: 12));
      faux.repond('GET', '/institution/license', licence({'endDate': DateTime(fin.year, fin.month, fin.day, 12).toIso8601String()}));
      await monterEcran(tester, const LicenseScreen());
      expect(find.text(L10n.current.instLicenseDaysLeft(12)), findsOneWidget);
    });

    testWidgets('renouvellement : montant et date annonces, solde du portefeuille, alerte s\'il ne suffit pas', (tester) async {
      faux.repond('GET', '/institution/license', licence());
      faux.repond('GET', '/wallet/me', {'availableXaf': 100000, 'pendingXaf': 0, 'engagedXaf': 0});
      await monterEcran(tester, const LicenseScreen());
      final l = L10n.current;
      final fin = WinFormat.date(DateTime.utc(2027, 1, 5, 12));
      expect(find.text(l.instLicenseRenewOn(fin, fmtXaf(150000))), findsOneWidget);
      expect(find.text(l.instLicenseWalletBalance(fmtXaf(100000))), findsOneWidget);
      expect(find.text(l.instLicenseWalletShort(fmtXaf(50000))), findsOneWidget);
    });

    testWidgets('renouvellement : solde suffisant = pas d\'alerte ; coupe = date de fin annoncee', (tester) async {
      faux.repond('GET', '/institution/license', licence());
      faux.repond('GET', '/wallet/me', {'availableXaf': 200000, 'pendingXaf': 0, 'engagedXaf': 0});
      await monterEcran(tester, const LicenseScreen());
      final l = L10n.current;
      expect(find.text(l.instLicenseWalletShort(fmtXaf(50000))), findsNothing);
      expect(find.byType(WinAlert), findsNothing);
    });

    testWidgets('renouvellement coupe : la date de fin est annoncee', (tester) async {
      faux.repond('GET', '/institution/license', licence({'autoRenew': false}));
      await monterEcran(tester, const LicenseScreen());
      final l = L10n.current;
      expect(find.text(l.instLicenseRenewOff(WinFormat.date(DateTime.utc(2027, 1, 5, 12)))), findsOneWidget);
    });

    testWidgets('portefeuille illisible : la carte du renouvellement reste, sans solde', (tester) async {
      faux.repond('GET', '/institution/license', licence());
      await monterEcran(tester, const LicenseScreen());
      final l = L10n.current;
      expect(find.text(l.instLicenseAutoRenewTitle), findsOneWidget);
      expect(find.textContaining(l.instLicenseWalletBalance('')), findsNothing);
    });

    testWidgets('licence d\'essai : pas d\'interrupteur de renouvellement', (tester) async {
      faux.repond('GET', '/institution/license', {
        'license': {'status': 'trialing', 'studentSeats': 10, 'studentSeatsUsed': 1, 'teacherSeats': 1, 'teacherSeatsUsed': 0, 'aiBudgetUsedPercent': 0},
        'seats': [],
      });
      await monterEcran(tester, const LicenseScreen());
      expect(find.byType(SwitchListTile), findsNothing);
    });

    testWidgets('sans licence : grille tarifaire, devis et achat', (tester) async {
      faux.repond('GET', '/institution/license', {
        'license': null,
        'grid': {
          'tiers': [
            {'yearlyPerSeatTtc': 1500, 'fromSeats': 20},
          ],
          'minSeats': 20,
          'studentsPerTeacherSeat': 25,
        },
      });
      faux.repond('GET', '/institution/license/quote', {'pricePerSeatTtc': 1500, 'teacherSeats': 1, 'endsAt': '2027-01-05T00:00:00Z', 'amountDueTtc': 30000});
      faux.repond('POST', '/institution/license/purchase', {'message': 'Licence activee'});
      await monterEcran(tester, const LicenseScreen());
      final l = L10n.current;
      expect(find.text(l.instLicenseSubscribeTitle), findsOneWidget);
      expect(faux.recues('GET', '/institution/license/quote').single.queryParameters, {'students': 20, 'term': 'year'});
      expect(find.textContaining(l.instLicenseQuoteTotal(fmtXaf(30000)), findRichText: true), findsOneWidget);
      final achat = _bouton(l.instLicensePurchase);
      await tester.ensureVisible(achat);
      await pomper(tester);
      await tester.tap(achat);
      await reseau(tester);
      expect(faux.recues('POST', '/institution/license/purchase').single.data, {'studentSeats': 20, 'term': 'year', 'autoRenew': true});
    });

    group('etape 17 : sieges ajoutes, resiliation, recus', () {
      Map<String, dynamic> payante([Map<String, dynamic> en = const {}]) => licence({'pricePerSeatTtc': 1500, ...en})
        ..['grid'] = {'studentsPerTeacherSeat': 25};
      const devisSieges = {'addedSeats': 5, 'studentSeats': 105, 'teacherSeats': 5, 'pricePerSeatTtc': 1500, 'daysLeft': 100, 'termDays': 365, 'amountDueTtc': 2055, 'endsAt': '2027-01-05T12:00:00Z'};
      const recus = {
        'institution': {'name': 'Lycee Bonamoussadi', 'city': 'Douala'},
        'receipts': [
          {'id': 3, 'number': 'WP-LIC-2026-000003', 'paidAt': '2026-03-10T12:00:00Z', 'amountTtc': 2055, 'kind': 'seats', 'periodStart': '2026-03-10T12:00:00Z', 'periodEnd': '2027-01-05T12:00:00Z'},
          {'id': 2, 'number': 'WP-LIC-2026-000002', 'paidAt': '2026-01-05T12:00:00Z', 'amountTtc': 150000, 'kind': 'purchase', 'periodStart': '2026-01-05T12:00:00Z', 'periodEnd': '2027-01-05T12:00:00Z'},
        ],
      };

      Future<void> confirmer(WidgetTester tester) async {
        final actions = find.descendant(of: find.byType(AlertDialog), matching: find.byType(TextButton));
        await tester.tap(actions.last);
        await reseau(tester);
      }

      testWidgets('licence payante : devis au prorata puis ajout confirme', (tester) async {
        faux.repond('GET', '/institution/license', payante());
        faux.repond('GET', '/institution/license/add-seats/quote', devisSieges);
        faux.repond('POST', '/institution/license/add-seats', {'message': '5 sieges ajoutes'});
        await monterEcran(tester, const LicenseScreen());
        final l = L10n.current;
        expect(faux.recues('GET', '/institution/license/add-seats/quote').single.queryParameters, {'students': 5});
        final devis = find.text(l.ilxAddQuote('100', '365', fmtXaf(2055), '105', '5'));
        await tester.scrollUntilVisible(devis, 300, scrollable: find.byType(Scrollable).first);
        final bouton = _bouton(l.ilxAddButton);
        await tester.ensureVisible(bouton);
        await pomper(tester);
        await tester.tap(bouton);
        await reseau(tester);
        expect(find.text(l.ilxAddConfirm('5', fmtXaf(2055))), findsOneWidget);
        expect(faux.recues('POST', '/institution/license/add-seats'), isEmpty);
        await confirmer(tester);
        expect(faux.recues('POST', '/institution/license/add-seats').single.data, {'students': 5});
        expect(find.text('5 sieges ajoutes'), findsOneWidget);
      });

      testWidgets('resilier : confirmation puis cancel: true', (tester) async {
        faux.repond('GET', '/institution/license', payante());
        faux.repond('PUT', '/institution/license/cancel', {'cancelAtPeriodEnd': true});
        await monterEcran(tester, const LicenseScreen());
        final l = L10n.current;
        final bouton = find.text(l.ilxCancelButton);
        await tester.ensureVisible(bouton);
        await pomper(tester);
        await tester.tap(bouton);
        await reseau(tester);
        expect(find.text(l.ilxCancelConfirm(WinFormat.date(DateTime.utc(2027, 1, 5, 12)))), findsOneWidget);
        await confirmer(tester);
        expect(faux.recues('PUT', '/institution/license/cancel').single.data, {'cancel': true});
      });

      testWidgets('licence resiliee : fin annoncee, plus d\'interrupteur, reprise sans confirmation', (tester) async {
        faux.repond('GET', '/institution/license', payante({'cancelAtPeriodEnd': true}));
        faux.repond('PUT', '/institution/license/cancel', {'cancelAtPeriodEnd': false});
        await monterEcran(tester, const LicenseScreen());
        final l = L10n.current;
        expect(find.text(l.ilxCancelled(WinFormat.date(DateTime.utc(2027, 1, 5, 12)))), findsOneWidget);
        expect(find.byType(SwitchListTile), findsNothing);
        final bouton = find.text(l.ilxResumeButton);
        await tester.ensureVisible(bouton);
        await pomper(tester);
        await tester.tap(bouton);
        await reseau(tester);
        expect(find.byType(AlertDialog), findsNothing);
        expect(faux.recues('PUT', '/institution/license/cancel').single.data, {'cancel': false});
      });

      testWidgets('recus : numero, nature, montant et bouton de partage', (tester) async {
        faux.repond('GET', '/institution/license', payante());
        faux.repond('GET', '/institution/license/receipts', recus);
        await monterEcran(tester, const LicenseScreen());
        final l = L10n.current;
        await tester.scrollUntilVisible(find.text('WP-LIC-2026-000002'), 300, scrollable: find.byType(Scrollable).first);
        expect(find.text('WP-LIC-2026-000003'), findsOneWidget);
        expect(find.text('${WinFormat.date(DateTime.utc(2026, 3, 10, 12))} · ${l.ilxKindSeats}'), findsOneWidget);
        expect(find.text(fmtXaf(150000)), findsWidgets);
        expect(find.byTooltip(l.ilxReceiptShare), findsNWidgets(2));
      });

      testWidgets('essai : ni ajout de sieges ni resiliation ; aucun recu annonce', (tester) async {
        faux.repond('GET', '/institution/license', {
          'license': {'status': 'trialing', 'studentSeats': 10, 'studentSeatsUsed': 1, 'teacherSeats': 1, 'teacherSeatsUsed': 0, 'aiBudgetUsedPercent': 0},
          'seats': [],
        });
        faux.repond('GET', '/institution/license/receipts', {'institution': {}, 'receipts': []});
        await monterEcran(tester, const LicenseScreen());
        final l = L10n.current;
        expect(find.text(l.ilxAddTitle), findsNothing);
        expect(find.text(l.ilxCancelButton), findsNothing);
        expect(faux.recues('GET', '/institution/license/add-seats/quote'), isEmpty);
        await tester.scrollUntilVisible(find.text(l.ilxReceiptsEmpty), 300, scrollable: find.byType(Scrollable).first);
      });
    });

    testWidgets('devis refuse : alerte d\'erreur et achat inactif', (tester) async {
      faux.repond('GET', '/institution/license', {
        'license': null,
        'grid': {'tiers': [], 'minSeats': 20, 'studentsPerTeacherSeat': 25},
      });
      faux.repond('GET', '/institution/license/quote', {'error': 'Minimum 20 eleves'}, statut: 400);
      await monterEcran(tester, const LicenseScreen());
      expect(find.text('Minimum 20 eleves'), findsOneWidget);
      expect(tester.widget<WinButton>(_bouton(L10n.current.instLicensePurchase)).onTap, isNull);
    });
  });
}
