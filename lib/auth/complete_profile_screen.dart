import '../widgets/win_screen.dart';
import '../l10n/class_levels.dart';
import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import '../theme/win_motion.dart';
import '../data/reference_data.dart';
import '../data/models.dart';
import '../data/study_catalog.dart';
import '../services/session_manager.dart';
import '../services/user_service.dart';
import '../theme/win_theme.dart';
import '../theme/win_colors.dart';
import '../theme/win_typography.dart';
import '../widgets/win_widgets.dart';
import '../widgets/win_mascot.dart';
import 'onboarding_success_screen.dart';
import '../services/institution_profile_service.dart';
import '../institution/institution_profile_screen.dart' show institutionTypeLabel;
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// Complétion de profil après vérification d'email. Le contenu s'adapte au
/// rôle du compte (student/teacher/parent/institution)  un professeur n'a
/// pas de "niveau scolaire actuel", il déclare plutôt ce qu'il enseigne
/// (US-PRO-02, professeur_complete.md). Persisté via PUT /users/profile
/// (UserService.updateProfile) au lieu de rester purement local.
class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});
  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  WinRole? _role;
  bool _loadingRole = true;

  @override
  void initState() {
    super.initState();
    _loadRole();
  }

  Future<void> _loadRole() async {
    final roleStr = await SessionManager.getUserRole();
    final role = WinRole.values.firstWhere(
      (r) => r.name == roleStr,
      orElse: () => WinRole.student,
    );
    if (mounted)
      setState(() {
        _role = role;
        _loadingRole = false;
      });
  }

  @override
  Widget build(BuildContext context) {
    if (_loadingRole) {
      final s = WinTheme.of(context);
      return Scaffold(
        backgroundColor: s.bg,
        body: const Center(child: WinLoadingState()),
      );
    }

    // Établissement (03/12/2026) : inscription autonome avec choix du mode ;
    // un compte déjà rattaché va directement à l'écran de succès.
    if (_role == WinRole.institution) {
      return const _InstitutionProfileWizard();
    }

    // Module 15 (lot 6) : le parent a désormais son propre onboarding
    // (objectif pour l'enfant + préférence de suivi), parité avec le web
    // (CompleteProfile.tsx, ParentOnboarding). Avant ce module, il sautait
    // directement à l'écran de succès, par choix produit non documenté
    // ailleurs qu'en commentaire de code.
    if (_role == WinRole.parent) {
      return const _ParentProfileWizard();
    }

    return _role == WinRole.teacher
        ? const _TeacherProfileWizard()
        : const _StudentProfileWizard();
  }
}

/* ═══════════════════════════════════════════════════════════════════════
   Élève et étudiant : le même parcours que le site (CompleteProfile.tsx et
   la fenêtre de classe, composant ClassPath) : enseignement, parcours du
   supérieur, classe, série ou filière, puis objectif.

   Les classes et le catalogue des filières viennent de
   data/study_catalog.dart, généré depuis les sources du site : les valeurs
   enregistrées (« Terminale C », « Licence 2 », « Génie civil ») sont donc
   les mêmes sur le site et sur mobile. Une école d'ingénieurs compte deux
   ans de cycle préparatoire puis trois ans de spécialité.
   ═══════════════════════════════════════════════════════════════════════ */

class _StudentProfileWizard extends StatefulWidget {
  const _StudentProfileWizard();
  @override
  State<_StudentProfileWizard> createState() => _StudentProfileWizardState();
}

class _PathOption {
  final String id;
  final String fr;
  final String en;
  final String hintFr;
  final String hintEn;
  final IconData icon;
  const _PathOption(this.id, this.fr, this.en, this.hintFr, this.hintEn, this.icon);
}

class _StudentProfileWizardState extends State<_StudentProfileWizard> {
  static const _concoursLevel = 'Préparation Concours';

  static const _systems = [
    _PathOption('primaire', 'Primaire', 'Primary', 'CM1, CM2, Class 5 et Class 6',
        'CM1, CM2, Class 5 and Class 6', Icons.backpack_outlined),
    _PathOption('general', 'Enseignement général', 'General education',
        'De la 6ème à la Terminale', 'From 6ème to Terminale', Icons.menu_book_outlined),
    _PathOption('technique', 'Enseignement technique', 'Technical education',
        'CAP, séries F, G et industrielles', 'CAP, F, G and industrial series', Icons.build_outlined),
    _PathOption('anglo', 'Sous-système anglophone', 'English-speaking sub-system',
        'Form 1 à Upper Sixth, GCE', 'Form 1 to Upper Sixth, GCE', Icons.translate_outlined),
    _PathOption('superieur', 'Enseignement supérieur', 'Higher education',
        'Université, écoles, BTS, HND', 'University, schools, BTS, HND', Icons.school_outlined),
    _PathOption('concours', 'Objectif concours', 'Competitive exam',
        'Je prépare un concours, sans classe', 'I am preparing a competitive exam, with no class',
        Icons.emoji_events_outlined),
  ];

