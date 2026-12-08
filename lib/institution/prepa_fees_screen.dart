import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../l10n/l10n.dart';
import '../services/prepa_fees_service.dart';
import '../theme/win_colors.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_screen.dart';
import '../widgets/win_widgets.dart';

/// Libellé d'un mode de paiement (codes du serveur).
String feeMethodLabel(AppLocalizations l, String m) => switch (m) {
      'online' => l.pfMethodOnline,
      'cash' => l.pfMethodCash,
      'momo_direct' => l.pfMethodMomoDirect,
      _ => l.pfMethodOther,
    };

/// « Inscription : 30 000 XAF avant le 1 février 2027 », ou en retard.
String feeNextLine(AppLocalizations l, FeeTranche t) {
  final date = t.dueDate == null ? '' : WinFormat.date(t.dueDate!);
  return t.late ? l.pfLateTranche(t.label, WinFormat.xaf(t.left), date) : l.pfNextTranche(t.label, WinFormat.xaf(t.left), date);
}

void _snack(BuildContext context, String text) =>
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

Future<bool> _confirm(BuildContext context, String title, String text, String action) async =>
    await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(title),
        content: Text(text),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(c.l10n.commonCancel)),
          TextButton(onPressed: () => Navigator.pop(c, true), child: Text(action)),
        ],
      ),
    ) ==
    true;

/// Frais de session de l'établissement en mode prépa (lot 3 étape 12, comme le
/// site) : frais encaissés retirables et retrait vers Mobile Money, sorties
/// récentes, puis une ligne par session ouvrant l'échéancier et les candidats.
class PrepaFeesScreen extends StatefulWidget {
  const PrepaFeesScreen({super.key});
  @override
  State<PrepaFeesScreen> createState() => _PrepaFeesScreenState();
}

class _PrepaFeesScreenState extends State<PrepaFeesScreen> {
  FeesOverview? _data;
  bool _error = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _error = false);
    try {
      final d = await PrepaFeesService.instance.overview();
      if (mounted) setState(() => _data = d);
    } catch (_) {
      if (mounted && _data == null) setState(() => _error = true);
    }
  }

  Future<void> _payout() async {
    final d = _data!;
    final l = context.l10n;
    final amount = TextEditingController();
    final phone = TextEditingController();
    var op = 'mtn';
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => StatefulBuilder(
        builder: (c, set) => AlertDialog(
          title: Text(l.pfPayoutTitle),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(l.pfWithdrawableHint(WinFormat.xaf(d.withdrawable))),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: op,
              decoration: InputDecoration(labelText: l.pfOperator),
              items: const [
                DropdownMenuItem(value: 'mtn', child: Text('MTN MoMo')),
                DropdownMenuItem(value: 'orange', child: Text('Orange Money')),
              ],
              onChanged: (v) => set(() => op = v ?? 'mtn'),
            ),
            TextField(controller: phone, keyboardType: TextInputType.phone, decoration: InputDecoration(labelText: l.pfPhone, hintText: '6XXXXXXXX')),
            TextField(controller: amount, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: l.pfAmount)),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.commonCancel)),
            TextButton(onPressed: () => Navigator.pop(c, true), child: Text(l.pfPayout)),
          ],
        ),
      ),
    );
    if (ok != true || !mounted) return;
    final n = int.tryParse(amount.text.replaceAll(RegExp(r'\D'), ''));
    if (n == null || n < d.minimumPayout) return _snack(context, l.pfPayoutMin(WinFormat.xaf(d.minimumPayout)));
    if (n > d.withdrawable) return _snack(context, l.pfPayoutOver(WinFormat.xaf(d.withdrawable)));
    if (!isMomo(phone.text)) return _snack(context, l.pfPhoneInvalid);
    try {
      await PrepaFeesService.instance.payout(operator: op, phone: momoDigits(phone.text), amount: n);
      if (!mounted) return;
      _snack(context, l.pfPayoutSent);
      await _load();
    } on PrepaFeesException catch (e) {
      if (mounted) _snack(context, e.message);
    }
  }

  Future<void> _open(FeeSession session) async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => PrepaSessionFeesScreen(session: session)));
    if (mounted) await _load();
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final d = _data;
    Widget body;
    if (_error) {
      body = WinErrorState(message: l.commonLoadError, onRetry: _load);
    } else if (d == null) {
      body = const WinLoading();
    } else {
      body = RefreshIndicator(
        onRefresh: _load,
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
          Text(l.pfSub, style: WinType.labelM(s.onMuted)),
          const SizedBox(height: 10),
          WinCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Icon(PhosphorIconsRegular.wallet, size: 18, color: s.primary),
                const SizedBox(width: 8),
                Expanded(child: Text(l.pfWithdrawable, style: WinType.titleS(s.onStrong))),
                Text(WinFormat.xaf(d.withdrawable), style: WinType.titleM(s.primary)),
              ]),
              const SizedBox(height: 4),
              Text(l.pfWalletHint(WinFormat.xaf(d.walletAvailable)), style: WinType.labelM(s.onMuted)),
              const SizedBox(height: 10),
              WinButton(l.pfPayout,
                  block: true,
                  variant: WinButtonVariant.outline,
                  icon: PhosphorIconsRegular.bank,
                  onTap: d.withdrawable >= d.minimumPayout ? _payout : null),
            ]),
          ),
          for (final p in d.payouts.take(5))
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: WinCard(
                child: Row(children: [
                  Expanded(
                    child: Text(
                        [
                          '${p.kind == 'refund' ? l.pfKindRefund : l.pfKindPayout} · ${WinFormat.xaf(p.amount)}',
                          if (p.createdAt != null) WinFormat.dateShort(p.createdAt!),
                        ].join(' · '),
                        style: WinType.labelM(s.onStrong)),
                  ),
                  WinBadge(_transfer(l, p.status),
                      color: p.status == 'completed'
                          ? BadgeColor.success
                          : p.status == 'failed' || p.status == 'cancelled'
                              ? BadgeColor.error
                              : BadgeColor.warn),
                ]),
              ),
            ),
          const SizedBox(height: 14),
          if (d.sessions.isEmpty) WinEmptyState(icon: PhosphorIconsRegular.money, title: l.pfNoSession, message: l.pfNoSessionText),
          for (final x in d.sessions)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: WinCard(
                onTap: () => _open(x),
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(x.name, style: WinType.titleS(s.onStrong)),
                      const SizedBox(height: 2),
                      Text(
                          x.installments.isEmpty
                              ? l.pfNoSchedule
                              : [
                                  l.pfPerCandidate(WinFormat.xaf(x.perCandidate)),
                                  l.pfCollected(WinFormat.xaf(x.collected), WinFormat.xaf(x.expected)),
                                ].join(' · '),
                          style: WinType.labelM(s.onMuted)),
                    ]),
                  ),
                  if (x.lateCandidates > 0) WinBadge(l.pfLateCount(x.lateCandidates), color: BadgeColor.error),
                  Icon(PhosphorIconsRegular.caretRight, size: 16, color: s.onMuted),
                ]),
              ),
            ),
        ]),
      );
    }
    return Scaffold(backgroundColor: s.bg, appBar: AppBar(title: Text(l.pfTitle)), body: SafeArea(child: body));
  }
}

