import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../l10n/l10n.dart';
import '../services/api_client.dart';
import '../services/connectivity_service.dart';
import '../theme/win_colors.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_widgets.dart';

/// « J'ai un code d'établissement » (03/12/2026, étape 1.2 du chantier des
/// trois modes), comme le site : l'élève ou le parent saisit le code personnel
/// remis par son école, sa prépa ou son groupe de tutorat
/// (POST /institution-invites/claim). L'élève est rattaché et placé dans sa
/// classe ; le parent est relié à son enfant.
class InstitutionCodeCard extends StatefulWidget {
  final VoidCallback? onClaimed;
  const InstitutionCodeCard({super.key, this.onClaimed});

  @override
  State<InstitutionCodeCard> createState() => _InstitutionCodeCardState();
}

class _InstitutionCodeCardState extends State<InstitutionCodeCard> {
  final _ctrl = TextEditingController();
  bool _busy = false;
  String? _error;

  String get _code =>
      _ctrl.text.toUpperCase().replaceAll(RegExp('[^A-Z0-9]'), '');

  Future<void> _submit() async {
    if (_code.length != 8 || _busy) return;
    final l = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      requireOnline();
      final res = await ApiClient.instance.dio
          .post('/institution-invites/claim', data: {'code': _code});
      final body = res.data;
      final d = body is Map && body['data'] is Map ? body['data'] as Map : const {};
      final inst = (d['institutionName'] as String?) ?? '';
      final msg = d['joinedAs'] == 'parent'
          ? l.instCodeParentDone((d['studentName'] as String?) ?? '', inst)
          : l.instCodeStudentDone(inst, (d['groupName'] as String?) ?? '');
      _ctrl.clear();
      messenger.showSnackBar(SnackBar(content: Text(msg)));
      widget.onClaimed?.call();
    } on DioException catch (e) {
      final data = e.response?.data;
      final err = data is Map ? data['error'] : null;
      setState(() => _error = err is String && err.isNotEmpty ? err : l.instCodeError);
    } catch (_) {
      setState(() => _error = l.instCodeError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    return WinCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(PhosphorIconsDuotone.key, color: s.primary),
          const SizedBox(width: 10),
          Expanded(child: Text(l.instCodeTitle, style: WinType.labelM(s.onStrong))),
        ]),
        const SizedBox(height: 6),
        Text(l.instCodeHint, style: WinType.bodyS(s.onMuted)),
        const SizedBox(height: 12),
        WinTextField(
          label: l.instCodeLabel,
          hint: 'ABCD2345',
          controller: _ctrl,
          onChanged: (_) => setState(() {}),
        ),
        if (_error != null) ...[
          const SizedBox(height: 8),
          Text(_error!, style: WinType.bodyS(WinColors.error)),
        ],
        const SizedBox(height: 12),
        WinButton(
          l.instCodeSubmit,
          block: true,
          loading: _busy,
          onTap: _code.length == 8 && !_busy ? _submit : null,
        ),
      ]),
    );
  }
}