  static const _trackHints = {
    'universite': ['Licence, Master, Doctorat (LMD)', 'Bachelor, Master, PhD'],
    'ingenieur': ['2 ans de prépa, puis 3 ans de spécialité', '2 preparatory years, then 3 years of specialisation'],
    'court': ['Deux ans, diplôme professionnel', 'Two years, vocational diploma'],
    'sante': ['Médecine, pharmacie, soins', 'Medicine, pharmacy, nursing'],
  };
  static const _trackIcons = {
    'universite': Icons.school_outlined,
    'ingenieur': Icons.settings_outlined,
    'court': Icons.work_outline,
    'sante': Icons.medical_services_outlined,
  };
  static const _domainIcons = <String, IconData>{
    'atom': Icons.science_outlined,
    'cpu': Icons.memory_outlined,
    'code': Icons.code,
    'stethoscope': Icons.medical_services_outlined,
    'heart': Icons.monitor_heart_outlined,
    'scale': Icons.balance_outlined,
    'trending': Icons.trending_up,
    'languages': Icons.translate_outlined,
    'users': Icons.groups_outlined,
    'megaphone': Icons.campaign_outlined,
    'school': Icons.school_outlined,
    'sprout': Icons.spa_outlined,
    'leaf': Icons.eco_outlined,
    'ruler': Icons.architecture_outlined,
    'sigma': Icons.functions,
    'building': Icons.apartment_outlined,
    'zap': Icons.bolt_outlined,
    'cog': Icons.settings_outlined,
    'flask': Icons.biotech_outlined,
    'mountain': Icons.terrain_outlined,
    'chart': Icons.bar_chart_outlined,
    'briefcase': Icons.work_outline,
    'wrench': Icons.build_outlined,
    'utensils': Icons.restaurant_outlined,
  };
  static const _primaryLevels = ['CM1', 'CM2', 'Class 5', 'Class 6'];
  static const _generalSeries = {
    'A': ['Lettres', 'Arts'],
    'C': ['Maths et sciences physiques', 'Maths and physical sciences'],
    'D': ['Maths et sciences naturelles', 'Maths and natural sciences'],
    'E': ['Maths et technique', 'Maths and technology'],
    'TI': ['Technologies de l’information', 'Information technology'],
  };
  /// Examen préparé dans une classe : proposé comme objectif.
  static const _examOf = <String, String>{
    '6e': 'BEPC', '5e': 'BEPC', '4e': 'BEPC', '3e': 'BEPC',
    '2nde': 'Probatoire', '1ere': 'Probatoire', 'tle': 'Baccalauréat',
    'tc1': 'CAP', 'tc2': 'CAP', 'tc3': 'CAP', 'tc4': 'CAP',
    'tc2nde': 'Probatoire technique', 'tc1ere': 'Probatoire technique', 'tctle': 'Baccalauréat technique',
    'f1': 'GCE O Level', 'f2': 'GCE O Level', 'f3': 'GCE O Level', 'f4': 'GCE O Level', 'f5': 'GCE O Level',
    'ls': 'GCE A Level', 'us': 'GCE A Level',
    'tf1': 'CAP', 'tf2': 'CAP', 'tf3': 'CAP', 'tf4': 'CAP',
  };
  static const _concours = [
    'ENSP Yaoundé', 'ENSPM Maroua', 'FMSB', 'ENS Yaoundé', 'ENS Bambili', 'ENSET Douala', 'ENAM', 'IRIC',
    'ESSTIC', 'ESSEC Douala', 'IUT Douala', 'IUT Ngaoundéré', 'FASA Dschang', 'EGEM Meiganga', 'ENIEG',
    'IDE / IMSP', 'EMIA', 'Police nationale', 'Gendarmerie', 'Douanes', 'Trésor / MINFI', 'Impôts',
  ];

  String _step = 'system';
  String? _system, _track, _primary, _series, _objectif;
  StudyLevel? _level;
  StudyDomain? _domain;
  String _filiere = '';
  String _query = '';
  bool _saving = false;
  final _otherFiliereCtrl = TextEditingController();
  final _otherObjectifCtrl = TextEditingController();
  // Décision 15.3 (arbitrages lot 7, 2026-10-08) : facultative, jamais
  // bloquante (_canContinue n'en dépend pas), demandée à la dernière étape,
  // parité avec le site (CompleteProfile.tsx).
  DateTime? _dateOfBirth;

  @override
  void dispose() {
    _otherFiliereCtrl.dispose();
    _otherObjectifCtrl.dispose();
    super.dispose();
  }

  String _t(String fr, String en) => L10n.isEn ? en : fr;
  bool get _higher => _system == 'superieur';
  bool get _needsSeries => _level != null && _level!.series.isNotEmpty;

  /// Étapes du parcours, selon les réponses déjà données.
  List<String> get _steps {
    final out = <String>['system'];
    if (_system != 'concours') {
      if (_higher) out.add('track');
      out.add('level');
      if (_higher) {
        out.add('filiere');
      } else if (_system != 'primaire' && _system != null && (_level == null || _needsSeries)) {
        out.add('series');
      }
    }
    out.add('objective');
    return out;
  }

  bool _answered(String step) => switch (step) {
        'system' => _system != null,
        'track' => _track != null,
        'level' => _system == 'primaire' ? _primary != null : _level != null,
        'series' => _level != null && (!_needsSeries || _series != null),
        'filiere' => _filiere.trim().isNotEmpty,
        _ => _objectifValue.isNotEmpty,
      };

  bool get _canContinue => _answered(_step);

  String get _objectifValue =>
      _objectif == 'Autre' ? _otherObjectifCtrl.text.trim() : (_objectif ?? '');

  /// Niveau enregistré sur le profil : « Terminale C », « Licence 2 », « CM2 ».
  String get _profileLevel {
    if (_system == 'concours') return _concoursLevel;
    if (_system == 'primaire') return _primary ?? '';
    final label = _level?.label ?? '';
    return _needsSeries && _series != null ? '$label $_series' : label;
  }

  /// Série ou filière enregistrée sur le profil, dans la même forme que le site.
  String get _specialization {
    if (_system == 'concours') return _concoursLevel;
    if (_higher) return _filiere.trim();
    if (_needsSeries && _series != null) {
      final name = studySeriesLabels[_series];
      return name != null ? '$_series · $name' : 'Série $_series';
    }
    return '';
  }

  void _goTo(String step) => setState(() {
        _step = step;
        _query = '';
      });

  void _back() {
    if (_step == 'filiere' && _domain != null && _query.isEmpty) {
      final domains = studyDomainsFor(_level!);
      if (domains.length > 1) {
        setState(() => _domain = null);
        return;
      }
    }
    final i = _steps.indexOf(_step);
    if (i > 0) _goTo(_steps[i - 1]);
  }

