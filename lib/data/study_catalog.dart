// GÉNÉRÉ, ne pas modifier à la main.
// Source : winplus-frontend/src/data/programme/index.ts (classes) et
// src/data/studies/catalog.ts (domaines et filières du supérieur).
// Les valeurs enregistrées sur le compte sont les libellés français ; le
// libellé anglais ne sert qu'à l'affichage.

class StudyLevel {
  final String id;
  /// Libellé enregistré sur le profil (« Terminale », « Licence 2 »).
  final String label;
  /// general, technique, anglo ou superieur.
  final String system;
  /// Parcours du supérieur : universite, ingenieur, court, sante.
  final String? track;
  final String? note;
  final String? noteEn;
  /// Séries ou spécialités de la classe (codes : C, F4, ELEQ…).
  final List<String> series;
  const StudyLevel(this.id, this.label, this.system, {this.track, this.note, this.noteEn, this.series = const []});
}

class StudyTrack {
  final String id;
  final String label;
  final String labelEn;
  const StudyTrack(this.id, this.label, this.labelEn);
}

class StudyFiliere {
  final String fr;
  final String en;
  const StudyFiliere(this.fr, this.en);
}

class StudyDomain {
  final String id;
  final String fr;
  final String en;
  /// Clé d'icône du site (atom, cpu, scale…).
  final String icon;
  final List<StudyFiliere> items;
  const StudyDomain(this.id, this.fr, this.en, this.icon, this.items);
}

