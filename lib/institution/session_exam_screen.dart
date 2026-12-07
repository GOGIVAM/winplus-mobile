import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../l10n/l10n.dart';
import '../services/concours_service.dart';
import '../services/exam_coach_service.dart';
import '../services/institution_service.dart';
import '../services/session_exam.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_screen.dart';
import '../widgets/win_widgets.dart';

/// Compte à rebours d'un examen : « J-185 », « Jour de l'examen », « Examen
/// passé » ; vide sans date.
String sessionExamCountdown(AppLocalizations l, SessionExam e, [DateTime? today]) {
  final n = e.daysLeft(today);
  if (n == null) return '';
  if (n > 0) return l.prepDaysLeft(n);
  return n == 0 ? l.prepExamToday : l.prepExamPast;
}

/// Ligne d'une session : « Baccalauréat C · J-185 · 6 juin 2027 ».
String sessionExamLine(AppLocalizations l, SessionExam? e) {
  if (e == null) return l.prepNoExam;
  return [
    e.title,
    sessionExamCountdown(l, e),
    if (e.date != null) WinFormat.date(e.day!),
  ].where((t) => t.isNotEmpty).join(' · ');
}

/// Examen visé par une session de prépa (lot 3 étape 9, comme le site) :
/// examen dans la liste, concours précis du calendrier (sa date remplit le
/// champ) et date. « Aucun examen » retire l'examen. Revient avec true une
/// fois enregistré.
class SessionExamScreen extends StatefulWidget {
  final ApiGroup group;
  const SessionExamScreen({super.key, required this.group});

  @override
  State<SessionExamScreen> createState() => _SessionExamScreenState();
}

class _SessionExamScreenState extends State<SessionExamScreen> {
  String? _type;
  int? _concours;
  DateTime? _date;
  List<ConcoursEvent>? _events;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final e = widget.group.exam;
    _type = e?.type;
    _concours = e?.concoursEventId;
    _date = e?.day;
    ConcoursService.instance.events().then((m) {
      final today = DateTime.now();
      final list = m.values
          .where((c) => c.examDate == null || !c.examDate!.isBefore(DateTime(today.year, today.month, today.day)))
          .toList()
        ..sort((a, b) => (a.examDate ?? DateTime(9999)).compareTo(b.examDate ?? DateTime(9999)));
      if (mounted) setState(() => _events = list);
    }).catchError((_) {
      if (mounted) setState(() => _events = const []);
    });
  }

  void _chooseConcours(ConcoursEvent c) => setState(() {
        _concours = c.id;
        final d = c.examDate;
        if (d != null) _date = DateTime(d.year, d.month, d.day);
      });

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final d = await showDatePicker(
        context: context,
        initialDate: _date ?? now,
        firstDate: DateTime(now.year - 1, now.month, now.day),
        lastDate: DateTime(now.year + 5, now.month, now.day));
    if (d != null && mounted) setState(() => _date = d);
  }

  Future<void> _save() async {
    final l = context.l10n;
    if (_type != null && _date == null && _concours == null) {
      setState(() => _error = l.prepNeedDate);
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await InstitutionService.instance.setGroupExam(widget.group.id,
          examType: _type,
          examDate: _type == null ? null : _date,
          concoursEventId: _type == 'CONCOURS' ? _concours : null);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.prepSaved)));
      Navigator.of(context).pop(true);
    } on SessionExamException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final events = _events;
    Widget label(String t) => Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 6),
          child: Text(t, style: WinType.labelM(s.onStrong)),
        );
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(title: Text(l.prepExamTarget)),
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
          Text(widget.group.name, style: WinType.titleM(s.onStrong)),
          label(l.prepExamTarget),
          Wrap(spacing: 8, runSpacing: 6, children: [
            WinChip(l.prepExamNone, active: _type == null, onTap: () => setState(() => _type = null)),
            for (final c in SessionExam.codes)
              WinChip(examTypeLabel(c), active: _type == c, onTap: () => setState(() => _type = c)),
          ]),
          if (_type == 'CONCOURS') ...[
            label(l.prepConcours),
            if (events == null)
              const WinLoading()
            else if (events.isEmpty)
              Text(l.prepConcoursEmpty, style: WinType.bodyM(s.onMuted))
            else
              Wrap(spacing: 8, runSpacing: 6, children: [
                for (final c in events)
                  WinChip('${c.name(lang)} ${c.year}', active: _concours == c.id, onTap: () => _chooseConcours(c)),
              ]),
          ],
          if (_type != null) ...[
            label(l.prepExamDate),
            WinCard(
              padding: EdgeInsets.zero,
              child: ListTile(
                leading: const Icon(PhosphorIconsRegular.calendarBlank),
                title: Text(_date == null ? l.prepChooseDate : WinFormat.date(_date!)),
                onTap: _pickDate,
              ),
            ),
          ],
          if (_error != null) ...[
            const SizedBox(height: 10),
            WinAlert(_error!, type: BadgeColor.error),
          ],
          const SizedBox(height: 16),
          WinButton(l.prepSave, block: true, loading: _saving, onTap: _saving ? null : _save),
        ]),
      ),
    );
  }
}