  /// Une autre classe remet à zéro ce qui en dépend.
  void _resetAfter({bool track = true}) {
    if (track) _track = null;
    _level = null;
    _primary = null;
    _series = null;
    _filiere = '';
    _domain = null;
    _objectif = null;
  }

  void _pickSystem(String id) => setState(() {
        if (_system != id) {
          _system = id;
          _resetAfter();
        }
        _step = id == 'concours' ? 'objective' : (id == 'superieur' ? 'track' : 'level');
      });

  void _pickTrack(String id) => setState(() {
        if (_track != id) {
          _track = id;
          _resetAfter(track: false);
        }
        _step = 'level';
      });

  void _pickLevel(StudyLevel level) => setState(() {
        if (_level?.id != level.id) {
          if (!level.series.contains(_series)) _series = null;
          final keep = _filiere.isNotEmpty &&
              studyDomainsFor(level).any((d) => d.items.any((f) => f.fr == _filiere));
          if (!keep) {
            _filiere = '';
            _domain = null;
          }
          _level = level;
          _objectif = null;
        }
        _step = level.track != null ? 'filiere' : (level.series.isNotEmpty ? 'series' : 'objective');
      });

  void _pickFiliere(String value) => setState(() {
        _filiere = value.trim();
        _objectif = null;
        _query = '';
        _step = 'objective';
      });

  Future<void> _next() async {
    if (_step != 'objective') {
      final i = _steps.indexOf(_step);
      _goTo(_steps[(i + 1).clamp(0, _steps.length - 1)]);
      return;
    }
    setState(() => _saving = true);
    await UserService.instance.updateProfile(
      level: _profileLevel,
      specialization: _specialization,
      targetExam: _objectifValue,
      dateOfBirth: _dateOfBirth == null
          ? null
          : '${_dateOfBirth!.year.toString().padLeft(4, '0')}-'
              '${_dateOfBirth!.month.toString().padLeft(2, '0')}-'
              '${_dateOfBirth!.day.toString().padLeft(2, '0')}',
    );
    // La classe règle aussi « Mon programme » : le site ne la redemande pas.
    if (_level != null) {
      await UserService.instance.setCurriculumSelection(
          _level!.id, _needsSeries ? _series : null);
    }
    if (!mounted) return;
    Navigator.pushReplacement(
        context,
        WinPageRoute(
            builder: (_) =>
                const OnboardingSuccessScreen(role: WinRole.student)));
  }