const List<StudyLevel> studyLevels = [
  StudyLevel('6e', '6ème', 'general'),
  StudyLevel('5e', '5ème', 'general'),
  StudyLevel('4e', '4ème', 'general'),
  StudyLevel('3e', '3ème', 'general'),
  StudyLevel('2nde', '2nde', 'general', series: ['A', 'C']),
  StudyLevel('1ere', '1ère', 'general', series: ['A', 'C', 'D', 'TI']),
  StudyLevel('tle', 'Terminale', 'general', series: ['A', 'C', 'D', 'E', 'TI']),
  StudyLevel('tc1', '1ère année', 'technique'),
  StudyLevel('tc2', '2ème année', 'technique', series: ['CARR', 'MENU', 'AFSC', 'ELEQ', 'ELNI', 'MARE', 'MACO', 'INSA', 'FROI', 'HABI', 'AUTRE']),
  StudyLevel('tc3', '3ème année', 'technique', series: ['CARR', 'MENU', 'AFSC', 'ELEQ', 'ELNI', 'MARE', 'MACO', 'INSA', 'FROI', 'HABI', 'AUTRE']),
  StudyLevel('tc4', '4ème année', 'technique', series: ['CARR', 'MENU', 'AFSC', 'ELEQ', 'ELNI', 'MARE', 'MACO', 'INSA', 'FROI', 'HABI', 'AUTRE']),
  StudyLevel('tc2nde', '2nde technique', 'technique', series: ['F1', 'F2', 'F3', 'F4', 'F5', 'F7', 'MA', 'IH', 'ESF', 'ACA', 'ACC', 'CG']),
  StudyLevel('tc1ere', '1ère technique', 'technique', series: ['F1', 'F2', 'F3', 'F4', 'F5', 'F7', 'MA', 'IH', 'ESF', 'ACA', 'ACC', 'CG']),
  StudyLevel('tctle', 'Terminale technique', 'technique', series: ['F1', 'F2', 'F3', 'F4', 'F5', 'F7', 'MA', 'IH', 'ESF', 'ACA', 'ACC', 'CG']),
  StudyLevel('f1', 'Form 1', 'anglo'),
  StudyLevel('f2', 'Form 2', 'anglo'),
  StudyLevel('f3', 'Form 3', 'anglo'),
  StudyLevel('f4', 'Form 4', 'anglo'),
  StudyLevel('f5', 'Form 5', 'anglo'),
  StudyLevel('ls', 'Lower Sixth', 'anglo', series: ['ART', 'SCI', 'COM', 'TECH']),
  StudyLevel('us', 'Upper Sixth', 'anglo', series: ['ART', 'SCI', 'COM', 'TECH']),
  StudyLevel('tf1', 'Technical Year 1', 'anglo'),
  StudyLevel('tf2', 'Technical Year 2', 'anglo', series: ['WOOD', 'ELEQ', 'ELNI', 'MARE', 'BUIL', 'PLUM', 'ACR', 'TAIL', 'OTHER']),
  StudyLevel('tf3', 'Technical Year 3', 'anglo', series: ['WOOD', 'ELEQ', 'ELNI', 'MARE', 'BUIL', 'PLUM', 'ACR', 'TAIL', 'OTHER']),
  StudyLevel('tf4', 'Technical Year 4', 'anglo', series: ['WOOD', 'ELEQ', 'ELNI', 'MARE', 'BUIL', 'PLUM', 'ACR', 'TAIL', 'OTHER']),
  StudyLevel('l1', 'Licence 1', 'superieur', track: 'universite', note: 'Bac+1 · Level 100', noteEn: 'Year 1 · Level 100'),
  StudyLevel('l2', 'Licence 2', 'superieur', track: 'universite', note: 'Bac+2 · Level 200', noteEn: 'Year 2 · Level 200'),
  StudyLevel('l3', 'Licence 3', 'superieur', track: 'universite', note: 'Bac+3 · Level 300', noteEn: 'Year 3 · Level 300'),
  StudyLevel('m1', 'Master 1', 'superieur', track: 'universite', note: 'Bac+4', noteEn: 'Year 4'),
  StudyLevel('m2', 'Master 2', 'superieur', track: 'universite', note: 'Bac+5', noteEn: 'Year 5'),
  StudyLevel('doc', 'Doctorat', 'superieur', track: 'universite', note: 'Bac+8', noteEn: 'PhD'),
  StudyLevel('prepa1', 'Prépa 1', 'superieur', track: 'ingenieur', note: 'Bac+1 · cycle préparatoire', noteEn: 'Year 1 · preparatory cycle'),
  StudyLevel('prepa2', 'Prépa 2', 'superieur', track: 'ingenieur', note: 'Bac+2 · cycle préparatoire', noteEn: 'Year 2 · preparatory cycle'),
  StudyLevel('ing1', 'Cycle ingénieur 1', 'superieur', track: 'ingenieur', note: 'Bac+3 · 1re année de spécialité', noteEn: 'Year 3 · 1st year of specialisation'),
  StudyLevel('ing2', 'Cycle ingénieur 2', 'superieur', track: 'ingenieur', note: 'Bac+4 · 2e année de spécialité', noteEn: 'Year 4 · 2nd year of specialisation'),
  StudyLevel('ing3', 'Cycle ingénieur 3', 'superieur', track: 'ingenieur', note: 'Bac+5 · diplôme d’ingénieur', noteEn: 'Year 5 · engineering degree'),
  StudyLevel('bts1', 'BTS 1', 'superieur', track: 'court', note: 'Bac+1', noteEn: 'Year 1'),
  StudyLevel('bts2', 'BTS 2', 'superieur', track: 'court', note: 'Bac+2 · examen national', noteEn: 'Year 2 · national exam'),
  StudyLevel('hnd1', 'HND 1', 'superieur', track: 'court', note: 'Bac+1', noteEn: 'Year 1'),
  StudyLevel('hnd2', 'HND 2', 'superieur', track: 'court', note: 'Bac+2 · examen national', noteEn: 'Year 2 · national exam'),
  StudyLevel('dut1', 'DUT 1', 'superieur', track: 'court', note: 'Bac+1 · IUT', noteEn: 'Year 1 · IUT'),
  StudyLevel('dut2', 'DUT 2', 'superieur', track: 'court', note: 'Bac+2 · IUT', noteEn: 'Year 2 · IUT'),
  StudyLevel('med1', 'Santé, année 1', 'superieur', track: 'sante', note: 'Bac+1', noteEn: 'Year 1'),
  StudyLevel('med2', 'Santé, année 2', 'superieur', track: 'sante', note: 'Bac+2', noteEn: 'Year 2'),
  StudyLevel('med3', 'Santé, année 3', 'superieur', track: 'sante', note: 'Bac+3', noteEn: 'Year 3'),
  StudyLevel('med4', 'Santé, année 4', 'superieur', track: 'sante', note: 'Bac+4', noteEn: 'Year 4'),
  StudyLevel('med5', 'Santé, année 5', 'superieur', track: 'sante', note: 'Bac+5', noteEn: 'Year 5'),
  StudyLevel('med6', 'Santé, année 6', 'superieur', track: 'sante', note: 'Bac+6', noteEn: 'Year 6'),
  StudyLevel('med7', 'Santé, année 7', 'superieur', track: 'sante', note: 'Bac+7', noteEn: 'Year 7'),
];