String _transfer(AppLocalizations l, String status) => switch (status) {
      'completed' => l.pfTransferDone,
      'failed' => l.pfTransferFailed,
      'cancelled' => l.pfTransferCancelled,
      _ => l.pfTransferInProgress,
    };

/// Une session : échéancier (modifiable) et état de chaque candidat, avec
/// paiement noté hors ligne, retrait d'un paiement noté et remboursement d'un
/// paiement en ligne.
class PrepaSessionFeesScreen extends StatefulWidget {
  final FeeSession session;
  const PrepaSessionFeesScreen({super.key, required this.session});
  @override
  State<PrepaSessionFeesScreen> createState() => _PrepaSessionFeesScreenState();
}

class _PrepaSessionFeesScreenState extends State<PrepaSessionFeesScreen> {
  late FeeSession _session = widget.session;

  Future<void> _reload() async {
    try {
      final d = await PrepaFeesService.instance.overview();
      final fresh = d.sessions.where((x) => x.id == _session.id);
      if (mounted && fresh.isNotEmpty) setState(() => _session = fresh.first);
    } catch (_) {/* garde l'affichage */}
  }

  Future<void> _editSchedule() async {
    final saved = await Navigator.of(context)
        .push<bool>(MaterialPageRoute(builder: (_) => PrepaScheduleScreen(session: _session)));
    if (saved == true) await _reload();
  }