  Future<void> _pickDateOfBirth() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _dateOfBirth ?? DateTime(now.year - 15, now.month, now.day),
      firstDate: DateTime(now.year - 100),
      lastDate: now,
      helpText: context.l10n.authDobOptional,
    );
    if (picked != null) setState(() => _dateOfBirth = picked);
  }

  String get _title => switch (_step) {
        'system' => _t('Quel enseignement suis-tu ?', 'Which type of education are you in?'),
        'track' => _t('Quel est ton parcours ?', 'What is your path?'),
        'level' => _higher
            ? _t('En quelle année es-tu ?', 'Which year are you in?')
            : _t('En quelle classe es-tu ?', 'Which class are you in?'),
        'series' => _t('Quelle est ta série ?', 'What is your series?'),
        'filiere' => (_level?.id.startsWith('prepa') ?? false)
            ? _t('Quel cycle préparatoire suis-tu ?', 'Which preparatory cycle are you in?')
            : _t('Quelle est ta filière ?', 'What is your field of study?'),
        _ => context.l10n.authStudentGoalTitle,
      };

  String get _subtitle => switch (_step) {
        'system' => _t('Du primaire au supérieur : on commence par ton enseignement, puis ta classe.',
            'From primary to higher education: we start with your type of education, then your class.'),
        'track' => _t('Chaque parcours a ses années et ses filières.',
            'Each path has its own years and programmes.'),
        'level' => _t('Le programme, les annales et WinAI s’adaptent à ta classe.',
            'The syllabus, past papers and WinAI adapt to your class.'),
        'series' => _t('Ta série règle les matières, les épreuves et les coefficients.',
            'Your series sets your subjects, papers and coefficients.'),
        'filiere' => (_level?.id.startsWith('prepa') ?? false)
            ? _t('Les deux années de prépa forment un tronc commun. La spécialité se choisit à l’entrée en cycle ingénieur.',
                'The two preparatory years are a common core. You choose your specialisation when you enter the engineering cycle.')
            : _track == 'ingenieur'
                ? _t('Le cycle ingénieur dure trois ans : choisis ta spécialité.',
                    'The engineering cycle lasts three years: choose your specialisation.')
                : _t('Choisis ton domaine, puis ta filière. Tu peux aussi la rechercher.',
                    'Choose your domain, then your programme. You can also search for it.'),
        _ => context.l10n.authStudentGoalHint,
      };

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l10n = context.l10n;
    final steps = _steps;
    final index = steps.indexOf(_step).clamp(0, steps.length - 1);
    // Même cadre que les autres écrans d'inscription (WinAuthFrame, qui défile).
    return WinAuthFrame(showBack: false, centered: false, children: [
      const SizedBox(height: 20),
      Row(children: [
        if (index > 0) ...[
          SizedBox(
            width: 40,
            height: 40,
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: Icon(Icons.arrow_back, color: s.onStrong),
              tooltip: _t('Étape précédente', 'Previous step'),
              onPressed: _saving ? null : _back,
            ),
          ),
          const SizedBox(width: 4),
        ],
        for (int i = 0; i < steps.length; i++) ...[
          if (i > 0) const SizedBox(width: 6),
          Expanded(
            child: WinProgressBar(i <= index ? 100 : 0,
                height: 3, color: s.primary),
          ),
        ],
      ]),
      const SizedBox(height: 24),
      Text(_title,
          style: WinType.archivo(
              size: 27, weight: FontWeight.w600, color: s.onStrong)),
      const SizedBox(height: 8),
      Text(_subtitle, style: WinType.bodyM(s.onMuted)),
      const SizedBox(height: 24),
      _buildStep(s),
      const SizedBox(height: 24),
      WinButton(
        _step == 'objective' ? l10n.authFinish : l10n.commonContinue,
        block: true,
        loading: _saving,
        onTap: _canContinue && !_saving ? _next : null,
      ),
      const SizedBox(height: 24),
    ]);
  }

  Widget _buildStep(WinScheme s) {
    switch (_step) {
      case 'system':
        return Column(children: [
          for (final o in _systems)
            _card(s,
                title: _t(o.fr, o.en),
                hint: _t(o.hintFr, o.hintEn),
                icon: o.icon,
                active: _system == o.id,
                onTap: () => _pickSystem(o.id)),
        ]);
      case 'track':
        return Column(children: [
          for (final t in studyTracks)
            _card(s,
                title: _t(t.label, t.labelEn),
                hint: _t(_trackHints[t.id]![0], _trackHints[t.id]![1]),
                icon: _trackIcons[t.id] ?? Icons.school_outlined,
                active: _track == t.id,
                onTap: () => _pickTrack(t.id)),
        ]);
      case 'level':
        if (_system == 'primaire') {
          return _chips(s, [
            for (final l in _primaryLevels)
              (ClassLevels.label(l), null, _primary == l, () => setState(() {
                    _primary = l;
                    _objectif = null;
                    _step = 'objective';
                  })),
          ]);
        }
        final levels = studyLevels
            .where((l) => l.system == _system && (!_higher || l.track == _track))
            .toList();
        return _chips(s, [
          for (final l in levels)
            (
              ClassLevels.label(l.label),
              _higher ? _t(l.note ?? '', l.noteEn ?? l.note ?? '') : null,
              _level?.id == l.id,
              () => _pickLevel(l)
            ),
        ]);
      case 'series':
        final level = _level;
        if (level == null) return const SizedBox.shrink();
        return _chips(s, [
          for (final code in level.series)
            (
              code,
              studySeriesLabels[code] ??
                  (_generalSeries[code] == null
                      ? null
                      : _t(_generalSeries[code]![0], _generalSeries[code]![1])),
              _series == code,
              () => setState(() {
                    _series = code;
                    _objectif = null;
                    _step = 'objective';
                  })
            ),
        ]);
      case 'filiere':
        return _buildFiliere(s);
      default:
        return _buildObjective(s);
    }
  }

  Widget _buildFiliere(WinScheme s) {
    final level = _level;
    if (level == null) return const SizedBox.shrink();
    final domains = studyDomainsFor(level);
    final q = _query.trim().toLowerCase();
    final open = domains.length == 1 ? domains.first : _domain;
    final Widget list;
    if (q.isNotEmpty) {
      final hits = [
        for (final d in domains)
          for (final f in d.items)
            if (f.fr.toLowerCase().contains(q) || f.en.toLowerCase().contains(q)) (d, f),
      ];
      list = hits.isEmpty
          ? Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Text(
                  _t('Aucune filière trouvée. Saisis la tienne ci-dessous.',
                      'No programme found. Type yours below.'),
                  style: WinType.bodyM(s.onMuted)),
            )
          : _chips(s, [
              for (final (d, f) in hits.take(24))
                (_t(f.fr, f.en), _t(d.fr, d.en), _filiere == f.fr, () => _pickFiliere(f.fr)),
            ]);
    } else if (open != null) {
      list = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (domains.length > 1)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(_t(open.fr, open.en).toUpperCase(),
                style: WinType.labelS(s.primary).copyWith(fontWeight: FontWeight.w700)),
          ),
        _chips(s, [
          for (final f in open.items)
            (_t(f.fr, f.en), null, _filiere == f.fr, () => _pickFiliere(f.fr)),
        ]),
      ]);
    } else {
      list = Column(children: [
        for (final d in domains)
          _card(s,
              title: _t(d.fr, d.en),
              hint: d.items.any((f) => f.fr == _filiere)
                  ? _filiere
                  : _t('${d.items.length} filières', '${d.items.length} programmes'),
              icon: _domainIcons[d.icon] ?? Icons.school_outlined,
              active: d.items.any((f) => f.fr == _filiere),
              onTap: () => setState(() => _domain = d)),
      ]);
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      TextField(
        onChanged: (v) => setState(() => _query = v),
        decoration: InputDecoration(
          hintText: _t('Rechercher une filière (ex. génie civil, droit…)',
              'Search for a programme (e.g. civil engineering, law…)'),
          prefixIcon: Icon(Icons.search, color: s.onMuted, size: 20),
          filled: true,
          fillColor: s.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(WinRadii.md),
            borderSide: BorderSide(color: s.outline),
          ),
        ),
        style: WinType.bodyM(s.onSurface),
      ),
      const SizedBox(height: 14),
      list,
      const SizedBox(height: 18),
      // Filière absente du catalogue : saisie libre, gardée telle quelle.
      Text(_t('Autre filière (à préciser)', 'Another programme (please specify)'),
          style: WinType.labelS(s.onStrong).copyWith(fontWeight: FontWeight.w700)),
      const SizedBox(height: 6),
      Row(children: [
        Expanded(
          child: TextField(
            controller: _otherFiliereCtrl,
            maxLength: 150,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              counterText: '',
              hintText: _t('Ex. Génie pétrolier', 'E.g. Petroleum engineering'),
              filled: true,
              fillColor: s.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(WinRadii.md),
                borderSide: BorderSide(color: s.outline),
              ),
            ),
            style: WinType.bodyM(s.onSurface),
          ),
        ),
        const SizedBox(width: 8),
        TextButton(
          onPressed: _otherFiliereCtrl.text.trim().isEmpty
              ? null
              : () => _pickFiliere(_otherFiliereCtrl.text),
          child: Text(_t('Utiliser', 'Use')),
        ),
      ]),
    ]);
  }

  /// Objectifs proposés : l'examen ou le diplôme de la classe, puis les concours.
  List<String> get _objectifs {
    if (_system == 'concours') return [..._concours, 'Autre'];
    if (_system == 'primaire') {
      return (_primary ?? '').startsWith('Class')
          ? ['FSLC', 'Common Entrance', 'Autre']
          : ['CEP', 'Concours d’entrée en 6ème', 'Autre'];
    }
    final level = _level;
    if (level == null) return ['Autre'];
    if (level.track != null) {
      final diploma = switch (level.id) {
        'l1' || 'l2' || 'l3' => 'Licence',
        'm1' || 'm2' => 'Master',
        'doc' => 'Doctorat',
        'prepa1' || 'prepa2' => 'Admission en cycle ingénieur',
        'ing1' || 'ing2' || 'ing3' => 'Diplôme d’ingénieur',
        'bts1' || 'bts2' => 'BTS',
        'hnd1' || 'hnd2' => 'HND',
        'dut1' || 'dut2' => 'DUT',
        _ => 'Doctorat en médecine ou diplôme de santé',
      };
      return [diploma, ..._concours, 'Autre'];
    }
    final exam = _examOf[level.id];
    final official = exam != null && exam.startsWith('Baccalauréat') && _series != null
        ? 'Baccalauréat $_series'
        : exam;
    const lycee = ['2nde', '1ere', 'tle', 'tc2nde', 'tc1ere', 'tctle', 'ls', 'us'];
    return [
      if (official != null) official,
      if (lycee.contains(level.id)) ..._concours.take(8),
      'Autre',
    ];
  }

  Widget _buildObjective(WinScheme s) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _chips(s, [
        for (final o in _objectifs)
          (
            o == 'Autre' ? context.l10n.authOptOther : o,
            null,
            _objectif == o,
            () => setState(() => _objectif = o)
          ),
      ]),
      if (_objectif == 'Autre') ...[
        const SizedBox(height: 14),
        TextField(
          controller: _otherObjectifCtrl,
          maxLength: 150,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            counterText: '',
            hintText: _t('Ex. Concours des douanes, MINFI, ENIEG…', 'E.g. Customs exam, MINFI, ENIEG…'),
            filled: true,
            fillColor: s.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(WinRadii.md),
              borderSide: BorderSide(color: s.outline),
            ),
          ),
          style: WinType.bodyM(s.onSurface),
        ),
      ],
      _buildDateOfBirthField(s),
    ]);
  }

  Widget _buildDateOfBirthField(WinScheme s) {
    final label = _dateOfBirth == null
        ? context.l10n.authDobOptional
        : context.l10n.authBornOn(WinFormat.dateNumeric(_dateOfBirth!));
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: GestureDetector(
        onTap: _pickDateOfBirth,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: s.surface,
            borderRadius: BorderRadius.circular(WinRadii.md),
            border: Border.all(color: s.outline, width: 1.5),
          ),
          child: Row(children: [
            Icon(PhosphorIconsRegular.calendarBlank, size: 16, color: s.onMuted),
            const SizedBox(width: 10),
            Text(label, style: WinType.bodyM(s.onMuted)),
          ]),
        ),
      ),
    );
  }

  /// Grande carte : enseignement, parcours du supérieur, domaine.
  Widget _card(WinScheme s,
      {required String title,
      required String hint,
      required IconData icon,
      required bool active,
      required VoidCallback onTap}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: active ? WinColors.ink800 : s.surface,
            borderRadius: BorderRadius.circular(WinRadii.md),
            border: Border.all(color: active ? WinColors.ink800 : s.outline, width: 1.5),
          ),
          child: Row(children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: active
                    ? WinColors.cream50.withValues(alpha: 0.14)
                    : s.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 22, color: active ? WinColors.cream50 : s.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title,
                    style: WinType.manrope(
                        size: 15,
                        weight: FontWeight.w700,
                        color: active ? WinColors.cream50 : s.onSurface)),
                const SizedBox(height: 2),
                Text(hint,
                    style: WinType.manrope(
                        size: 12,
                        weight: FontWeight.w500,
                        color: active
                            ? WinColors.cream50.withValues(alpha: 0.85)
                            : s.onMuted)),
              ]),
            ),
            Icon(Icons.arrow_forward,
                size: 18, color: active ? WinColors.cream50 : s.onMuted),
          ]),
        ),
      ),
    );
  }

  /// Pastilles : classes, séries, filières, objectifs (libellé, précision, actif, action).
  Widget _chips(WinScheme s, List<(String, String?, bool, VoidCallback)> items) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final (label, note, active, onTap) in items)
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
              decoration: BoxDecoration(
                color: active ? WinColors.ink800 : s.surface,
                borderRadius: BorderRadius.circular(WinRadii.md),
                border: Border.all(
                    color: active ? WinColors.ink800 : s.outline, width: 1.5),
              ),
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label,
                        style: WinType.manrope(
                            size: 14,
                            weight: FontWeight.w600,
                            color: active ? WinColors.cream50 : s.onSurface)),
                    if (note != null && note.isNotEmpty)
                      Text(note,
                          style: WinType.manrope(
                              size: 11.5,
                              weight: FontWeight.w500,
                              color: active
                                  ? WinColors.cream50.withValues(alpha: 0.85)
                                  : s.onMuted)),
                  ]),
            ),
          ),
      ],
    );
  }
}