const List<StudyTrack> studyTracks = [
  StudyTrack('universite', 'Université', 'University'),
  StudyTrack('ingenieur', 'École d’ingénieurs', 'Engineering school'),
  StudyTrack('court', 'BTS · HND · DUT', 'BTS · HND · DUT'),
  StudyTrack('sante', 'Médecine et santé', 'Medicine and health'),
];

/// Noms des séries et spécialités (enseignement technique, anglophone).
const Map<String, String> studySeriesLabels = {
  'F1': 'Construction mécanique',
  'F2': 'Électronique',
  'F3': 'Électrotechnique',
  'F4': 'Génie civil',
  'F5': 'Froid et climatisation',
  'F7': 'Sciences biologiques',
  'MA': 'Maintenance automobile',
  'IH': 'Industrie de l’habillement',
  'ESF': 'Économie sociale et familiale',
  'ACA': 'Action et communication administratives',
  'ACC': 'Action et communication commerciales',
  'CG': 'Comptabilité et gestion',
  'ART': 'Arts',
  'SCI': 'Science',
  'COM': 'Commercial',
  'TECH': 'Technical',
  'CARR': 'Carrelage',
  'MENU': 'Menuiserie',
  'AFSC': 'Affûtage-sciage',
  'ELEQ': 'Électricité d’équipement (ELEQ)',
  'ELNI': 'Électronique (ELNI)',
  'MARE': 'Mécanique automobile (MARE)',
  'MACO': 'Maçonnerie',
  'INSA': 'Installation sanitaire',
  'FROI': 'Froid et climatisation',
  'HABI': 'Habillement',
  'AUTRE': 'Autre spécialité',
  'WOOD': 'Woodwork (carpentry)',
  'BUIL': 'Building construction',
  'PLUM': 'Plumbing (sanitary installation)',
  'ACR': 'Air conditioning and refrigeration',
  'TAIL': 'Bespoke tailoring',
  'OTHER': 'Other trade',
};