  Future<void> _record(FeeCandidate c) async {
    final l = context.l10n;
    final amount = TextEditingController();
    final note = TextEditingController();
    var method = 'cash';
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => AlertDialog(
          title: Text(l.pfRecordTitle(c.name)),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(
                controller: amount,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: l.pfAmount, hintText: l.pfUpTo(WinFormat.xaf(c.payable)))),
            DropdownButtonFormField<String>(
              initialValue: method,
              decoration: InputDecoration(labelText: l.pfMethodLabel),
              items: [for (final m in offlineMethods) DropdownMenuItem(value: m, child: Text(feeMethodLabel(l, m)))],
              onChanged: (v) => set(() => method = v ?? 'cash'),
            ),
            TextField(controller: note, maxLength: 300, decoration: InputDecoration(labelText: l.pfNote)),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.commonCancel)),
            TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.pfRecordSave)),
          ],
        ),
      ),
    );
    if (ok != true || !mounted) return;
    final n = int.tryParse(amount.text.replaceAll(RegExp(r'\D'), ''));
    if (n == null || n <= 0 || n > c.payable) return _snack(context, l.pfRecordInvalid(WinFormat.xaf(c.payable)));
    try {
      await PrepaFeesService.instance.recordOffline(_session.id,
          studentId: c.studentId, amount: n, method: method, note: note.text.trim().isEmpty ? null : note.text.trim());
      if (!mounted) return;
      _snack(context, l.pfRecorded);
      await _reload();
    } on PrepaFeesException catch (e) {
      if (mounted) _snack(context, e.message);
    }
  }

  Future<void> _remove(FeeCandidate c, FeePayment p) async {
    final l = context.l10n;
    if (!await _confirm(context, l.pfRemoveTitle, l.pfRemoveText(WinFormat.xaf(p.amount), c.name), l.pfRemove)) return;
    try {
      await PrepaFeesService.instance.removeOffline(p.id);
      await _reload();
    } on PrepaFeesException catch (e) {
      if (mounted) _snack(context, e.message);
    }
  }

  Future<void> _refund(FeeCandidate c, FeePayment p) async {
    final l = context.l10n;
    final reason = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.pfRefundTitle(WinFormat.xaf(p.amount), c.name)),
        content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(l.pfRefundText),
          TextField(controller: reason, maxLength: 300, decoration: InputDecoration(labelText: l.pfRefundReason)),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.commonCancel)),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.pfRefund)),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    if (reason.text.trim().isEmpty) return _snack(context, l.pfRefundReasonRequired);
    try {
      await PrepaFeesService.instance.refund(p.id, reason.text.trim());
      if (!mounted) return;
      _snack(context, l.pfRefundSent);
      await _reload();
    } on PrepaFeesException catch (e) {
      if (mounted) _snack(context, e.message);
    }
  }

  String _paymentLine(AppLocalizations l, FeePayment p) => [
        WinFormat.xaf(p.amount),
        feeMethodLabel(l, p.method) + (p.byParent ? ' (${l.pfByParent})' : ''),
        if (p.paidAt != null) WinFormat.dateShort(p.paidAt!),
        if (p.status == 'refunded') p.refundFailed ? l.pfRefundFailed : l.pfRefunded,
        if (p.status == 'pending') l.pfPendingShort,
      ].join(' · ');

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final x = _session;
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(x.name)),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _reload,
          child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
            WinCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l.pfScheduleTitle, style: WinType.titleS(s.onStrong)),
                const SizedBox(height: 4),
                if (x.installments.isEmpty) Text(l.pfNoSchedule, style: WinType.labelM(s.onMuted)),
                for (final t in x.installments)
                  Text('${t.label} · ${WinFormat.xaf(t.amount)} · ${t.dueDate == null ? '' : l.pfDueOn(WinFormat.date(t.dueDate!))}',
                      style: WinType.labelM(s.onStrong)),
                const SizedBox(height: 10),
                WinButton(x.installments.isEmpty ? l.pfSetSchedule : l.pfEditSchedule,
                    small: true, variant: WinButtonVariant.outline, icon: PhosphorIconsRegular.pencilSimple, onTap: _editSchedule),
              ]),
            ),
            if (x.installments.isNotEmpty && x.candidates.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: WinEmptyState(icon: PhosphorIconsRegular.users, title: l.pfNoCandidate, message: l.pfNoCandidateText),
              ),
            if (x.installments.isNotEmpty)
              for (final c in x.candidates)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: WinCard(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(children: [
                        Expanded(child: Text(c.name, style: WinType.titleS(s.onStrong))),
                        if (c.status.remaining <= 0)
                          WinBadge(l.pfAllPaid, color: BadgeColor.success)
                        else if (c.status.next?.late == true)
                          WinBadge(l.pfLate, color: BadgeColor.error),
                      ]),
                      Text(l.pfPaidOf(WinFormat.xaf(c.status.paid), WinFormat.xaf(c.status.total)), style: WinType.labelM(s.onStrong)),
                      if (c.status.next != null)
                        Text(feeNextLine(l, c.status.next!),
                            style: WinType.labelM(c.status.next!.late ? WinColors.error : s.onMuted)),
                      if (c.pending > 0) Text(l.pfPending(WinFormat.xaf(c.pending)), style: WinType.labelM(s.onMuted)),
                      for (final p in c.payments)
                        Row(children: [
                          Expanded(child: Text(_paymentLine(l, p), style: WinType.labelM(s.onMuted))),
                          if (!p.online)
                            IconButton(
                                tooltip: l.pfRemoveLabel(WinFormat.xaf(p.amount), c.name),
                                icon: const Icon(PhosphorIconsRegular.trash, size: 18),
                                onPressed: () => _remove(c, p)),
                          if (p.refundable) TextButton(onPressed: () => _refund(c, p), child: Text(l.pfRefund)),
                        ]),
                      if (c.payable > 0)
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton.icon(
                              onPressed: () => _record(c), icon: const Icon(PhosphorIconsRegular.plus), label: Text(l.pfRecord)),
                        ),
                    ]),
                  ),
                ),
          ]),
        ),
      ),
    );
  }
}

