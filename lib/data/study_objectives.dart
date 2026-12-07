// Objectifs proposés à l'élève à la fin de la complétion du profil.
//
// Ce sont des valeurs enregistrées telles quelles sur le compte
// (targetExam, level, specialization), les mêmes que sur le site : elles ne
// se traduisent pas. Les textes d'interface de l'écran sont dans
// lib/l10n/app_fr.arb et app_en.arb.

/// Niveau et spécialité enregistrés pour un élève qui prépare un concours sans classe.
const String studyConcoursLevel = 'Préparation Concours';

/// Examen préparé dans une classe : proposé comme objectif.
const Map<String, String> studyExamOf = {
  '6e': 'BEPC', '5e': 'BEPC', '4e': 'BEPC', '3e': 'BEPC',
  '2nde': 'Probatoire', '1ere': 'Probatoire', 'tle': 'Baccalauréat',
  'tc1': 'CAP', 'tc2': 'CAP', 'tc3': 'CAP', 'tc4': 'CAP',
  'tc2nde': 'Probatoire technique', 'tc1ere': 'Probatoire technique', 'tctle': 'Baccalauréat technique',
  'f1': 'GCE O Level', 'f2': 'GCE O Level', 'f3': 'GCE O Level', 'f4': 'GCE O Level', 'f5': 'GCE O Level',
  'ls': 'GCE A Level', 'us': 'GCE A Level',
  'tf1': 'CAP', 'tf2': 'CAP', 'tf3': 'CAP', 'tf4': 'CAP',
};

/// Concours proposés comme objectif.
const List<String> studyConcours = [
  'ENSP Yaoundé', 'ENSPM Maroua', 'FMSB', 'ENS Yaoundé', 'ENS Bambili', 'ENSET Douala', 'ENAM', 'IRIC',
  'ESSTIC', 'ESSEC Douala', 'IUT Douala', 'IUT Ngaoundéré', 'FASA Dschang', 'EGEM Meiganga', 'ENIEG',
  'IDE / IMSP', 'EMIA', 'Police nationale', 'Gendarmerie', 'Douanes', 'Trésor / MINFI', 'Impôts',
];

/// Examens de fin de primaire : sous-système francophone puis anglophone.
const List<String> studyPrimaryExamsFr = ['CEP', 'Concours d’entrée en 6ème'];
const List<String> studyPrimaryExamsEn = ['FSLC', 'Common Entrance'];

/// Diplôme visé dans une année du supérieur.
String studyDiplomaOf(String levelId) => switch (levelId) {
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

/// Examen officiel d'une classe : le baccalauréat porte la série (« Baccalauréat C »).
String? studyOfficialExam(String levelId, String? series) {
  final exam = studyExamOf[levelId];
  if (exam != null && exam.startsWith('Baccalauréat') && series != null) {
    return 'Baccalauréat $series';
  }
  return exam;
}

/// Série enregistrée quand le catalogue ne lui donne pas de nom.
String studySeriesValue(String code) => 'Série $code';
