import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../institution/prepa_fees_screen.dart' show feeNextLine;
import '../l10n/l10n.dart';
import '../services/prepa_fees_service.dart';
import '../theme/win_colors.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_widgets.dart';

/// Frais de session de prépa (lot 3 étape 12, comme le site), pour le candidat
/// ou, avec [childId], pour le parent : payé, reste, prochaine tranche (en
/// retard ou non) et paiement en Mobile Money, crédité directement à
/// l'établissement. Rien sans frais fixés par l'établissement.
class MyPrepaFeesCard extends StatefulWidget {
  final int? childId;
  const MyPrepaFeesCard({super.key, this.childId});
  @override
  State<MyPrepaFeesCard> createState() => _MyPrepaFeesCardState();
}

class _MyPrepaFeesCardState extends State<MyPrepaFeesCard> {
  List<MyFees>? _items;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final v = await PrepaFeesService.instance.mine(childId: widget.childId);
      if (mounted) setState(() => _items = v);
    } catch (_) {
      if (mounted) setState(() => _items = const []);
    }
  }

  Future<void> _pay(MyFees f) async {
    final l = context.l10n;
    final next = f.status.next;
    final suggested = (next == null ? f.payable : next.left.clamp(0, f.payable)).round();
    final amount = TextEditingController(text: '$suggested');
    final phone = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.pfPayTitle(f.groupName)),
        content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          TextField(controller: amount, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: l.pfAmount)),
          TextField(
              controller: phone,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(labelText: l.pfPhone, hintText: '6XXXXXXXX')),
          const SizedBox(height: 8),
          Text(l.pfPayHint),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.commonCancel)),
          TextButton(onPressed: () => Navigator.pop(c, true), child: Text(l.pfPayNow)),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    final n = int.tryParse(amount.text.replaceAll(RegExp(r'\D'), ''));
    final messenger = ScaffoldMessenger.of(context);
    if (n == null || n < f.minimumOnline || n > f.payable) {
      messenger.showSnackBar(SnackBar(content: Text(l.pfAmountRange(WinFormat.xaf(f.minimumOnline), WinFormat.xaf(f.payable)))));
      return;
    }
    if (!isMomo(phone.text)) {
      messenger.showSnackBar(SnackBar(content: Text(l.pfPhoneInvalid)));
      return;
    }
    try {
      await PrepaFeesService.instance.pay(groupId: f.groupId, childId: widget.childId, amount: n, phone: momoDigits(phone.text));
      messenger.showSnackBar(SnackBar(content: Text(l.pfConfirmOnPhone)));
      await _load();
    } on PrepaFeesException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = _items;
    if (items == null || items.isEmpty) return const SizedBox.shrink();
    final s = WinTheme.of(context);
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: WinCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(PhosphorIconsRegular.money, size: 18, color: s.primary),
            const SizedBox(width: 8),
            Expanded(child: Text(l.pfMyTitle, style: WinType.titleM(s.onStrong))),
          ]),
          Text(l.pfMySub, style: WinType.labelM(s.onMuted)),
          for (final f in items) ...[
            const SizedBox(height: 12),
            Row(children: [
              Expanded(
                  child: Text([f.groupName, if (f.institutionName != null) f.institutionName!].join(' · '),
                      style: WinType.titleS(s.onStrong))),
              if (f.status.remaining <= 0)
                WinBadge(l.pfAllPaid, color: BadgeColor.success)
              else if (f.status.next?.late == true)
                WinBadge(l.pfLate, color: BadgeColor.error),
            ]),
            Text(l.pfPaidOfMine(WinFormat.xaf(f.status.paid), WinFormat.xaf(f.status.total)), style: WinType.labelM(s.onStrong)),
            if (f.status.next != null)
              Text(feeNextLine(l, f.status.next!), style: WinType.labelM(f.status.next!.late ? WinColors.error : s.onMuted)),
            if (f.pending > 0) Text(l.pfPending(WinFormat.xaf(f.pending)), style: WinType.labelM(s.onMuted)),
            if (f.payable >= f.minimumOnline) ...[
              const SizedBox(height: 8),
              WinButton(l.pfPay, small: true, icon: PhosphorIconsRegular.deviceMobile, onTap: () => _pay(f)),
            ],
          ],
        ]),
      ),
    );
  }
}