class _DraftTranche {
  final TextEditingController label;
  final TextEditingController amount;
  DateTime? due;
  _DraftTranche(String l, String a, this.due)
      : label = TextEditingController(text: l),
        amount = TextEditingController(text: a);
}

/// Échéancier d'une session : une ou plusieurs tranches (libellé, montant
/// entier en XAF, date limite), douze au plus.
class PrepaScheduleScreen extends StatefulWidget {
  final FeeSession session;
  const PrepaScheduleScreen({super.key, required this.session});
  @override
  State<PrepaScheduleScreen> createState() => _PrepaScheduleScreenState();
}

class _PrepaScheduleScreenState extends State<PrepaScheduleScreen> {
  late final List<_DraftTranche> _rows = [
    for (final t in widget.session.installments) _DraftTranche(t.label, t.amount.round().toString(), t.dueDate?.toLocal()),
  ];
  bool _busy = false;

  int get _total => _rows.fold(0, (a, r) => a + (int.tryParse(r.amount.text) ?? 0));

  void _add() {
    final l = context.l10n;
    setState(() => _rows.add(_DraftTranche(_rows.isEmpty ? l.pfDefaultFirst : l.pfDefaultNext(_rows.length + 1), '', null)));
  }

  Future<void> _pickDate(_DraftTranche r) async {
    final now = DateTime.now();
    final d = await showDatePicker(
        context: context,
        initialDate: r.due ?? now,
        firstDate: DateTime(now.year - 1),
        lastDate: DateTime(now.year + 3));
    if (d != null) setState(() => r.due = d);
  }

  Future<void> _save() async {
    final l = context.l10n;
    final ok = _rows.isNotEmpty &&
        _rows.every((r) => r.label.text.trim().isNotEmpty && (int.tryParse(r.amount.text) ?? 0) > 0 && r.due != null);
    if (!ok) return _snack(context, l.pfTrancheInvalid);
    setState(() => _busy = true);
    try {
      await PrepaFeesService.instance.setSchedule(widget.session.id, [
        for (final r in _rows) (label: r.label.text.trim(), amount: int.parse(r.amount.text), dueDate: r.due!),
      ]);
      if (!mounted) return;
      _snack(context, l.pfScheduleSaved);
      Navigator.of(context).pop(true);
    } on PrepaFeesException catch (e) {
      if (mounted) _snack(context, e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(l.pfScheduleTitle)),
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
          Text(widget.session.name, style: WinType.titleS(s.onStrong)),
          const SizedBox(height: 8),
          for (var k = 0; k < _rows.length; k++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: WinCard(
                child: Column(children: [
                  TextField(
                      controller: _rows[k].label,
                      maxLength: 100,
                      decoration: InputDecoration(labelText: l.pfTrancheLabel(k + 1))),
                  TextField(
                      controller: _rows[k].amount,
                      keyboardType: TextInputType.number,
                      onChanged: (_) => setState(() {}),
                      decoration: InputDecoration(labelText: l.pfTrancheAmount(k + 1))),
                  Row(children: [
                    Expanded(
                      child: TextButton.icon(
                          onPressed: () => _pickDate(_rows[k]),
                          icon: const Icon(PhosphorIconsRegular.calendarBlank),
                          label: Text(_rows[k].due == null ? l.pfPickDue : l.pfDueOn(WinFormat.date(_rows[k].due!)))),
                    ),
                    IconButton(
                        tooltip: l.pfRemoveTranche(k + 1),
                        icon: const Icon(PhosphorIconsRegular.trash),
                        onPressed: () => setState(() => _rows.removeAt(k))),
                  ]),
                ]),
              ),
            ),
          if (_rows.length < 12)
            WinButton(l.pfAddTranche, block: true, variant: WinButtonVariant.outline, icon: PhosphorIconsRegular.plus, onTap: _add),
          const SizedBox(height: 10),
          Text(l.pfTotal(WinFormat.xaf(_total)), style: WinType.titleS(s.onStrong)),
          const SizedBox(height: 10),
          WinButton(l.pfSaveSchedule, block: true, loading: _busy, onTap: _busy ? null : _save),
        ]),
      ),
    );
  }
}