/* ═══════════════════════════════════════════════════════════════════════
   Professeur  matières / niveaux enseignés (US-PRO-02). Multiselect,
   persisté sur User.TeachingSubjects/TeachingLevels (PUT /users/profile),
   réutilisable plus tard pour préremplir l'onboarding Mode Répétiteur.
   ═══════════════════════════════════════════════════════════════════════ */

class _TeacherProfileWizard extends StatefulWidget {
  const _TeacherProfileWizard();
  @override
  State<_TeacherProfileWizard> createState() => _TeacherProfileWizardState();
}

class _TeacherProfileWizardState extends State<_TeacherProfileWizard> {
  int _step = 0;
  final Set<String> _subjects = {};
  final Set<String> _levels = {};
  bool _saving = false;

  static const _teacherLevels = [
    '6ème',
    '5ème',
    '4ème',
    '3ème',
    'Seconde',
    'Première',
    'Terminale',
    'BEPC',
    'Probatoire',
    'BAC',
    'BTS',
    'Prépa',
    'ENSP Polytechnique',
    'FMSB Médecine',
    'ESSEC Commerce',
    'ENAM Administration',
    'ENS École Normale',
    'ENSET',
  ];

  bool get _canContinue =>
      _step == 0 ? _subjects.isNotEmpty : _levels.isNotEmpty;

