import '../l10n/class_levels.dart';
import 'package:flutter/material.dart';
import '../services/institution_service.dart';
import '../theme/win_colors.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import '../widgets/win_widgets.dart';
import '../l10n/l10n.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../widgets/win_screen.dart';
import 'invite_codes_screen.dart';

class StudentDirectoryScreen extends StatefulWidget {
  const StudentDirectoryScreen({super.key});
  @override
  State<StudentDirectoryScreen> createState() => _StudentDirectoryScreenState();
}

class _StudentDirectoryScreenState extends State<StudentDirectoryScreen> {
  int? _institutionId;
  List<ApiInstitutionStudent> _students = [];
  ApiInstitutionKpis? _kpis;
  // Nombre de classes de l'établissement, donné avec la liste des élèves.
  int? _groupCount;
  bool _loading = true;
  bool _addLoading = false;
  String _query = '';
  String _addEmail = '';
  String _addLevel = '';
  String _addGroup = '';
  String? _addError;
  String? _addSuccess;

  final _emailCtrl = TextEditingController();
  final _levelCtrl = TextEditingController();
  final _groupCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _levelCtrl.dispose();
    _groupCtrl.dispose();
    super.dispose();
  }

  bool _failed = false;

  Future<void> _load() async {
    if (_failed) setState(() { _failed = false; _loading = true; });
    final id = _institutionId ??
        await InstitutionService.instance.getMyInstitutionId();
    if (id == null) {
      if (mounted) {
        setState(() => _loading = false);
      }
      return;
    }
    final List<Object?> results;
    try {
      results = await Future.wait([
        InstitutionService.instance
            .getStudentDirectoryPage(id, q: _query.isEmpty ? null : _query),
        InstitutionService.instance.getInstitutionKpis(id),
      ]);
    } catch (_) {
      // Lot 8 : panne du serveur, plus de chargement sans fin.
      if (mounted) setState(() { _loading = false; _failed = true; });
      return;
    }
    if (mounted) {
      setState(() {
        _institutionId = id;
        final page = results[0] as ApiStudentDirectoryPage;
        _students = page.students;
        _groupCount = page.groupCount ?? _groupCount;
        _kpis = results[1] as ApiInstitutionKpis;
        _loading = false;
      });
    }
  }

  Future<void> _search(String q) async {
    setState(() => _query = q);
    if (_institutionId == null) return;
    final students = await InstitutionService.instance
        .getStudentDirectory(_institutionId!, q: q.isEmpty ? null : q);
    if (mounted) {
      setState(() => _students = students);
    }
  }

  Future<void> _addStudent() async {
    if (_addEmail.trim().isEmpty) {
      setState(() => _addError = context.l10n.instDirEmailRequired);
      return;
    }
    setState(() {
      _addLoading = true;
      _addError = null;
      _addSuccess = null;
    });
    final ok = await InstitutionService.instance.addInstitutionStudent(
      _institutionId!,
      _addEmail.trim(),
      level: _addLevel.trim().isEmpty ? null : _addLevel.trim(),
      group: _addGroup.trim().isEmpty ? null : _addGroup.trim(),
    );
    if (!mounted) return;
    if (ok) {
      _emailCtrl.clear();
      _levelCtrl.clear();
      _groupCtrl.clear();
      setState(() {
        _addEmail = '';
        _addLevel = '';
        _addGroup = '';
        _addLoading = false;
        _addSuccess = L10n.current.instDirAddSuccess;
      });
      await _load();
    } else {
      setState(() {
        _addLoading = false;
        _addError = L10n.current.instDirAddError;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(
        backgroundColor: s.bg,
        elevation: 0,
        leading: IconButton(
          icon: Icon(PhosphorIconsRegular.arrowLeft, color: s.onStrong),
          onPressed: () => Navigator.pop(context),
        ),
        title:
            Text(context.l10n.instDirTitle, style: WinType.headlineS(s.onStrong)),
        actions: [
          // Lot 5 (16d) : codes d'accès des élèves importés sans compte.
          IconButton(
            tooltip: context.l10n.invTitle,
            icon: Icon(PhosphorIconsRegular.key, color: s.onStrong),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const InviteCodesScreen())),
          ),
        ],
      ),
      body: _failed
          ? WinErrorState(message: context.l10n.commonLoadError, onRetry: _load)
          : _loading
          ? const WinLoading()
          : _institutionId == null
              ? Center(
                  child: Text(context.l10n.instDirNoInstitution,
                      style: WinType.bodyM(s.onMuted)))
              : Column(children: [
                  // KPIs
                  if (_kpis != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                      child: Row(children: [
                        _KpiCard(
                            label: context.l10n.instDirStudents,
                            value: '${_kpis!.totalStudents}',
                            s: s),
                        const SizedBox(width: 8),
                        _KpiCard(
                            label: context.l10n.instDirActive,
                            value: '${_kpis!.activeStudents}',
                            s: s),
                        const SizedBox(width: 8),
                        _KpiCard(
                            label: context.l10n.instDirAvg,
                            value: WinFormat.grade20(_kpis!.averageScore),
                            s: s),
                        const SizedBox(width: 8),
                        _KpiCard(
                            label: context.l10n.shellTabGroups,
                            value: _groupCount == null
                                ? WinFormat.none
                                : '$_groupCount',
                            s: s),
                      ]),
                    ),
                  // Add student form
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(context.l10n.teacherClassAddStudent,
                              style: WinType.titleM(s.onStrong)),
                          const SizedBox(height: 8),
                          Row(children: [
                            Expanded(
                                child: _buildTextField(s, _emailCtrl, context.l10n.email,
                                    (v) => _addEmail = v)),
                            const SizedBox(width: 8),
                            SizedBox(
                                width: 90,
                                child: _buildTextField(s, _levelCtrl, context.l10n.commonLevel,
                                    (v) => _addLevel = v)),
                            const SizedBox(width: 8),
                            SizedBox(
                                width: 90,
                                child: _buildTextField(s, _groupCtrl, context.l10n.instDirGroup,
                                    (v) => _addGroup = v)),
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: _addLoading ? null : _addStudent,
                              child: Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                    color: s.primary, shape: BoxShape.circle),
                                alignment: Alignment.center,
                                child: _addLoading
                                    ? const SizedBox(
                                        width: 14,
                                        height: 14,
                                        child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white))
                                    : Icon(PhosphorIconsRegular.plus,
                                        size: 20, color: s.onPrimary),
                              ),
                            ),
                          ]),
                          if (_addError != null)
                            Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(_addError!,
                                    style: WinType.labelM(WinColors.error))),
                          if (_addSuccess != null)
                            Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(_addSuccess!,
                                    style: WinType.labelM(WinColors.success))),
                        ]),
                  ),
                  const SizedBox(height: 10),
                  // Search
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: TextField(
                      onChanged: _search,
                      decoration: InputDecoration(
                        hintText: context.l10n.instDirSearchHint,
                        hintStyle: WinType.bodyS(s.onFaint),
                        prefixIcon:
                            Icon(PhosphorIconsRegular.magnifyingGlass, size: 20, color: s.onFaint),
                        filled: true,
                        fillColor: s.surface2,
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 12),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(WinRadii.md),
                            borderSide: BorderSide(color: s.outline)),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(WinRadii.md),
                            borderSide: BorderSide(color: s.outline)),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(WinRadii.md),
                            borderSide: BorderSide(color: s.primary, width: 2)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                          context.l10n.instDirCount(_students.length),
                          style: WinType.labelM(s.onMuted)),
                    ),
                  ),
                  Expanded(
                    child: _students.isEmpty
                        ? WinEmptyState(title: context.l10n.instDirNoStudent)
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                            itemCount: _students.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 8),
                            itemBuilder: (_, i) =>
                                _StudentRow(student: _students[i], s: s),
                          ),
                  ),
                ]),
    );
  }

  Widget _buildTextField(WinScheme s, TextEditingController ctrl, String hint,
      ValueChanged<String> onChanged) {
    return TextField(
      controller: ctrl,
      onChanged: onChanged,
      style: WinType.bodyS(s.onStrong),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: WinType.bodyS(s.onFaint),
        filled: true,
        fillColor: s.surface2,
        contentPadding:
            const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(WinRadii.sm),
            borderSide: BorderSide(color: s.outline)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(WinRadii.sm),
            borderSide: BorderSide(color: s.outline)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(WinRadii.sm),
            borderSide: BorderSide(color: s.primary, width: 2)),
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String label;
  final String value;
  final WinScheme s;
  const _KpiCard({required this.label, required this.value, required this.s});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: s.surface,
          border: Border.all(color: s.outline),
          borderRadius: BorderRadius.circular(WinRadii.md),
        ),
        child: Column(children: [
          Text(value, style: WinType.archivo(size: 18, color: s.primary)),
          Text(label, style: WinType.labelM(s.onMuted)),
        ]),
      ),
    );
  }
}