/// Domaines et filières par parcours. « prepa » : les deux ans de cycle
/// préparatoire ; « ingenieur » : les trois ans de cycle ingénieur.
const Map<String, List<StudyDomain>> studyDomains = {
  'universite': [
    StudyDomain('sciences', 'Sciences et technologies', 'Science and technology', 'atom', [
      StudyFiliere('Mathématiques', 'Mathematics'),
      StudyFiliere('Physique', 'Physics'),
      StudyFiliere('Chimie', 'Chemistry'),
      StudyFiliere('Mathématiques-Informatique', 'Mathematics and computer science'),
      StudyFiliere('Physique-Chimie', 'Physics and chemistry'),
      StudyFiliere('Biologie animale', 'Animal biology'),
      StudyFiliere('Biologie végétale', 'Plant biology'),
      StudyFiliere('Biochimie', 'Biochemistry'),
      StudyFiliere('Microbiologie', 'Microbiology'),
      StudyFiliere('Sciences de la Terre', 'Earth sciences'),
      StudyFiliere('Statistiques et probabilités', 'Statistics and probability'),
      StudyFiliere('Sciences des matériaux', 'Materials science'),
      StudyFiliere('Énergies renouvelables', 'Renewable energy'),
      StudyFiliere('Sciences de l’environnement', 'Environmental science'),
    ]),
    StudyDomain('numerique', 'Informatique et numérique', 'Computing and digital', 'cpu', [
      StudyFiliere('Informatique', 'Computer science'),
      StudyFiliere('Génie logiciel', 'Software engineering'),
      StudyFiliere('Réseaux et télécommunications', 'Networks and telecommunications'),
      StudyFiliere('Sécurité informatique', 'Cybersecurity'),
      StudyFiliere('Science des données et intelligence artificielle', 'Data science and artificial intelligence'),
      StudyFiliere('Systèmes d’information', 'Information systems'),
      StudyFiliere('Développement web et mobile', 'Web and mobile development'),
      StudyFiliere('Infographie et multimédia', 'Computer graphics and multimedia'),
      StudyFiliere('Informatique appliquée à la gestion (MIAGE)', 'Business computing (MIAGE)'),
    ]),
    StudyDomain('sante', 'Sciences de la santé', 'Health sciences', 'stethoscope', [
      StudyFiliere('Sciences biomédicales', 'Biomedical sciences'),
      StudyFiliere('Santé publique', 'Public health'),
      StudyFiliere('Sciences infirmières', 'Nursing sciences'),
      StudyFiliere('Sciences pharmaceutiques', 'Pharmaceutical sciences'),
      StudyFiliere('Biologie médicale', 'Medical biology'),
      StudyFiliere('Nutrition et diététique', 'Nutrition and dietetics'),
      StudyFiliere('Kinésithérapie', 'Physiotherapy'),
      StudyFiliere('Épidémiologie', 'Epidemiology'),
    ]),
    StudyDomain('droit', 'Droit et science politique', 'Law and political science', 'scale', [
      StudyFiliere('Droit privé', 'Private law'),
      StudyFiliere('Droit public', 'Public law'),
      StudyFiliere('Droit des affaires', 'Business law'),
      StudyFiliere('Droit international', 'International law'),
      StudyFiliere('Common Law', 'Common Law'),
      StudyFiliere('Science politique', 'Political science'),
      StudyFiliere('Relations internationales', 'International relations'),
      StudyFiliere('Administration publique', 'Public administration'),
      StudyFiliere('Criminologie', 'Criminology'),
      StudyFiliere('Droit foncier et domanial', 'Land law'),
    ]),
    StudyDomain('economie', 'Économie et gestion', 'Economics and management', 'trending', [
      StudyFiliere('Sciences économiques', 'Economics'),
      StudyFiliere('Économie monétaire et bancaire', 'Monetary and banking economics'),
      StudyFiliere('Économie du développement', 'Development economics'),
      StudyFiliere('Gestion', 'Management'),
      StudyFiliere('Comptabilité et finance', 'Accounting and finance'),
      StudyFiliere('Finance', 'Finance'),
      StudyFiliere('Marketing', 'Marketing'),
      StudyFiliere('Gestion des ressources humaines', 'Human resource management'),
      StudyFiliere('Banque et assurance', 'Banking and insurance'),
      StudyFiliere('Logistique et transport', 'Logistics and transport'),
      StudyFiliere('Commerce international', 'International trade'),
      StudyFiliere('Entrepreneuriat', 'Entrepreneurship'),
      StudyFiliere('Économétrie et statistique appliquée', 'Econometrics and applied statistics'),
    ]),
    StudyDomain('lettres', 'Lettres, langues et arts', 'Arts, languages and literature', 'languages', [
      StudyFiliere('Lettres modernes françaises', 'French modern literature'),
      StudyFiliere('Lettres bilingues', 'Bilingual studies'),
      StudyFiliere('Anglais', 'English'),
      StudyFiliere('Allemand', 'German'),
      StudyFiliere('Espagnol', 'Spanish'),
      StudyFiliere('Linguistique', 'Linguistics'),
      StudyFiliere('Langues et cultures africaines', 'African languages and cultures'),
      StudyFiliere('Traduction et interprétation', 'Translation and interpreting'),
      StudyFiliere('Arts du spectacle et cinéma', 'Performing arts and cinema'),
      StudyFiliere('Arts plastiques et histoire de l’art', 'Fine arts and art history'),
    ]),
    StudyDomain('shs', 'Sciences humaines et sociales', 'Humanities and social sciences', 'users', [
      StudyFiliere('Histoire', 'History'),
      StudyFiliere('Géographie', 'Geography'),
      StudyFiliere('Sociologie', 'Sociology'),
      StudyFiliere('Anthropologie', 'Anthropology'),
      StudyFiliere('Psychologie', 'Psychology'),
      StudyFiliere('Philosophie', 'Philosophy'),
      StudyFiliere('Archéologie', 'Archaeology'),
      StudyFiliere('Démographie', 'Demography'),
      StudyFiliere('Travail social', 'Social work'),
      StudyFiliere('Tourisme', 'Tourism'),
    ]),
    StudyDomain('communication', 'Communication et information', 'Communication and media', 'megaphone', [
      StudyFiliere('Journalisme', 'Journalism'),
      StudyFiliere('Communication des organisations', 'Corporate communication'),
      StudyFiliere('Publicité', 'Advertising'),
      StudyFiliere('Relations publiques', 'Public relations'),
      StudyFiliere('Communication digitale', 'Digital communication'),
      StudyFiliere('Édition', 'Publishing'),
      StudyFiliere('Information documentaire', 'Library and information science'),
    ]),
    StudyDomain('education', 'Sciences de l’éducation', 'Education', 'school', [
      StudyFiliere('Sciences de l’éducation', 'Educational sciences'),
      StudyFiliere('Didactique des disciplines', 'Subject didactics'),
      StudyFiliere('Administration scolaire', 'School administration'),
      StudyFiliere('Orientation et conseil', 'Guidance and counselling'),
      StudyFiliere('Éducation spécialisée', 'Special needs education'),
      StudyFiliere('Éducation physique et sportive', 'Physical education and sport'),
      StudyFiliere('Formation des enseignants (ENS, ENSET)', 'Teacher training (ENS, ENSET)'),
    ]),
    StudyDomain('agronomie', 'Agronomie et environnement', 'Agriculture and environment', 'sprout', [
      StudyFiliere('Agronomie', 'Agronomy'),
      StudyFiliere('Productions végétales', 'Crop production'),
      StudyFiliere('Productions animales', 'Animal production'),
      StudyFiliere('Foresterie', 'Forestry'),
      StudyFiliere('Agroéconomie', 'Agricultural economics'),
      StudyFiliere('Halieutique et aquaculture', 'Fisheries and aquaculture'),
      StudyFiliere('Industries agroalimentaires', 'Food processing'),
      StudyFiliere('Médecine vétérinaire', 'Veterinary medicine'),
      StudyFiliere('Gestion de l’environnement', 'Environmental management'),
    ]),
    StudyDomain('architecture', 'Architecture et urbanisme', 'Architecture and urban planning', 'ruler', [
      StudyFiliere('Architecture', 'Architecture'),
      StudyFiliere('Urbanisme', 'Urban planning'),
      StudyFiliere('Aménagement du territoire', 'Land-use planning'),
      StudyFiliere('Design', 'Design'),
      StudyFiliere('Topographie et géomatique', 'Surveying and geomatics'),
    ]),
  ],
  'prepa': [
    StudyDomain('prepa', 'Cycle préparatoire', 'Preparatory cycle', 'sigma', [
      StudyFiliere('Tronc commun (prépa intégrée)', 'Common core (integrated preparatory cycle)'),
      StudyFiliere('MPSI / MP (maths, physique)', 'MPSI / MP (maths, physics)'),
      StudyFiliere('PCSI / PC (physique, chimie)', 'PCSI / PC (physics, chemistry)'),
      StudyFiliere('PTSI / PT (physique, technologie)', 'PTSI / PT (physics, technology)'),
      StudyFiliere('MP2I / MPI (maths, informatique)', 'MP2I / MPI (maths, computer science)'),
      StudyFiliere('BCPST (biologie, chimie, sciences de la Terre)', 'BCPST (biology, chemistry, earth sciences)'),
      StudyFiliere('TSI (technologie et sciences industrielles)', 'TSI (technology and industrial sciences)'),
    ]),
  ],
  'ingenieur': [
    StudyDomain('civil', 'Génie civil et construction', 'Civil engineering and construction', 'building', [
      StudyFiliere('Génie civil', 'Civil engineering'),
      StudyFiliere('Bâtiment et travaux publics', 'Building and public works'),
      StudyFiliere('Génie urbain', 'Urban engineering'),
      StudyFiliere('Hydraulique', 'Hydraulic engineering'),
      StudyFiliere('Topographie et géomatique', 'Surveying and geomatics'),
      StudyFiliere('Architecture et ingénierie', 'Architectural engineering'),
    ]),
    StudyDomain('informatique', 'Informatique et télécommunications', 'Computing and telecommunications', 'cpu', [
      StudyFiliere('Génie informatique', 'Computer engineering'),
      StudyFiliere('Génie logiciel', 'Software engineering'),
      StudyFiliere('Réseaux et télécommunications', 'Networks and telecommunications'),
      StudyFiliere('Cybersécurité', 'Cybersecurity'),
      StudyFiliere('Science des données et intelligence artificielle', 'Data science and artificial intelligence'),
      StudyFiliere('Systèmes embarqués', 'Embedded systems'),
    ]),
    StudyDomain('electrique', 'Électricité et énergie', 'Electrical and energy engineering', 'zap', [
      StudyFiliere('Génie électrique', 'Electrical engineering'),
      StudyFiliere('Électronique', 'Electronics'),
      StudyFiliere('Électrotechnique', 'Electrical power engineering'),
      StudyFiliere('Automatique et informatique industrielle', 'Control and industrial computing'),
      StudyFiliere('Génie énergétique', 'Energy engineering'),
      StudyFiliere('Énergies renouvelables', 'Renewable energy'),
    ]),
    StudyDomain('mecanique', 'Mécanique et industrie', 'Mechanical and industrial engineering', 'cog', [
      StudyFiliere('Génie mécanique', 'Mechanical engineering'),
      StudyFiliere('Génie industriel', 'Industrial engineering'),
      StudyFiliere('Mécatronique', 'Mechatronics'),
      StudyFiliere('Maintenance industrielle', 'Industrial maintenance'),
      StudyFiliere('Productique', 'Manufacturing engineering'),
      StudyFiliere('Génie aéronautique', 'Aeronautical engineering'),
      StudyFiliere('Génie maritime et portuaire', 'Maritime and port engineering'),
    ]),
    StudyDomain('procedes', 'Chimie, procédés et matériaux', 'Chemical, process and materials engineering', 'flask', [
      StudyFiliere('Génie chimique', 'Chemical engineering'),
      StudyFiliere('Génie des procédés', 'Process engineering'),
      StudyFiliere('Génie des matériaux', 'Materials engineering'),
      StudyFiliere('Génie agroalimentaire', 'Food engineering'),
      StudyFiliere('Génie textile', 'Textile engineering'),
    ]),
    StudyDomain('mines', 'Mines, pétrole et géosciences', 'Mining, petroleum and geosciences', 'mountain', [
      StudyFiliere('Génie minier', 'Mining engineering'),
      StudyFiliere('Génie pétrolier', 'Petroleum engineering'),
      StudyFiliere('Géologie appliquée', 'Applied geology'),
      StudyFiliere('Métallurgie', 'Metallurgy'),
    ]),
    StudyDomain('environnement', 'Eau, agriculture et environnement', 'Water, agriculture and environment', 'leaf', [
      StudyFiliere('Génie rural', 'Rural engineering'),
      StudyFiliere('Génie de l’environnement', 'Environmental engineering'),
      StudyFiliere('Eau et assainissement', 'Water and sanitation'),
      StudyFiliere('Génie forestier', 'Forest engineering'),
      StudyFiliere('Agronomie', 'Agronomy'),
    ]),
    StudyDomain('biomedical', 'Biomédical et biotechnologies', 'Biomedical and biotechnology', 'heart', [
      StudyFiliere('Génie biomédical', 'Biomedical engineering'),
      StudyFiliere('Biotechnologie', 'Biotechnology'),
    ]),
    StudyDomain('decision', 'Statistique et aide à la décision', 'Statistics and decision science', 'chart', [
      StudyFiliere('Statistique et économie appliquée', 'Statistics and applied economics'),
      StudyFiliere('Actuariat', 'Actuarial science'),
      StudyFiliere('Recherche opérationnelle', 'Operations research'),
      StudyFiliere('Génie logistique', 'Logistics engineering'),
    ]),
  ],
  'court': [
    StudyDomain('gestion', 'Gestion et commerce', 'Business and commerce', 'briefcase', [
      StudyFiliere('Comptabilité et gestion des entreprises', 'Accounting and business management'),
      StudyFiliere('Banque et finance', 'Banking and finance'),
      StudyFiliere('Assurance', 'Insurance'),
      StudyFiliere('Marketing, commerce et vente', 'Marketing, trade and sales'),
      StudyFiliere('Commerce international', 'International trade'),
      StudyFiliere('Gestion des ressources humaines', 'Human resource management'),
      StudyFiliere('Logistique et transport', 'Logistics and transport'),
      StudyFiliere('Douane et transit', 'Customs and transit'),
      StudyFiliere('Gestion de la qualité', 'Quality management'),
      StudyFiliere('Gestion des PME', 'SME management'),
      StudyFiliere('Gestion fiscale', 'Tax management'),
      StudyFiliere('Microfinance', 'Microfinance'),
      StudyFiliere('Assistant manager', 'Management assistant'),
      StudyFiliere('Carrières juridiques', 'Legal careers'),
    ]),
    StudyDomain('numerique', 'Informatique et numérique', 'Computing and digital', 'code', [
      StudyFiliere('Génie logiciel', 'Software engineering'),
      StudyFiliere('Informatique de gestion', 'Business computing'),
      StudyFiliere('Maintenance des systèmes informatiques', 'Computer systems maintenance'),
      StudyFiliere('Réseaux et sécurité informatique', 'Networks and IT security'),
      StudyFiliere('Télécommunications', 'Telecommunications'),
      StudyFiliere('Infographie et web design', 'Graphic and web design'),
      StudyFiliere('E-commerce et marketing numérique', 'E-commerce and digital marketing'),
      StudyFiliere('Informatique industrielle et automatisme', 'Industrial computing and automation'),
    ]),
    StudyDomain('industrie', 'Industrie et technologie', 'Industry and technology', 'wrench', [
      StudyFiliere('Génie civil : bâtiment', 'Civil engineering: building'),
      StudyFiliere('Génie civil : travaux publics', 'Civil engineering: public works'),
      StudyFiliere('Électrotechnique', 'Electrical power engineering'),
      StudyFiliere('Électronique', 'Electronics'),
      StudyFiliere('Maintenance industrielle', 'Industrial maintenance'),
      StudyFiliere('Froid et climatisation', 'Refrigeration and air conditioning'),
      StudyFiliere('Fabrication mécanique', 'Mechanical manufacturing'),
      StudyFiliere('Maintenance automobile', 'Automotive maintenance'),
      StudyFiliere('Chaudronnerie et soudure', 'Boilermaking and welding'),
      StudyFiliere('Génie chimique', 'Chemical engineering'),
      StudyFiliere('Mines et géologie', 'Mining and geology'),
      StudyFiliere('Énergies renouvelables', 'Renewable energy'),
      StudyFiliere('Topographie', 'Surveying'),
      StudyFiliere('Menuiserie et ébénisterie', 'Woodwork and cabinet-making'),
    ]),
    StudyDomain('sante', 'Santé et paramédical', 'Health and paramedical', 'heart', [
      StudyFiliere('Soins infirmiers', 'Nursing'),
      StudyFiliere('Sage-femme', 'Midwifery'),
      StudyFiliere('Techniques de laboratoire', 'Medical laboratory technology'),
      StudyFiliere('Kinésithérapie', 'Physiotherapy'),
      StudyFiliere('Imagerie médicale', 'Medical imaging'),
      StudyFiliere('Techniques pharmaceutiques', 'Pharmacy technology'),
      StudyFiliere('Diététique', 'Dietetics'),
    ]),
    StudyDomain('agriculture', 'Agriculture et agroalimentaire', 'Agriculture and food', 'sprout', [
      StudyFiliere('Production végétale', 'Crop production'),
      StudyFiliere('Production animale', 'Animal production'),
      StudyFiliere('Aquaculture', 'Aquaculture'),
      StudyFiliere('Entrepreneuriat agropastoral', 'Agro-pastoral entrepreneurship'),
      StudyFiliere('Industries agroalimentaires', 'Food processing'),
      StudyFiliere('Gestion forestière', 'Forest management'),
    ]),
    StudyDomain('services', 'Tourisme, communication et services', 'Tourism, communication and services', 'utensils', [
      StudyFiliere('Tourisme et loisirs', 'Tourism and leisure'),
      StudyFiliere('Hôtellerie et restauration', 'Hospitality and catering'),
      StudyFiliere('Communication des organisations', 'Corporate communication'),
      StudyFiliere('Journalisme', 'Journalism'),
      StudyFiliere('Secrétariat de direction', 'Executive secretarial studies'),
      StudyFiliere('Stylisme et modélisme', 'Fashion design'),
      StudyFiliere('Professions immobilières', 'Real estate'),
    ]),
  ],
  'sante': [
    StudyDomain('medecine', 'Médecine et santé', 'Medicine and health', 'stethoscope', [
      StudyFiliere('Médecine générale', 'Medicine'),
      StudyFiliere('Pharmacie', 'Pharmacy'),
      StudyFiliere('Odontostomatologie', 'Dentistry'),
      StudyFiliere('Sciences biomédicales', 'Biomedical sciences'),
      StudyFiliere('Sciences infirmières', 'Nursing sciences'),
      StudyFiliere('Sage-femme', 'Midwifery'),
      StudyFiliere('Kinésithérapie', 'Physiotherapy'),
      StudyFiliere('Médecine vétérinaire', 'Veterinary medicine'),
      StudyFiliere('Santé publique', 'Public health'),
    ]),
  ],
};

/// Catalogue d'une classe du supérieur (vide pour le secondaire).
List<StudyDomain> studyDomainsFor(StudyLevel level) {
  switch (level.track) {
    case 'universite':
      return studyDomains['universite']!;
    case 'ingenieur':
      return studyDomains[level.id.startsWith('prepa') ? 'prepa' : 'ingenieur']!;
    case 'court':
      return studyDomains['court']!;
    case 'sante':
      return studyDomains['sante']!;
    default:
      return const [];
  }
}