  Future<void> _next() async {
    if (_step == 0) {
      setState(() => _step = 1);
      return;
    }
    setState(() => _saving = true);
    await UserService.instance.updateProfile(
      teachingSubjects: _subjects.toList(),
      teachingLevels: _levels.toList(),
    );
    if (!mounted) return;
    Navigator.pushReplacement(
        context,
        WinPageRoute(
            builder: (_) =>
                const OnboardingSuccessScreen(role: WinRole.teacher)));
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l10n = context.l10n;
    final steps = [l10n.authStepSubjects, l10n.authStepLevels];
    return WinAuthFrame(showBack: false, centered: false, children: [
      const SizedBox(height: 32),
      Row(children: [
        for (int i = 0; i < 2; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              WinProgressBar(i <= _step ? 100 : 0,
                  height: 3,
                  color: i < _step
                      ? s.primary
                      : (i == _step ? s.primary : s.outline)),
              const SizedBox(height: 4),
              Text(steps[i],
                  style: WinType.labelS(i == _step ? s.primary : s.onFaint)
                      .copyWith(
                          fontWeight:
                              i == _step ? FontWeight.w700 : FontWeight.w500)),
            ]),
          ),
        ],
      ]),
      const SizedBox(height: 24),
      Text(
          _step == 0
              ? l10n.authTeacherSubjectsTitle
              : l10n.authTeacherLevelsTitle,
          style: WinType.archivo(
              size: 27, weight: FontWeight.w600, color: s.onStrong)),
      const SizedBox(height: 8),
      Text(
        _step == 0 ? l10n.authTeacherSubjectsHint : l10n.authTeacherLevelsHint,
        style: WinType.bodyM(s.onMuted),
      ),
      const SizedBox(height: 28),
      _buildChips(s),
      const SizedBox(height: 24),
      WinButton(
        _step == 0 ? l10n.commonContinue : l10n.authFinish,
        block: true,
        loading: _saving,
        onTap: _canContinue && !_saving ? _next : null,
      ),
      const SizedBox(height: 24),
    ]);
  }

  Widget _buildChips(WinScheme s) {
    final items = _step == 0
        ? WinData.subjects.map((sub) => sub.nameFr).toList()
        : _teacherLevels;
    final selectedSet = _step == 0 ? _subjects : _levels;
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: items.map((item) {
        final active = selectedSet.contains(item);
        return GestureDetector(
          onTap: () => setState(
              () => active ? selectedSet.remove(item) : selectedSet.add(item)),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            decoration: BoxDecoration(
              color: active ? WinColors.ink800 : s.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                  color: active ? WinColors.ink800 : s.outline, width: 1),
            ),
            child: Text(_itemLabel(item),
                style: WinType.manrope(
                    size: 14,
                    weight: FontWeight.w600,
                    color: active ? WinColors.cream50 : s.onSurface)),
          ),
        );
      }).toList(),
    );
  }

  /// Libellé affiché ; la valeur enregistrée reste le texte français
  /// (nom de matière ou niveau) envoyé à l'API.
  String _itemLabel(String v) {
    final l10n = context.l10n;
    for (final sub in WinData.subjects) {
      if (sub.nameFr == v) return sub.name;
    }
    return switch (v) {
      'Prépa' => l10n.authLvlPrepa,
      'FMSB Médecine' => l10n.authLvlFmsb,
      'ESSEC Commerce' => l10n.authLvlEssec,
      'ENS École Normale' => l10n.authLvlEns,
      _ => ClassLevels.label(v),
    };
  }
}

/* ═══════════════════════════════════════════════════════════════════════
   Parent  Module 15 (lot 6). Collecte strictement les deux informations
   citées par la décision produit (SUIVI_VERSEMENTS_ET_CORRECTIONS.md
   §2.7) : objectif libre pour l'enfant/les enfants, et préférence de suivi.
   Non bloquant (bouton "Passer" disponible à chaque étape), persisté sur
   User.ParentChildObjective / User.ParentFollowUpPreference (PUT
   /users/profile), parité avec ParentOnboarding côté web.
   ═══════════════════════════════════════════════════════════════════════ */

class _ParentProfileWizard extends StatefulWidget {
  const _ParentProfileWizard();
  @override
  State<_ParentProfileWizard> createState() => _ParentProfileWizardState();
}

class _ParentProfileWizardState extends State<_ParentProfileWizard> {
  int _step = 0;
  final _objectiveCtrl = TextEditingController();
  String? _followUp;
  bool _saving = false;

  static List<(String, String, String)> _followUpOptions(
          AppLocalizations l10n) =>
      [
        ('close', l10n.authFollowCloseLabel, l10n.authFollowCloseHint),
        ('weekly', l10n.authFollowWeeklyLabel, l10n.authFollowWeeklyHint),
        ('minimal', l10n.authFollowMinimalLabel, l10n.authFollowMinimalHint),
      ];