class _StudentRow extends StatelessWidget {
  final ApiInstitutionStudent student;
  final WinScheme s;
  const _StudentRow({required this.student, required this.s});

  @override
  Widget build(BuildContext context) {
    final score = student.averageScore;
    final scoreColor = score == null
        ? s.onFaint
        : score >= 70
            ? WinColors.success
            : score >= 50
                ? WinColors.warn
                : WinColors.error;

    return WinCard(
      padding: const EdgeInsets.all(12),
      child: Row(children: [
        WinAvatar(student.fullName.isEmpty ? student.email : student.fullName,
            size: 40),
        const SizedBox(width: 12),
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
            student.fullName.isEmpty ? student.email : student.fullName,
            style: WinType.titleM(s.onStrong),
          ),
          Text(
            [
              if (student.level != null) ClassLevels.label(student.level),
              if (student.group != null) student.group!
            ].join(' · '),
            style: WinType.labelM(s.onMuted),
          ),
          if (student.matricule != null)
            Text(student.matricule!, style: WinType.labelM(s.onFaint)),
        ])),
        if (score != null) ...[
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(WinFormat.grade20(score),
                style: WinType.archivo(size: 14, color: scoreColor)),
            const SizedBox(height: 4),
            SizedBox(
              width: 60,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(WinRadii.full),
                child: LinearProgressIndicator(
                  value: score / 100,
                  minHeight: 4,
                  backgroundColor: s.outline2,
                  valueColor: AlwaysStoppedAnimation(scoreColor),
                ),
              ),
            ),
          ]),
          const SizedBox(width: 10),
        ],
        Icon(
          student.isActive ? PhosphorIconsFill.circle : PhosphorIconsRegular.circle,
          size: 10,
          color: student.isActive ? WinColors.success : s.onFaint,
        ),
      ]),
    );
  }
}
