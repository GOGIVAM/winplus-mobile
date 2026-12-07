import 'timetable_screen.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../l10n/l10n.dart';
import '../services/api_client.dart';
import '../shell/shell_nav.dart';
import '../theme/win_colors.dart';
import '../theme/win_motion.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_widgets.dart';
import 'homework_screen.dart';
import 'institution_profile_screen.dart';
import 'license_screen.dart';
import 'mock_exams_screen.dart';
import 'student_directory_screen.dart';
import 'teachers_screen.dart';

/// Guide de démarrage selon le mode (03/12/2026, étape 1.3 du chantier des
/// trois modes), comme le site : les étapes viennent de
/// GET /institution/onboarding/checklist, calculées sur les données réelles ;
/// le vocabulaire suit le mode (classes, sessions, groupes). La carte
/// disparaît quand tout est fait.
class InstitutionGettingStartedCard extends StatefulWidget {
  const InstitutionGettingStartedCard({super.key});

  @override
  State<InstitutionGettingStartedCard> createState() =>
      _InstitutionGettingStartedCardState();
}

class _InstitutionGettingStartedCardState
    extends State<InstitutionGettingStartedCard> {
  String _mode = 'ecole';
  List<({String key, bool done})>? _steps;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final res =
          await ApiClient.instance.dio.get('/institution/onboarding/checklist');
      final body = res.data;
      final data = body is Map && body['data'] is Map ? body['data'] as Map : const {};
      final steps = (data['steps'] as List? ?? [])
          .whereType<Map>()
          .map((s) => (key: '${s['key']}', done: s['done'] == true))
          .toList();
      if (mounted) {
        setState(() {
          _mode = (data['mode'] as String?) ?? 'ecole';
          _steps = steps;
        });
      }
    } catch (_) {
      // Guide facultatif : rien n'est affiché si le serveur ne répond pas.
    }
  }

  String _title(AppLocalizations l, String key) => switch ((key, _mode)) {
        ('profile', _) => l.instStartProfile,
        ('groups', 'prepa') => l.instStartGroupsPrepa,
        ('groups', 'tutorat') => l.instStartGroupsTutoring,
        ('groups', _) => l.instStartGroupsSchool,
        ('students', 'prepa') => l.instStartStudentsPrepa,
        ('students', _) => l.instStartStudents,
        ('teachers', 'prepa') => l.instStartTeachersPrepa,
        ('teachers', _) => l.instStartTeachers,
        ('timetable', 'tutorat') => l.instStartTimetableTutoring,
        ('timetable', _) => l.instStartTimetable,
        ('homework', _) => l.instStartHomework,
        ('mockExams', _) => l.instStartMockExams,
        ('license', _) => l.instStartLicense,
        _ => key,
      };

  /// Écran à ouvrir ; null quand l'étape se fait ailleurs (onglet ou site).
  VoidCallback? _open(String key) {
    void push(Widget w) =>
        Navigator.push(context, WinPageRoute(builder: (_) => w));
    return switch (key) {
      'profile' => () => push(const InstitutionProfileScreen()),
      'groups' => () => ShellNav.go(context, 1),
      'students' => () => push(const StudentDirectoryScreen()),
      'teachers' => () => push(const InstitutionTeachersScreen()),
      'timetable' => () => push(const InstitutionTimetableScreen()),
      'homework' => () => push(const InstitutionHomeworkScreen()),
      'mockExams' => () => push(const MockExamsScreen()),
      'license' => () => push(const LicenseScreen()),
      _ => null,
    };
  }

  @override
  Widget build(BuildContext context) {
    final steps = _steps;
    if (steps == null || steps.isEmpty || steps.every((s) => s.done)) {
      return const SizedBox.shrink();
    }
    final s = WinTheme.of(context);
    final l = context.l10n;
    final done = steps.where((x) => x.done).length;
    final next = steps.firstWhere((x) => !x.done).key;
    final title = switch (_mode) {
      'prepa' => l.instStartTitlePrepa,
      'tutorat' => l.instStartTitleTutoring,
      _ => l.instStartTitleSchool,
    };
    return WinCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: WinType.labelM(s.onStrong)),
        const SizedBox(height: 2),
        Text(l.instStartProgress(done, steps.length), style: WinType.bodyS(s.onMuted)),
        const SizedBox(height: 10),
        for (final st in steps)
          InkWell(
            onTap: st.done ? null : _open(st.key),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(children: [
                Icon(
                  st.done ? PhosphorIconsFill.checkCircle : PhosphorIconsRegular.circle,
                  size: 20,
                  color: st.done
                      ? WinColors.success
                      : (st.key == next ? s.primary : s.onFaint),
                ),
                const SizedBox(width: 10),
                Expanded(
                    child: Text(_title(l, st.key),
                        style: WinType.bodyM(st.done ? s.onMuted : s.onStrong))),
                if (!st.done && _open(st.key) != null)
                  Icon(PhosphorIconsRegular.caretRight, size: 16, color: s.onFaint),
              ]),
            ),
          ),
      ]),
    );
  }
}