  bool get _canContinue =>
      _step == 0 ? _objectiveCtrl.text.trim().isNotEmpty : _followUp != null;

  Future<void> _skip() async {
    if (!mounted) return;
    Navigator.pushReplacement(
        context,
        WinPageRoute(
            builder: (_) =>
                const OnboardingSuccessScreen(role: WinRole.parent)));
  }

  Future<void> _next() async {
    if (_step == 0) {
      setState(() => _step = 1);
      return;
    }
    setState(() => _saving = true);
    await UserService.instance.updateProfile(
      parentChildObjective: _objectiveCtrl.text.trim(),
      parentFollowUpPreference: _followUp,
    );
    if (!mounted) return;
    Navigator.pushReplacement(
        context,
        WinPageRoute(
            builder: (_) =>
                const OnboardingSuccessScreen(role: WinRole.parent)));
  }

  @override
  void dispose() {
    _objectiveCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l10n = context.l10n;
    final steps = [l10n.authStepGoal, l10n.authStepFollowUp];
    return WinAuthFrame(showBack: false, centered: false, children: [
      const SizedBox(height: 32),
      Row(children: [
        for (int i = 0; i < 2; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              WinProgressBar(i <= _step ? 100 : 0,
                  height: 3,
                  color: i < _step
                      ? s.primary
                      : (i == _step ? s.primary : s.outline)),
              const SizedBox(height: 4),
              Text(steps[i],
                  style: WinType.labelS(i == _step ? s.primary : s.onFaint)
                      .copyWith(
                          fontWeight:
                              i == _step ? FontWeight.w700 : FontWeight.w500)),
            ]),
          ),
        ],
      ]),
      const SizedBox(height: 24),
      Text(_step == 0 ? l10n.authParentGoalTitle : l10n.authParentFollowTitle,
          style: WinType.archivo(
              size: 27, weight: FontWeight.w600, color: s.onStrong)),
      const SizedBox(height: 8),
      Text(
        _step == 0 ? l10n.authParentGoalHint : l10n.authParentFollowHint,
        style: WinType.bodyM(s.onMuted),
      ),
      const SizedBox(height: 28),
      _step == 0 ? _buildObjectiveField(s) : _buildFollowUpChoices(s),
      const SizedBox(height: 24),
      Row(children: [
        Expanded(
          child: TextButton(
            onPressed: _saving ? null : _skip,
            child: Text(l10n.authSkipStep),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: WinButton(
            _step == 0 ? l10n.commonContinue : l10n.authFinish,
            block: true,
            loading: _saving,
            onTap: _canContinue && !_saving ? _next : null,
          ),
        ),
      ]),
      const SizedBox(height: 24),
    ]);
  }

  Widget _buildObjectiveField(WinScheme s) {
    return TextField(
      controller: _objectiveCtrl,
      maxLength: 300,
      maxLines: 3,
      decoration: InputDecoration(
        hintText: context.l10n.authParentGoalPlaceholder,
        filled: true,
        fillColor: s.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: s.outline),
        ),
      ),
      style: WinType.bodyM(s.onSurface),
    );
  }

  Widget _buildFollowUpChoices(WinScheme s) {
    return Column(
      children: _followUpOptions(context.l10n).map((opt) {
        final (value, label, hint) = opt;
        final active = _followUp == value;
        return GestureDetector(
          onTap: () => setState(() => _followUp = value),
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: active ? WinColors.ink800 : s.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                  color: active ? WinColors.ink800 : s.outline, width: 1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: WinType.manrope(
                        size: 14,
                        weight: FontWeight.w700,
                        color: active ? WinColors.cream50 : s.onSurface)),
                const SizedBox(height: 4),
                Text(hint,
                    style: WinType.manrope(
                        size: 12,
                        weight: FontWeight.w500,
                        color: active
                            ? WinColors.cream50.withValues(alpha: 0.85)
                            : s.onMuted)),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

/// Inscription d'un établissement (03/12/2026), comme le site : un compte non
/// rattaché choisit son mode (établissement scolaire, cours de prépa, groupe
/// de tutorat), le type pour une école, son nom, sa ville, puis ses cycles ;
/// l'espace est créé tout de suite et vérifié ensuite par l'équipe WinPlus.
/// Un compte déjà rattaché va directement à l'écran de succès.
class _InstitutionProfileWizard extends StatefulWidget {
  const _InstitutionProfileWizard();
  @override
  State<_InstitutionProfileWizard> createState() =>
      _InstitutionProfileWizardState();
}

class _InstitutionProfileWizardState extends State<_InstitutionProfileWizard> {
  bool _loading = true;
  int _step = 0;
  String? _mode;
  String? _type;
  final _nameCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final Set<String> _cycles = {};
  String _subsystem = 'fr';
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final st = await InstitutionProfileService.instance.onboardingStatus();
      if (!mounted) return;
      if (st.attached) {
        _done(null);
        return;
      }
    } catch (_) {
      // Statut illisible : on propose l'inscription, le serveur tranchera.
    }
    if (mounted) setState(() => _loading = false);
  }

  void _done(String? note) {
    Navigator.pushReplacement(
        context,
        WinPageRoute(
            builder: (_) => OnboardingSuccessScreen(
                role: WinRole.institution, note: note)));
  }

  void _setMode(String m) {
    final allowed = InstitutionChoices.typesByMode[m] ?? const <String>[];
    setState(() {
      _mode = m;
      if (!allowed.contains(_type)) {
        _type = allowed.length == 1 ? allowed.first : null;
      }
    });
  }

  bool get _canContinue => _step == 0
      ? _mode != null &&
          _type != null &&
          _nameCtrl.text.trim().length >= 3 &&
          _cityCtrl.text.trim().length >= 2
      : _cycles.isNotEmpty;

  Future<void> _next() async {
    if (_step == 0) {
      setState(() => _step = 1);
      return;
    }
    setState(() => _saving = true);
    try {
      final r = await InstitutionProfileService.instance.createOnboarding(
        mode: _mode!,
        type: _type!,
        name: _nameCtrl.text.trim(),
        city: _cityCtrl.text.trim(),
        phone: _phoneCtrl.text.trim().isEmpty ? null : _phoneCtrl.text.trim(),
        cycles: InstitutionChoices.cycles.where(_cycles.contains).toList(),
        subsystem: _subsystem,
      );
      if (!mounted) return;
      final l10n = context.l10n;
      _done(r.attached ? l10n.instOnbCreated : l10n.instOnbExists);
    } on InstitutionProfileException catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _cityCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    final l10n = context.l10n;
    if (_loading) {
      return Scaffold(
          backgroundColor: s.bg,
          body: const Center(child: WinLoadingState()));
    }
    final steps = [l10n.instOnbStepSchool, l10n.instOnbStepTeaching];
    return WinAuthFrame(showBack: false, centered: false, children: [
      const SizedBox(height: 32),
      Row(children: [
        for (int i = 0; i < 2; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              WinProgressBar(i <= _step ? 100 : 0,
                  height: 3, color: i <= _step ? s.primary : s.outline),
              const SizedBox(height: 4),
              Text(steps[i],
                  style: WinType.labelS(i == _step ? s.primary : s.onFaint)
                      .copyWith(
                          fontWeight:
                              i == _step ? FontWeight.w700 : FontWeight.w500)),
            ]),
          ),
        ],
      ]),
      const SizedBox(height: 24),
      Text(_step == 0 ? l10n.instModeTitle : l10n.instOnbCyclesTitle,
          style: WinType.archivo(
              size: 27, weight: FontWeight.w600, color: s.onStrong)),
      const SizedBox(height: 8),
      Text(_step == 0 ? l10n.instModeHint : l10n.instOnbCyclesHint,
          style: WinType.bodyM(s.onMuted)),
      const SizedBox(height: 24),
      if (_step == 0) ..._schoolStep(s, l10n) else ..._teachingStep(l10n),
      const SizedBox(height: 24),
      Row(children: [
        if (_step == 1)
          Expanded(
            child: TextButton(
              onPressed: _saving ? null : () => setState(() => _step = 0),
              child: Text(l10n.commonBack),
            ),
          ),
        if (_step == 1) const SizedBox(width: 12),
        Expanded(
          child: WinButton(
            _step == 0 ? l10n.commonContinue : l10n.authFinish,
            block: true,
            loading: _saving,
            onTap: _canContinue && !_saving ? _next : null,
          ),
        ),
      ]),
      const SizedBox(height: 24),
    ]);
  }

  List<Widget> _schoolStep(WinScheme s, AppLocalizations l10n) {
    final modes = [
      ('ecole', l10n.instModeSchool, l10n.instModeSchoolHint),
      ('prepa', l10n.instModePrepa, l10n.instModePrepaHint),
      ('tutorat', l10n.instModeTutoring, l10n.instModeTutoringHint),
    ];
    final types = InstitutionChoices.typesByMode[_mode] ?? const <String>[];
    return [
      for (final (value, label, hint) in modes)
        _choice(s, label, hint, _mode == value, () => _setMode(value)),
      if (types.length > 1) ...[
        const SizedBox(height: 8),
        Text(l10n.instOnbTypeLabel, style: WinType.labelS(s.onMuted)),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final t in types)
            WinChip(institutionTypeLabel(context, t),
                active: _type == t, onTap: () => setState(() => _type = t)),
        ]),
      ],
      const SizedBox(height: 16),
      WinTextField(
          label: l10n.instProfileName,
          controller: _nameCtrl,
          onChanged: (_) => setState(() {})),
      const SizedBox(height: 12),
      WinTextField(
          label: l10n.instProfileCity,
          controller: _cityCtrl,
          onChanged: (_) => setState(() {})),
      const SizedBox(height: 12),
      WinTextField(
          label: l10n.instProfilePhone,
          controller: _phoneCtrl,
          keyboardType: TextInputType.phone),
    ];
  }

  List<Widget> _teachingStep(AppLocalizations l10n) {
    final cycles = {
      'primaire': l10n.instCyclePrimary,
      'secondaire': l10n.instCycleSecondary,
      'superieur': l10n.instCycleHigher,
      'concours': l10n.instCycleExams,
    };
    final subsystems = {
      'fr': l10n.instSubsystemFr,
      'en': l10n.instSubsystemEn,
      'bilingue': l10n.instSubsystemBilingual,
    };
    return [
      Text(l10n.instProfileCycles, style: WinType.labelS(WinTheme.of(context).onMuted)),
      const SizedBox(height: 8),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final e in cycles.entries)
          WinChip(e.value,
              active: _cycles.contains(e.key),
              onTap: () => setState(() => _cycles.contains(e.key)
                  ? _cycles.remove(e.key)
                  : _cycles.add(e.key))),
      ]),
      const SizedBox(height: 20),
      Text(l10n.instProfileSubsystem, style: WinType.labelS(WinTheme.of(context).onMuted)),
      const SizedBox(height: 8),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final e in subsystems.entries)
          WinChip(e.value,
              active: _subsystem == e.key,
              onTap: () => setState(() => _subsystem = e.key)),
      ]),
    ];
  }

  Widget _choice(WinScheme s, String label, String hint, bool active,
      VoidCallback onTap) {
    return Semantics(
      selected: active,
      button: true,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: active ? WinColors.ink800 : s.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
                color: active ? WinColors.ink800 : s.outline, width: 1),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label,
                style: WinType.labelM(active ? WinColors.cream50 : s.onSurface)),
            const SizedBox(height: 4),
            Text(hint,
                style: WinType.bodyS(active
                    ? WinColors.cream50.withValues(alpha: 0.85)
                    : s.onMuted)),
          ]),
        ),
      ),
    );
  }
}
