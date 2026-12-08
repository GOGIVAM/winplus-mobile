// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get winaiTutorsHeading => 'Tuteurs recommandés';

  @override
  String winaiTutorsFrom(String price) {
    return 'à partir de $price / h';
  }

  @override
  String get winaiTutorsNoReview => 'pas encore d\'avis';

  @override
  String get winaiTutorsDiploma => 'diplôme vérifié';

  @override
  String get winaiTutorsOnline => 'en ligne';

  @override
  String winaiTutorsNextSlot(String when) {
    return 'prochain créneau : $when';
  }

  @override
  String get winaiTutorsOpen => 'Voir la fiche et réserver';

  @override
  String get aiAskHint => 'Écrire une question…';

  @override
  String get authAccountActive => 'Le compte WinPlus est maintenant actif.';

  @override
  String get authAlreadyAccount => 'Déjà un compte ? ';

  @override
  String get authBackToLogin => 'Retour à la connexion';

  @override
  String authBornOn(Object date) {
    return 'Né(e) le $date';
  }

  @override
  String get authChooseProfile =>
      'Choisir un profil pour une expérience personnalisée.';

  @override
  String get authChooseSecure => 'Choisir un mot de passe sécurisé.';

  @override
  String get authCodeIncorrect => 'Code incorrect. Vérifier l\'email.';

  @override
  String get authCodeInvalid => 'Code invalide.';

  @override
  String get authCodeSentAddress =>
      'Un code à 6 chiffres a été envoyé à l\'adresse du compte.';

  @override
  String get authCodeSentEmail => 'Code envoyé par email';

  @override
  String get authConfirmPassword => 'Confirmer le mot de passe';

  @override
  String get authCreateMyAccount => 'Créer mon compte';

  @override
  String get authDobOptional => 'Date de naissance (optionnel)';

  @override
  String get authEmailAddress => 'Adresse email';

  @override
  String get authEmailHint => 'nom@email.com';

  @override
  String get authEmailVerified => 'Email vérifié !';

  @override
  String get authErrNetwork => 'Erreur réseau.';

  @override
  String get authFeatInst1 => 'Dashboard centralisé';

  @override
  String get authFeatInst2 => 'Licences multi-élèves';

  @override
  String get authFeatInst3 => 'Indicateurs de vos élèves';

  @override
  String get authFeatParent1 => 'Suivez la progression de vos enfants';

  @override
  String get authFeatParent3 => 'Achetez des contenus pour eux';

  @override
  String get authFeatStudent1 =>
      'Annales et corrigés à lire dans l’application';

  @override
  String get authFeatStudent2 => 'Quiz IA personnalisés';

  @override
  String get authFeatStudent3 => 'Certificats de tes formations terminées';

  @override
  String get authFeatTeacher1 => 'Publiez et monétisez vos contenus';

  @override
  String get authFeatTeacher2 => 'Gérez vos classes';

  @override
  String get authFeatTeacher3 => 'Revenus sur vos ventes et vos séances';

  @override
  String get authFillRequired =>
      'Tous les champs obligatoires doivent être remplis.';

  @override
  String get authFinish => 'Terminer';

  @override
  String get authFirstName => 'Prénom';

  @override
  String get authFollowCloseHint =>
      'Alertes dès qu’un événement important survient.';

  @override
  String get authFollowCloseLabel => 'Suivi rapproché';

  @override
  String get authFollowMinimalHint =>
      'Je consulterai moi-même l’espace parent.';

  @override
  String get authFollowMinimalLabel => 'Le minimum';

  @override
  String get authFollowWeeklyHint =>
      'Un résumé de la semaine, sans alerte au fil de l’eau.';

  @override
  String get authFollowWeeklyLabel => 'Rapport hebdomadaire';

  @override
  String get authForgotIntro =>
      'Saisir l\'adresse email : un lien de réinitialisation y sera envoyé.';

  @override
  String get authForgotNotReceived => 'Email non reçu ?';

  @override
  String authForgotSent(Object email) {
    return 'Email envoyé à $email. Vérifier aussi les spams.';
  }

  @override
  String get authForgotTitle => 'Mot de passe oublié';

  @override
  String get authGoToLogin => 'Aller à la connexion';

  @override
  String get authGoogleUnavailable =>
      'La connexion avec Google n\'est pas encore disponible. Utiliser l\'adresse e-mail et le mot de passe.';

  @override
  String get authGoogleFailed =>
      'La connexion avec Google n\'a pas abouti. Réessayer ou utiliser le mot de passe.';

  @override
  String get authGoogleChooseProfile =>
      'Choisir un profil pour créer le compte avec Google.';

  @override
  String get authIAm => 'Je suis…';

  @override
  String get authLastName => 'Nom';

  @override
  String get authLogMeOut => 'Me déconnecter';

  @override
  String get authLvlEns => 'ENS École Normale';

  @override
  String get authLvlEssec => 'ESSEC Commerce';

  @override
  String get authLvlFmsb => 'FMSB Médecine';

  @override
  String get authLvlPrepa => 'Prépa';

  @override
  String get authNewPassword => 'Nouveau mot de passe';

  @override
  String get authNext => 'Suivant';

  @override
  String get authOptConcours => 'Concours';

  @override
  String get authOptEconomics => 'Économique';

  @override
  String get authOptLiterary => 'Littéraire';

  @override
  String get authOptOther => 'Autre';

  @override
  String get authOptPolytechnique => 'Polytechnique';

  @override
  String get authOptScience => 'Scientifique';

  @override
  String get authOptTechnical => 'Technique';

  @override
  String get authParentFollowHint =>
      'Vous pourrez changer cette préférence à tout moment.';

  @override
  String get authParentFollowTitle =>
      'Comment souhaitez-vous suivre sa scolarité ?';

  @override
  String get authParentGoalHint =>
      'En quelques mots : réussir un examen, combler une lacune, reprendre confiance…';

  @override
  String get authParentGoalPlaceholder =>
      'Ex. Aider mon fils à progresser en maths avant le brevet';

  @override
  String get authParentGoalTitle =>
      'Quel est votre objectif pour votre enfant ?';

  @override
  String authPeriodicIntro(int days) {
    return 'Pour la sécurité du compte, l\'identité est à confirmer tous les $days jours.';
  }

  @override
  String get authSessionExpired =>
      'La session a expiré : reconnexion nécessaire.';

  @override
  String get authPhoneOptional => 'Téléphone (optionnel)';

  @override
  String get authPhoneSoon => 'Connexion par téléphone bientôt disponible !';

  @override
  String get authPwdCriteria => 'Le mot de passe ne respecte pas les critères.';

  @override
  String get authPwdUpdated =>
      'Mot de passe mis à jour ! La connexion est maintenant possible.';

  @override
  String get authResendCode => 'Renvoyer le code';

  @override
  String authResendCodeParen(Object seconds) {
    return 'Renvoyer le code (${seconds}s)';
  }

  @override
  String get authResendEmail => 'Renvoyer l\'email';

  @override
  String authResendIn(Object seconds) {
    return 'Renvoyer le code dans ${seconds}s';
  }

  @override
  String get authReset => 'Réinitialiser';

  @override
  String get authRoleInstitutionDesc =>
      'Lycée, université ou centre de formation';

  @override
  String get authRoleInstitutionLabel => 'Institution';

  @override
  String get authRoleParentDesc => 'Suivi et accompagnement de mes enfants';

  @override
  String get authRoleParentLabel => 'Parent / Tuteur';

  @override
  String get authRoleStudentDesc => 'Du BEPC aux concours des grandes écoles';

  @override
  String get authRoleStudentLabel => 'Étudiant / Apprenant';

  @override
  String get authRoleTeacherDesc =>
      'Publication de contenus et suivi des apprenants';

  @override
  String get authRoleTeacherLabel => 'Professeur / Formateur';

  @override
  String get authRule8 => 'Au moins 8 caractères';

  @override
  String get authRuleDigit => 'Au moins un chiffre';

  @override
  String get authRuleMatch => 'Les mots de passe correspondent';

  @override
  String get authRuleUpper => 'Au moins une majuscule';

  @override
  String get authPhoneInvalid =>
      'Numéro incomplet : 9 chiffres (ex. 6 90 12 34 56) ou numéro international commençant par +.';

  @override
  String get authRuleLower => 'Au moins une minuscule';

  @override
  String get authRuleSpecial => 'Au moins un caractère spécial (- _ @ ! …)';

  @override
  String get authSendCode => 'Envoyer le code';

  @override
  String get authSendLink => 'Envoyer le lien';

  @override
  String get authSignupFailed => 'Inscription impossible.';

  @override
  String get authSignupIntro => 'Quelques informations pour commencer.';

  @override
  String get authSkip => 'Passer';

  @override
  String get authSkipStep => 'Passer cette étape';

  @override
  String get authStart => 'Commencer';

  @override
  String get authStepFollowUp => 'Suivi';

  @override
  String get authStepGoal => 'Objectif';

  @override
  String get authStepLevels => 'Niveaux';

  @override
  String get authStepStream => 'Filière';

  @override
  String get authStepSubjects => 'Matières';

  @override
  String get authStudentGoalHint => 'L\'exam pour lequel tu veux te préparer.';

  @override
  String get authStudentGoalTitle => 'Quel est ton objectif ?';

  @override
  String get authStudentLevelHint =>
      'WinAI adapte le contenu à ton niveau scolaire.';

  @override
  String get authStudentLevelTitle => 'Quel est ton niveau ?';

  @override
  String get authStudentStreamHint =>
      'Pour mieux cibler les ressources disponibles.';

  @override
  String get authStudentStreamTitle => 'Quelle est ta filière ?';

  @override
  String get authSuccessInstitution =>
      'Gérez votre établissement depuis votre tableau de bord.';

  @override
  String get authSuccessParent => 'Vous pouvez maintenant suivre vos enfants.';

  @override
  String get authSuccessStudent => 'Ton profil est prêt. Commence à réviser !';

  @override
  String get authSuccessTeacher => 'Publiez votre premier contenu !';

  @override
  String get authTeacherLevelsHint =>
      'Utile pour situer vos contenus et, plus tard, votre profil Mode Tuteur.';

  @override
  String get authTeacherLevelsTitle => 'Quels niveaux couvrez-vous ?';

  @override
  String get authTeacherSubjectsHint =>
      'On adapte votre espace professeur et les suggestions WinAI à vos matières.';

  @override
  String get authTeacherSubjectsTitle => 'Quelles matières enseignez-vous ?';

  @override
  String get authVerify => 'Vérifier';

  @override
  String get authVerifyEmailTitle => 'Vérification email';

  @override
  String get authVerifyItsYou => 'Vérification d\'identité';

  @override
  String authWelcomeName(Object name) {
    return 'Bienvenue sur WinPlus, $name !';
  }

  @override
  String get authWelcomeSlide1Subtitle =>
      'WinAI explique chaque exercice étape par étape, génère des quiz, repère tes lacunes et construit ton plan de révision jusqu\'au jour de l\'examen.';

  @override
  String get authWelcomeSlide1Title => 'WinAI, ton tuteur à toute heure';

  @override
  String get authWelcomeSlide2Subtitle =>
      'Des formations en vidéo et en leçons publiées par des enseignants, ta progression suivie pas à pas et un certificat à la fin.';

  @override
  String get authWelcomeSlide2Title => 'Forme-toi avec de vrais enseignants';

  @override
  String get authWelcomeSlide3Subtitle =>
      'Choisis un tuteur par matière, réserve une séance en ligne et paie par Mobile Money.';

  @override
  String get authWelcomeSlide3Title => 'Un répétiteur, au bon moment';

  @override
  String get authXpUnlocked => '+50 XP débloqués';

  @override
  String get authYouDefault => 'toi';

  @override
  String get commonAccept => 'Accepter';

  @override
  String get commonActive => 'Actif';

  @override
  String get studentExamModuleTitle => 'Quiz de fin de module';

  @override
  String get studentExamFinalTitle => 'Examen final';

  @override
  String studentExamFinalIntro(String score) {
    return 'L’examen final couvre toute la formation : au moins $score pour obtenir le certificat.';
  }

  @override
  String get studentExamFinalLocked =>
      'Termine toutes les leçons pour ouvrir l’examen final.';

  @override
  String get studentExamStart => 'Commencer';

  @override
  String get studentExamRetry => 'Repasser';

  @override
  String get studentExamLoading => 'Chargement…';

  @override
  String get studentExamLoadFailed =>
      'Impossible de charger l’examen. Réessaie dans un instant.';

  @override
  String get studentExamPausedTitle => 'Pause de révision';

  @override
  String studentExamPausedBody(int failures, String date) {
    return '$failures échecs de suite : l’examen se rouvre le $date. Profite de ce temps pour combler tes lacunes avec WinAI.';
  }

  @override
  String studentExamRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count tentatives avant une pause de révision de 24 h.',
      one: 'Encore 1 tentative avant une pause de révision de 24 h.',
    );
    return '$_temp0';
  }

  @override
  String get studentExamWeakTitle => 'Les questions qui te posent problème';

  @override
  String get studentExamHelpTitle => 'WinAI t’aide à progresser';

  @override
  String get studentExamAskWinAI => 'Plan de révision';

  @override
  String get studentExamPractice => 'Quiz d’entraînement';

  @override
  String get studentExamStudySession => 'Session de travail';

  @override
  String get studentExamLessonsTitle => 'Leçons à revoir';

  @override
  String get studentExamNoWeakPoints =>
      '(pas de question précise : revoir l’ensemble du module)';

  @override
  String studentExamPlanPrompt(
    int failures,
    String exam,
    String course,
    String points,
  ) {
    return 'J’ai échoué $failures fois à l’examen « $exam » de la formation « $course ». Les points qui me posent problème :\n$points\nPropose-moi un plan de révision court : les leçons à revoir, des conseils de méthode et quelques exercices pour combler ces lacunes.';
  }

  @override
  String studentExamPracticePrompt(String exam, String points) {
    return 'Prépare-moi un quiz d’entraînement de 6 questions à choix multiples, avec la correction expliquée, pour l’examen « $exam », centré sur ces points :\n$points';
  }

  @override
  String get commonAll => 'Tout';

  @override
  String get studentSearchLangFr => 'Français';

  @override
  String get studentSearchLangEn => 'Anglais (GCE)';

  @override
  String get commonBack => 'Retour';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonClose => 'Fermer';

  @override
  String get commonConfirm => 'Confirmer';

  @override
  String get commonContinue => 'Continuer';

  @override
  String get commonDarkMode => 'Mode sombre';

  @override
  String get commonDecline => 'Refuser';

  @override
  String get commonDelete => 'Supprimer';

  @override
  String get commonDescription => 'Description';

  @override
  String get commonDraft => 'Brouillon';

  @override
  String get commonDuration => 'Durée';

  @override
  String get commonEdit => 'Modifier';

  @override
  String get commonFree => 'Gratuit';

  @override
  String get commonLevel => 'Niveau';

  @override
  String get commonLoading => 'Chargement…';

  @override
  String get commonLogout => 'Se déconnecter';

  @override
  String get commonNetworkError => 'Erreur réseau';

  @override
  String get commonOnline => 'En ligne';

  @override
  String get commonPending => 'En attente';

  @override
  String get commonPublished => 'Publié';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonSeeAll => 'Voir tout';

  @override
  String get commonSend => 'Envoyer';

  @override
  String get commonSubject => 'Matière';

  @override
  String get commonToday => 'Aujourd\'hui';

  @override
  String get commonWinaiAlerts => 'Alertes WinAI';

  @override
  String get commonWinaiMemory => 'Mémoire WinAI';

  @override
  String get commonWinaiThinking => 'WinAI réfléchit…';

  @override
  String get commonYesterday => 'Hier';

  @override
  String get continueWithGoogle => 'Continuer avec Google';

  @override
  String get continueWithPhone => 'Continuer avec le téléphone';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get dataSubjectChemistry => 'Chimie';

  @override
  String get dataSubjectComputing => 'Informatique';

  @override
  String get dataSubjectComputingShort => 'Info';

  @override
  String get dataSubjectEnglish => 'Anglais';

  @override
  String get dataSubjectFrench => 'Français';

  @override
  String get dataSubjectHistGeo => 'Histoire-Géo';

  @override
  String get dataSubjectHistGeoShort => 'Hist-Géo';

  @override
  String get dataSubjectMath => 'Mathématiques';

  @override
  String get dataSubjectMathShort => 'Maths';

  @override
  String get dataSubjectPhilosophy => 'Philosophie';

  @override
  String get dataSubjectPhilosophyShort => 'Philo';

  @override
  String get dataSubjectPhysics => 'Physique';

  @override
  String get dataTypeBook => 'Livre';

  @override
  String get dataTypeCorrection => 'Correction';

  @override
  String get dataTypePaper => 'Épreuve';

  @override
  String get email => 'Email';

  @override
  String get fillAllFields => 'Tous les champs doivent être remplis.';

  @override
  String fmtDateAtTime(String date, String time) {
    return '$date à $time';
  }

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get forumAll => 'Tous';

  @override
  String get forumAnonymous => 'Anonyme';

  @override
  String get forumCatDiscussions => 'Discussions';

  @override
  String get forumCatHelp => 'Aide';

  @override
  String get forumCatQuestions => 'Questions';

  @override
  String get forumCatResources => 'Ressources';

  @override
  String get forumCategory => 'Catégorie';

  @override
  String get forumContentField => 'Contenu *';

  @override
  String get forumContentHint => 'Détaille ta question…';

  @override
  String get forumEmptyCategory => 'Aucun thread dans cette catégorie.';

  @override
  String forumError(Object error) {
    return 'Erreur: $error';
  }

  @override
  String get forumNewThread => 'Nouveau thread';

  @override
  String get forumPublish => 'Publier';

  @override
  String get forumReplyHint => 'Ta réponse…';

  @override
  String get forumRoleTeacher => 'Prof';

  @override
  String get forumSolved => 'Résolu';

  @override
  String get forumThread => 'Thread';

  @override
  String get forumTitle => 'Forum';

  @override
  String get forumTitleField => 'Titre *';

  @override
  String get forumTitleHint => 'Ta question ou ton sujet…';

  @override
  String get instAccountAdmins => 'Administrateurs';

  @override
  String get instAccountBilling => 'Facturation & reçus';

  @override
  String get instAccountGroups => 'Groupes & classes';

  @override
  String get instAccountLicense => 'Licence WinPlus : sièges et renouvellement';

  @override
  String get instAccountReports => 'Rapports exportables';

  @override
  String get instAccountSchool => 'Compte établissement';

  @override
  String get instAccountTutoring => 'Tutorat & portefeuille';

  @override
  String get instAiHint => 'Analyse, benchmark, plan d\'action…';

  @override
  String get instAiSuggestion1 => 'Analyse de cohorte';

  @override
  String get instAiSuggestion3 => 'Plan d\'action prioritaire';

  @override
  String get instAiSuggestion4 => 'Benchmark national';

  @override
  String get instAiTagline =>
      'Votre auditeur analytique & stratège institutionnel';

  @override
  String get instAnalyticsByGroup => 'Performance par groupe';

  @override
  String get instAnalyticsDownloadsMonth => 'Téléch./mois';

  @override
  String get instAnalyticsQuizMonth => 'Quiz/mois';

  @override
  String get instCatalogAssign => 'Assigner';

  @override
  String get instCatalogLicenseInfo =>
      'Licence établissement : contenus assignables à tous vos groupes.';

  @override
  String instDashActiveStudents(Object pct) {
    return 'Élèves actifs$pct';
  }

  @override
  String get instDashActiveStudentsLower => 'élèves actifs';

  @override
  String get instDashAiPlan => 'Plan d\'action IA';

  @override
  String get instDashAlertsInfo =>
      'Analysez les performances de vos groupes et identifiez les élèves à risque.';

  @override
  String get instDashDirectory => 'Annuaire';

  @override
  String get instDashNoLicense => 'Sans licence active';

  @override
  String get instDashQuickActions => 'Actions rapides';

  @override
  String get instDashQuizMonth => 'Quiz ce mois';

  @override
  String instDashStudentsCount(Object n) {
    return '$n élèves';
  }

  @override
  String instDashUrgent(Object n) {
    return '$n élèves nécessitent une attention urgente';
  }

  @override
  String get instDirActive => 'Actifs';

  @override
  String get instDirAddError => 'Impossible d\'ajouter cet élève';

  @override
  String get instDirAddSuccess => 'Élève ajouté avec succès';

  @override
  String get instDirAvg => 'Moyenne';

  @override
  String instDirCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'élèves',
      one: 'élève',
    );
    return '$count $_temp0';
  }

  @override
  String get instDirEmailRequired => 'Email requis';

  @override
  String get instDirGroup => 'Groupe';

  @override
  String get instDirNoInstitution => 'Aucune institution associée.';

  @override
  String get instDirNoStudent => 'Aucun élève trouvé.';

  @override
  String get instDirSearchHint => 'Rechercher par nom ou email…';

  @override
  String get instDirStudents => 'Élèves';

  @override
  String get instDirTitle => 'Annuaire des élèves';

  @override
  String get instEndorseAction => 'Cautionner';

  @override
  String get instEndorseBadge => 'Cautionné';

  @override
  String get instEndorseChangeDate => 'Changer la date';

  @override
  String get instEndorseConfirm => 'Confirmer la caution';

  @override
  String get instEndorseEmpty =>
      'Aucun répétiteur rattaché à votre établissement pour le moment.';

  @override
  String get instEndorseHowHint =>
      'Entretien, pièce d\'identité vue en mains propres, contrat…';

  @override
  String get instEndorseHowLabel => 'Comment l\'avez-vous vérifié ?';

  @override
  String get instEndorseIntro =>
      'Si votre établissement a vérifié un répétiteur par ses propres moyens, cautionnez-le : il pourra proposer des séances présentielles. Vous pouvez retirer la caution à tout moment ; retirer le rattachement la retire aussi.';

  @override
  String get instEndorseNotEndorsed => 'Non cautionné';

  @override
  String instEndorseOnDate(Object date) {
    return 'Le $date';
  }

  @override
  String get instEndorseOtherRoute =>
      'Déjà vérifié pour le présentiel par une autre voie';

  @override
  String get instEndorseReasonLabel => 'Motif (transmis au répétiteur)';

  @override
  String get instEndorseRevoke => 'Retirer la caution';

  @override
  String get instEndorseRevokeAction => 'Retirer';

  @override
  String get instEndorseRevokeText =>
      'S\'il n\'est pas vérifié par une autre voie, il ne pourra plus proposer de séances présentielles.';

  @override
  String get instEndorseRevokeTitle => 'Retirer la caution ?';

  @override
  String get instEndorseRevoked => 'Caution retirée.';

  @override
  String get instEndorseSaved => 'Caution enregistrée.';

  @override
  String get instEndorseScreenTitle => 'Cautions des répétiteurs';

  @override
  String get instEndorseSheetInfo =>
      'Il pourra proposer des séances présentielles, avec le badge « Caution : votre établissement ».';

  @override
  String get instEndorseThisTutor => 'ce répétiteur';

  @override
  String instEndorseTitle(Object name) {
    return 'Cautionner $name';
  }

  @override
  String instEndorseVerifiedBy(Object name) {
    return 'Vérifié par $name';
  }

  @override
  String get instEndorseVerifierLabel => 'Vérifié par (nom et fonction)';

  @override
  String get instGroupAddStudents => 'Ajouter des élèves';

  @override
  String get instGroupAssignInfo =>
      'Sélectionnez des contenus depuis le catalogue pour les affecter à ce groupe.';

  @override
  String get instGroupAssignResources => 'Attribuer ressources';

  @override
  String instGroupAssignTo(Object name) {
    return 'Attribuer à $name';
  }

  @override
  String get instGroupBrowseCatalog => 'Parcourir le catalogue';

  @override
  String get instGroupCreateError => 'Erreur lors de la création du groupe.';

  @override
  String get instGroupCreateSubmit => 'Créer le groupe';

  @override
  String get instGroupCreated => 'Groupe créé !';

  @override
  String instGroupCreatedSummary(Object name, Object count) {
    return '$name  $count élève(s) ajouté(s).';
  }

  @override
  String get instGroupLevelLabel => 'Niveau *';

  @override
  String get instGroupLevelLicence => 'Licence';

  @override
  String get instGroupNameLabel => 'Nom du groupe *';

  @override
  String get instGroupNoMembers => 'Aucun élève dans ce groupe.';

  @override
  String get instGroupSearch => 'Rechercher un groupe…';

  @override
  String get instGroupSearchStudent => 'Rechercher un élève…';

  @override
  String get instGroupSeeStudents => 'Voir élèves';

  @override
  String instGroupSelected(Object count) {
    return '$count sélectionné(s)';
  }

  @override
  String instLicenseAccount(Object id) {
    return 'Compte $id';
  }

  @override
  String instLicenseAiBudget(Object value) {
    return 'Budget WinAI de l\'établissement utilisé : $value %';
  }

  @override
  String get instLicenseAutoRenew =>
      'Renouvellement automatique par le portefeuille';

  @override
  String instLicenseGridMin(Object min, Object perTeacher) {
    return 'Minimum $min places, une place enseignant pour $perTeacher élèves.';
  }

  @override
  String instLicenseGridPrices(Object tiers) {
    return 'Prix TTC par élève et par an : $tiers.';
  }

  @override
  String instLicenseGridTier(Object price, Object seats) {
    return '$price XAF dès $seats places';
  }

  @override
  String instLicenseHeading(Object status) {
    return 'Licence $status';
  }

  @override
  String get instLicenseNegotiated => 'Négociée';

  @override
  String instLicensePastDue(Object date) {
    return 'Solde insuffisant au renouvellement : rechargez le portefeuille avant le $date.';
  }

  @override
  String get instLicensePaymentFrom =>
      'Paiement depuis le portefeuille de l\'établissement.';

  @override
  String instLicensePeriod(Object start, Object end) {
    return 'Du $start au $end';
  }

  @override
  String get instLicensePromo => 'Code promo';

  @override
  String get instLicensePurchase => 'Souscrire avec le portefeuille';

  @override
  String get instLicensePurchaseError => 'Souscription impossible.';

  @override
  String instLicenseQuoteLine(Object price, Object teacherSeats, Object date) {
    return '$price XAF par élève · $teacherSeats places enseignants · jusqu\'au $date';
  }

  @override
  String instLicenseQuoteTotal(Object amount) {
    return 'Total : $amount XAF TTC';
  }

  @override
  String get instLicenseRelease => 'Libérer';

  @override
  String get instLicenseReleaseError => 'Libération impossible.';

  @override
  String get instLicenseRenewWallet => 'Renouveler avec le portefeuille';

  @override
  String get instLicenseSeatBenefits =>
      'Chaque place ouvre à l\'élève le catalogue, le plan d\'étude, la session guidée, Exam Coach et un bonus WinAI ; une place enseignant ouvre les outils du plan Pro et une part de 75 % sur le tutorat.';

  @override
  String get instLicenseSeatsInfo =>
      'Une place élève est attribuée quand l\'élève accepte son rattachement ; une place enseignant quand le professeur accepte l\'affiliation.';

  @override
  String get instLicenseSeatsTitle => 'Places attribuées';

  @override
  String get instLicenseStatusEnded => 'Terminée';

  @override
  String get instLicenseStudentSeats => 'Places élèves';

  @override
  String instLicenseStudentSeatsUsed(Object used, Object total) {
    return 'Sièges élèves : $used / $total';
  }

  @override
  String get instLicenseSubscribeTitle => 'Souscrire une licence';

  @override
  String instLicenseTeacherSeatsUsed(Object used, Object total) {
    return 'Sièges enseignants : $used / $total';
  }

  @override
  String get instLicenseTermQuarter => 'Trimestre';

  @override
  String get instLicenseTermYear => 'Année scolaire';

  @override
  String get instLicenseTitle => 'Licence WinPlus';

  @override
  String instLicenseTrial(Object days, Object seats) {
    return 'Essai gratuit ($days jours, $seats places)';
  }

  @override
  String get instLicenseTrialError => 'Essai indisponible.';

  @override
  String get instLicenseUnavailable => 'Licence indisponible.';

  @override
  String get instLicenseUpdateError => 'Modification impossible.';

  @override
  String get instLicenseWait => 'Patientez…';

  @override
  String get instMySchool => 'Mon établissement';

  @override
  String get instPlanActionsDone => 'actions réalisées';

  @override
  String get instPlanDone => 'Réalisé';

  @override
  String get instPlanEmpty =>
      'WinAI n\'a proposé aucune action pour cette semaine.';

  @override
  String get instPlanForbidden =>
      'Votre compte n\'a pas accès au plan d\'action de l\'établissement.';

  @override
  String instPlanImpact(Object impact) {
    return 'Impact attendu : $impact';
  }

  @override
  String get instPlanMarkDone => 'Marquer comme fait';

  @override
  String instPlanPriority(Object n) {
    return 'Priorité $n';
  }

  @override
  String instPlanSummaryActions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'actions prioritaires',
      one: 'action prioritaire',
      zero: 'action prioritaire',
    );
    return ', et recommande $count $_temp0.';
  }

  @override
  String instPlanSummaryAtRisk(Object n) {
    return ', dont $n en zone critique';
  }

  @override
  String instPlanSummaryStudents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'élèves',
      one: 'élève',
      zero: 'élève',
    );
    return 'WinAI a analysé $count $_temp0';
  }

  @override
  String get instPlanTitle => 'Plan d\'action WinAI';

  @override
  String get instPlanUnavailable =>
      'Le plan d\'action WinAI est indisponible pour le moment.';

  @override
  String get instReportAtRiskSub => 'Élèves nécessitant une intervention';

  @override
  String get instReportAtRiskTitle => 'Rapport élèves à risque';

  @override
  String get instReportGeneratePdf => 'Générer PDF';

  @override
  String get instReportGenerated => 'Rapport généré !';

  @override
  String get instReportGenerating => 'Génération en cours...';

  @override
  String get instReportGlobalSub => 'Vue d\'ensemble de tous les élèves';

  @override
  String get instReportGlobalTitle => 'Rapport de performance global';

  @override
  String get instReportGroupSub => 'Comparaison des classes, taux de réussite';

  @override
  String get instReportGroupTitle => 'Rapport par classe';

  @override
  String get instReportIndividualSub => 'Progression détaillée d\'un élève';

  @override
  String get instReportIndividualTitle => 'Rapport individuel élève';

  @override
  String instReportReady(Object title) {
    return 'Votre rapport \"$title\" est prêt.';
  }

  @override
  String get instReportWait => 'Patientez...';

  @override
  String get instReportsTitle => 'Rapports';

  @override
  String get instRiskActionPlan => 'Plan d\'action';

  @override
  String get instRiskContact => 'Contacter';

  @override
  String get instRiskCritical => 'Critique';

  @override
  String instRiskCriticalCount(Object n) {
    return '$n critiques';
  }

  @override
  String get instRiskEmpty => 'Aucun élève dans cette catégorie.';

  @override
  String instRiskInactiveFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Inactif depuis $n jours',
      one: 'Inactif depuis 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get instRiskModerate => 'Modéré';

  @override
  String instRiskScore(Object n) {
    return 'Moyenne : $n';
  }

  @override
  String get instRiskTitle => 'Élèves à risque';

  @override
  String get instRiskWeakSubject => 'Matière faible ';

  @override
  String instStudentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'élèves',
      one: 'élève',
      zero: 'élève',
    );
    return '$count $_temp0';
  }

  @override
  String get language => 'Langue';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageHint =>
      'La langue de l\'application, des e-mails et des notifications.';

  @override
  String get legalCgu1Body =>
      'Les présentes Conditions Générales d\'Utilisation (CGU) régissent l\'accès et l\'utilisation de la plateforme WinPlus, application mobile éducative destinée aux élèves, parents et enseignants du système scolaire camerounais.';

  @override
  String get legalCgu1Title => '1. Objet';

  @override
  String get legalCgu2Body =>
      'L\'accès à WinPlus est ouvert à toute personne disposant d\'un appareil compatible et d\'une connexion internet. Certaines fonctionnalités nécessitent la création d\'un compte. L\'inscription est gratuite pour le plan de base.';

  @override
  String get legalCgu2Title => '2. Accès à la plateforme';

  @override
  String get legalCgu3Body =>
      'Vous êtes responsable de la confidentialité de vos identifiants. Toute activité effectuée depuis votre compte vous est attribuée. En cas de compromission, contactez-nous immédiatement à support@winplus.cm.';

  @override
  String get legalCgu3Title => '3. Comptes utilisateurs';

  @override
  String get legalCgu4Body =>
      'Les contenus publiés sur WinPlus (épreuves, corrections, quiz) sont protégés par le droit d\'auteur. Leur reproduction, redistribution ou revente sans autorisation est strictement interdite.';

  @override
  String get legalCgu4Title => '4. Contenu et propriété intellectuelle';

  @override
  String get legalCgu5Body =>
      'Les plans payants (Starter, Expert, Institution) sont facturés mensuellement via Mobile Money (MTN MoMo, Orange Money) ou carte bancaire. Les tarifs sont affichés en francs CFA (XAF) et peuvent évoluer avec préavis de 30 jours.';

  @override
  String get legalCgu5Title => '5. Abonnements et paiements';

  @override
  String get legalCgu6Body =>
      'Vous pouvez résilier votre abonnement à tout moment depuis votre profil. La résiliation prend effet à la fin de la période de facturation en cours. Aucun remboursement partiel n\'est accordé.';

  @override
  String get legalCgu6Title => '6. Résiliation';

  @override
  String get legalCgu7Body =>
      'WinPlus s\'efforce de maintenir la plateforme disponible 24h/24, mais ne saurait être tenue responsable des interruptions de service, pertes de données ou inexactitudes dans les contenus.';

  @override
  String get legalCgu7Title => '7. Responsabilité';

  @override
  String get legalCgu8Body =>
      'Les présentes CGU sont soumises au droit camerounais. Tout litige sera porté devant les juridictions compétentes de Yaoundé, Cameroun.';

  @override
  String get legalCgu8Title => '8. Droit applicable';

  @override
  String get legalCguTitle => 'Conditions Générales d\'Utilisation';

  @override
  String get legalContactBody =>
      'Pour toute question : support@winplus.cm\nWinPlus SAS  Yaoundé, Cameroun';

  @override
  String get legalContactTitle => 'Contact';

  @override
  String get legalLastUpdated => 'Dernière mise à jour : 1er juin 2025';

  @override
  String get legalPriv1Body =>
      'WinPlus collecte les données suivantes :\n• Données d\'identification : nom, prénom, adresse e-mail\n• Données de navigation : contenus consultés, résultats de quiz\n• Données de paiement : transmises directement à nos prestataires (MTN, Orange)\n• Données d\'appareil : modèle, système d\'exploitation, identifiant publicitaire';

  @override
  String get legalPriv1Title => '1. Données collectées';

  @override
  String get legalPriv2Body =>
      'Vos données sont utilisées pour :\n• Fournir et personnaliser les services WinPlus\n• Générer des recommandations pédagogiques via WinAI\n• Traiter vos paiements et gérer votre abonnement\n• Améliorer la plateforme via des analyses agrégées anonymisées';

  @override
  String get legalPriv2Title => '2. Finalités du traitement';

  @override
  String get legalPriv3Body =>
      'Le traitement repose sur votre consentement (art. 4 loi n° 2010/012 du Cameroun sur les communications électroniques) et sur l\'exécution du contrat de service que représentent les présentes CGU.';

  @override
  String get legalPriv3Title => '3. Base légale';

  @override
  String get legalPriv4Body =>
      'Vos données sont conservées pendant la durée de votre relation contractuelle avec WinPlus, augmentée de 3 ans à des fins de preuve. Les données de navigation sont anonymisées après 13 mois.';

  @override
  String get legalPriv4Title => '4. Conservation des données';

  @override
  String get legalPriv5Body =>
      'WinPlus ne vend pas vos données. Elles peuvent être partagées avec :\n• Nos hébergeurs (serveurs sécurisés en Europe)\n• Nos prestataires de paiement (MTN, Orange, Stripe)\n• Les autorités compétentes en cas d\'obligation légale';

  @override
  String get legalPriv5Title => '5. Partage des données';

  @override
  String get legalPriv6Body =>
      'Conformément à la législation applicable, vous disposez des droits d\'accès, de rectification, d\'effacement, de portabilité et d\'opposition. Exercez-les en écrivant à privacy@winplus.cm.';

  @override
  String get legalPriv6Title => '6. Vos droits';

  @override
  String get legalPriv7Body =>
      'L\'application utilise des identifiants anonymes pour mesurer les performances et améliorer l\'expérience utilisateur. Vous pouvez les désactiver dans les paramètres de votre appareil.';

  @override
  String get legalPriv7Title => '7. Cookies et traceurs';

  @override
  String get legalPrivacyTitle => 'Politique de Confidentialité';

  @override
  String get login => 'Se connecter';

  @override
  String get loginSubtitle => 'Connexion au compte WinPlus.';

  @override
  String get loginTitle => 'Bon retour !';

  @override
  String msgDaysAgo(Object n) {
    return 'il y a ${n}j';
  }

  @override
  String get msgEmpty => 'Aucune conversation.';

  @override
  String get msgEmptyHint =>
      'Contacter un professeur depuis la fiche d\'un élève.';

  @override
  String get msgHint => 'Écrire un message…';

  @override
  String msgHoursAgo(Object n) {
    return 'il y a ${n}h';
  }

  @override
  String msgMinutesAgo(Object n) {
    return 'il y a $n min';
  }

  @override
  String get msgNow => 'maintenant';

  @override
  String get msgRoleUser => 'Utilisateur';

  @override
  String get msgStartConversation => 'Commencer la conversation.';

  @override
  String get msgTitle => 'Messages';

  @override
  String get noAccountYet => 'Pas encore de compte ? ';

  @override
  String get orContinueWith => 'ou continuer avec';

  @override
  String get parentAddChildEmailLabel => 'Email de l\'enfant *';

  @override
  String get parentAddChildIntro =>
      'Entrez l\'adresse email du compte WinPlus de votre enfant pour le lier à votre espace parent.';

  @override
  String get parentAddChildInvalidEmail => 'Veuillez saisir un email valide.';

  @override
  String get parentAddChildLink => 'Lier l\'enfant';

  @override
  String get parentAddChildNoCatalog =>
      'Votre plan n\'ouvre pas le catalogue à vos enfants.';

  @override
  String get parentAddChildNotFound =>
      'Aucun élève trouvé avec cet email, ou déjà lié.';

  @override
  String parentAddChildPlanLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'enfants',
      one: 'enfant',
      zero: 'enfant',
    );
    return 'Votre plan suit $count $_temp0, sans catalogue pour eux. Un plan parent ouvre le catalogue et les alertes WinAI.';
  }

  @override
  String get parentAddChildSuccess =>
      'Enfant ajouté à votre compte avec succès.';

  @override
  String get parentAddChildTitle => 'Ajouter un enfant';

  @override
  String get parentAiHint => 'Posez votre question sur la scolarité…';

  @override
  String get parentAiSuggestion1 => 'Mon enfant est en difficulté';

  @override
  String get parentAiSuggestion2 => 'Plan de révision maison';

  @override
  String get parentAiSuggestion3 => 'Analyse ses résultats';

  @override
  String get parentAiSuggestion4 => 'Comment le motiver ?';

  @override
  String get parentAiTagline => 'Votre conseiller familial chaleureux';

  @override
  String get parentAlbumGoals => 'Objectifs de l\'année';

  @override
  String get parentAlbumIntensity => 'Moments d\'intensité';

  @override
  String parentAlbumMeta(Object year, Object date) {
    return 'Année scolaire $year · mis à jour le $date';
  }

  @override
  String parentAlbumNotGenerated(Object name) {
    return 'L\'album de $name n\'a pas encore été généré cette année.';
  }

  @override
  String get parentAlbumProgress => 'Progression observée';

  @override
  String get parentAlbumReportCard => 'Bulletin';

  @override
  String get parentAlbumSubjects => 'Matières travaillées';

  @override
  String parentAlbumTitle(Object name) {
    return 'Album de l\'année de $name';
  }

  @override
  String get parentAlbumTopContents => 'Contenus les plus consultés';

  @override
  String get parentAlertBadgeHigh => 'Alerte';

  @override
  String get parentAlertBadgeInfo => 'Info';

  @override
  String get parentAlertBadgeMedium => 'Attention';

  @override
  String get parentAlertsAllGood => 'Tout va bien pour vos enfants !';

  @override
  String get parentAlertsIntro =>
      'WinAI surveille les progrès de vos enfants et vous alerte en temps réel.';

  @override
  String get parentAlertsNone => 'Aucune alerte active.';

  @override
  String get parentAlertsRecent => 'Alertes récentes';

  @override
  String get parentAlertsSeeActivity => 'Voir l\'activité';

  @override
  String get parentAlertsTip1Text =>
      'Encouragez les sessions courtes régulières plutôt que les longues sessions irrégulières. La rétention est bien meilleure.';

  @override
  String get parentAlertsTip1Title => 'Sessions courtes et régulières';

  @override
  String get parentAlertsTip2Text =>
      'Les quiz quotidiens améliorent la rétention de 40% par rapport à la lecture passive.';

  @override
  String get parentAlertsTip2Title => 'Quiz quotidiens';

  @override
  String get parentAlertsTip3Text =>
      'Fixez un objectif d\'examen précis avec votre enfant  une date et un examen concrets  pour le motiver efficacement.';

  @override
  String get parentAlertsTip3Title => 'Objectif clair';

  @override
  String get parentAlertsTipsTitle => 'Conseils WinAI';

  @override
  String get parentBuyBalance => 'Solde disponible';

  @override
  String get parentBuyContentForChild => 'Acheter du contenu pour un enfant';

  @override
  String parentBuyFor(Object name) {
    return 'Acheter pour $name';
  }

  @override
  String get parentBuyNoContent => 'Aucun contenu disponible pour le moment.';

  @override
  String get parentBuyNoSubscription =>
      'Aucun abonnement payant actif : abonnez-vous pour obtenir des crédits à dépenser pour vos enfants.';

  @override
  String parentBuyRecommended(Object name, Object level) {
    return 'Contenu recommandé pour $name$level';
  }

  @override
  String get parentBuyTitle => 'Acheter pour…';

  @override
  String get parentBuyWhichChild => 'Pour quel enfant ?';

  @override
  String parentBuyConfirmTitle(String name) {
    return 'Offrir ce contenu à $name ?';
  }

  @override
  String parentBuyConfirmBody(String title, String price, String name) {
    return '« $title » ($price XAF) est payé depuis votre portefeuille, puis ajouté à l\'espace de $name.';
  }

  @override
  String get parentBuyConfirm => 'Acheter';

  @override
  String parentBuyDone(String title, String name) {
    return '« $title » est maintenant dans l\'espace de $name.';
  }

  @override
  String get parentBuyTopUpTitle => 'Solde insuffisant';

  @override
  String parentBuyTopUpBody(String missing, String price) {
    return 'Il manque $missing XAF dans votre portefeuille. Vous pouvez régler ce contenu ($price XAF) par Mobile Money.';
  }

  @override
  String get parentBuyPayMomo => 'Payer par Mobile Money';

  @override
  String get parentChildActivityWeek => 'Activité cette semaine';

  @override
  String get parentChildAiWeek => 'IA/sem.';

  @override
  String get parentChildAllGood => 'Tout va bien !';

  @override
  String get parentChildAvgScore30 => 'Score moyen sur 30 jours';

  @override
  String get parentChildAvgScoreShort => 'Score moy.';

  @override
  String get parentChildBestSubject => 'Meilleure matière';

  @override
  String parentChildCatalogFiltered(Object name) {
    return 'Catalogue filtré pour $name';
  }

  @override
  String get parentChildDownloadsWeek => 'Téléch./sem.';

  @override
  String get parentChildEncourage => 'Encourager';

  @override
  String get parentChildGenerateQuiz => 'Générer un quiz';

  @override
  String get parentChildInactive => 'Inactif';

  @override
  String get parentChildLastQuiz => 'Dernier quiz';

  @override
  String get parentChildNoRecentActivity => 'Aucune activité récente.';

  @override
  String get parentChildNoResults => 'Pas encore de résultats ce mois-ci.';

  @override
  String get parentChildQuizGenerating => 'Quiz en cours de génération...';

  @override
  String get parentChildQuizWeek => 'Quiz/sem.';

  @override
  String get parentChildRecentActivity => 'Activité récente';

  @override
  String parentChildRegular(Object name) {
    return '$name est régulier(e) dans ses révisions.';
  }

  @override
  String get parentChildScoreBySubject => 'Score moyen par matière (30 jours)';

  @override
  String get parentChildSeeResources => 'Voir ressources';

  @override
  String get parentChildTabActivity => 'Activité';

  @override
  String get parentChildTabAlbum => 'Album';

  @override
  String get parentChildTabExamWatch => 'Veille examen';

  @override
  String get parentChildTabGoals => 'Objectifs';

  @override
  String get parentChildTabPortrait => 'Portrait';

  @override
  String get parentChildToWorkOn => 'À travailler';

  @override
  String parentChildrenLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'enfants',
      one: 'enfant',
      zero: 'enfant',
    );
    return '$count $_temp0 max avec votre plan';
  }

  @override
  String get parentCoveredAll =>
      'Votre plan couvre tous vos enfants liés : il n’y a rien à choisir.';

  @override
  String get parentCoveredBadge => 'Couvert';

  @override
  String get parentCoveredCustom => 'Choix enregistré';

  @override
  String get parentCoveredDefault =>
      'Par défaut, les enfants liés en premier sont couverts';

  @override
  String get parentCoveredLoadError =>
      'Les informations n’ont pas pu être chargées.';

  @override
  String get parentCoveredMore => 'Couvrir plus d’enfants';

  @override
  String parentCoveredNextChange(Object date) {
    return 'prochain changement possible le $date';
  }

  @override
  String get parentCoveredOnePerPeriod =>
      'un changement par période d’abonnement';

  @override
  String get parentCoveredSave => 'Enregistrer le choix';

  @override
  String get parentCoveredSaved =>
      'Votre choix est enregistré : il s’applique tout de suite.';

  @override
  String parentCoveredSubMany(Object max, Object total) {
    return 'Votre plan couvre $max enfants sur $total liés : catalogue, bonus WinAI et alertes.';
  }

  @override
  String parentCoveredSubOne(Object max, Object total) {
    return 'Votre plan couvre $max enfant sur $total liés : catalogue, bonus WinAI et alertes.';
  }

  @override
  String get parentCoveredTitle => 'Enfants couverts';

  @override
  String parentCoveredUpTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'enfants',
      one: 'enfant',
      zero: 'enfant',
    );
    return 'Votre plan couvre jusqu’à $count $_temp0 et tous vos enfants liés sont couverts.';
  }

  @override
  String get parentDashAlertsAdvice => 'Alertes & conseils WinAI';

  @override
  String get parentDashBalance => 'Solde';

  @override
  String get parentDashChildrenFollowed => 'enfants suivis';

  @override
  String get parentDashCreditsAvail => 'crédits dispo';

  @override
  String parentDashCreditsDetail(Object allocation, Object topups) {
    return 'Dont $allocation XAF de dotation du plan et $topups XAF de recharges';
  }

  @override
  String get parentDashCreditsTitle => 'Crédits disponibles';

  @override
  String get parentDashLoadingBalance => 'Chargement du solde…';

  @override
  String get parentDashNoChild =>
      'Aucun enfant suivi. Ajoutez un enfant depuis l\'onglet Enfants.';

  @override
  String get parentDashNoCredits =>
      'Aucun crédit : les crédits sont versés avec un abonnement parent actif.';

  @override
  String parentDashPeriodEndIn(Object plan, Object days) {
    return 'Plan $plan · Fin de période dans $days jours';
  }

  @override
  String parentDashRenewalEvent(Object plan) {
    return 'Fin de période · plan $plan';
  }

  @override
  String get parentDashSeeSubscription => 'Voir l\'abonnement';

  @override
  String get parentDashUpcomingEvents => 'Évènements à venir';

  @override
  String parentDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jours',
      one: 'jour',
      zero: 'jour',
    );
    return 'Il y a $count $_temp0';
  }

  @override
  String get parentEncourageChooseTemplate => 'Choisir un modèle';

  @override
  String get parentEncourageHint => 'Votre message...';

  @override
  String get parentEncourageOrWrite => 'Ou écrire un message personnalisé';

  @override
  String get parentEncourageSendError =>
      'Impossible d\'envoyer le message. Réessayez.';

  @override
  String parentEncourageSent(Object name) {
    return 'Message envoyé à $name !';
  }

  @override
  String get parentEncourageSub => 'Choisissez un message ou écrivez le vôtre';

  @override
  String parentEncourageTitle(Object name) {
    return 'Encourager $name';
  }

  @override
  String parentEncourageTpl1(Object name) {
    return 'Continue comme ça $name, je suis fier(e) de toi !';
  }

  @override
  String parentEncourageTpl2(Object name) {
    return 'N\'oublie pas de réviser la Chimie ce soir $name !';
  }

  @override
  String parentEncourageTpl3(Object name) {
    return '$name, tu peux le faire  le BAC approche !';
  }

  @override
  String parentEncourageTpl4(Object name, Object score) {
    return '$name, $score cette semaine, c\'est excellent !';
  }

  @override
  String get parentEncourageYourScore => 'ton score';

  @override
  String parentEventInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jours',
      one: 'jour',
      zero: 'jour',
    );
    return 'dans $count $_temp0';
  }

  @override
  String get parentEventToday => 'aujourd\'hui';

  @override
  String get parentGoalActiveTitle => 'Objectifs actifs co-construits';

  @override
  String parentGoalDeadlineOn(Object date) {
    return 'Échéance : $date';
  }

  @override
  String get parentGoalFieldDescription => 'Description (optionnel)';

  @override
  String get parentGoalIntro =>
      'Votre proposition attend l\'accord de votre enfant : il peut l\'accepter telle quelle, l\'ajuster, ou la refuser.';

  @override
  String get parentGoalNoActive =>
      'Aucun objectif co-construit actif pour le moment.';

  @override
  String get parentGoalNoPending => 'Aucune proposition en attente de réponse.';

  @override
  String get parentGoalPendingTitle => 'Propositions en attente';

  @override
  String parentGoalProposeTo(Object name) {
    return 'Proposer un objectif à $name';
  }

  @override
  String get parentGoalSent => 'Proposition envoyée.';

  @override
  String get parentGoalSubmit => 'Proposer l\'objectif';

  @override
  String get parentGoalSubmitError =>
      'La proposition n\'a pas pu être envoyée. Réessayez.';

  @override
  String get parentGoalTypeAcademic => 'Scolaire';

  @override
  String get parentGoalTypePersonal => 'Personnel';

  @override
  String get parentGoalTypeSkill => 'Compétence';

  @override
  String get parentNoSubscription => 'Sans abonnement';

  @override
  String get parentPayStatusFailed => 'échoué';

  @override
  String get parentPayStatusPending => 'en attente';

  @override
  String get parentPayStatusRefundRequested => 'remboursement demandé';

  @override
  String get parentPayStatusRefunded => 'remboursé';

  @override
  String get parentPaymentsEmpty =>
      'Aucun paiement pour le moment. Vos achats, abonnements et recharges apparaîtront ici.';

  @override
  String get parentPaymentsLoadError =>
      'L\'historique n\'a pas pu être chargé.';

  @override
  String get parentPaymentsMonthSpent => 'DÉPENSES CE MOIS';

  @override
  String get parentPaymentsTitle => 'Paiements';

  @override
  String parentPlanName(Object plan) {
    return 'Plan $plan';
  }

  @override
  String get parentPortfolioAutonomy => 'Autonomie';

  @override
  String get parentPortfolioCuriosity => 'Curiosité';

  @override
  String parentPortfolioNoAutonomy(Object name) {
    return 'Pas encore de données d\'autonomie pour $name.';
  }

  @override
  String parentPortfolioNoCuriosity(Object name) {
    return 'Pas encore de données de curiosité pour $name.';
  }

  @override
  String parentPortfolioNoRegularity(Object name) {
    return 'Pas encore de données de régularité pour $name.';
  }

  @override
  String parentPortfolioNotYet(Object name) {
    return 'Le portrait de $name sera disponible après le premier calcul mensuel.';
  }

  @override
  String get parentPortfolioRegularity => 'Régularité';

  @override
  String parentPortfolioTitle(Object name) {
    return 'Portrait de $name';
  }

  @override
  String parentPortfolioUpdatedOn(Object date) {
    return 'Dernière mise à jour le $date';
  }

  @override
  String get parentProfileCovered => 'Enfants couverts par mon plan';

  @override
  String get parentProfileCredits => 'Crédits';

  @override
  String get parentProfileManageSub => 'Gérer l\'abonnement';

  @override
  String get parentProfileMyAccount => 'Mon compte';

  @override
  String get parentProfilePayments => 'Paiements & historique';

  @override
  String get parentProfileTutoring => 'Cours particuliers de mes enfants';

  @override
  String get parentResourcesIntro =>
      'D\'après les résultats de vos enfants, ces ressources cibleront leurs points faibles.';

  @override
  String get parentResourcesRecommended => 'Recommandées par WinAI';

  @override
  String get parentSubAiFree => 'Usage WinAI du plan gratuit';

  @override
  String parentSubAiMultiplier(Object n) {
    return '${n}x plus d\'usage WinAI que le plan gratuit';
  }

  @override
  String get parentSubAutoRenewOn => 'Renouvellement automatique activé';

  @override
  String get parentSubBackToFree => 'Vous repasserez sur l\'offre gratuite.';

  @override
  String get parentSubCancel => 'Résilier';

  @override
  String get parentSubCancelChange => 'Annuler ce changement';

  @override
  String get parentSubCancelConfirmTitle => 'Résilier ?';

  @override
  String parentSubCancelledUntil(Object date) {
    return 'Résilié : accès jusqu\'au $date';
  }

  @override
  String get parentSubChangePlan => 'Changer de plan';

  @override
  String get parentSubChildrenFollowed => 'Enfants suivis';

  @override
  String get parentSubDisableAutoRenew =>
      'Désactiver le renouvellement automatique';

  @override
  String get parentSubEnableAutoRenew =>
      'Renouveler automatiquement avec mon solde';

  @override
  String get parentSubFailed => 'Échoué';

  @override
  String get parentSubIncludes => 'Ce que comprend votre plan';

  @override
  String parentSubKeepAccessUntil(Object date) {
    return 'Vous gardez l\'accès jusqu\'au $date, sans remboursement de la période en cours.';
  }

  @override
  String get parentSubLimitReached => 'Limite atteinte';

  @override
  String get parentSubLoadError => 'Impossible de charger l\'abonnement.';

  @override
  String get parentSubManualRenew => 'Renouvellement manuel';

  @override
  String get parentSubMyChildren => 'Mes enfants';

  @override
  String get parentSubNoPayment => 'Aucun paiement enregistré pour l\'instant.';

  @override
  String get parentSubPaid => 'Payé';

  @override
  String get parentSubPaymentHistory => 'Historique des paiements';

  @override
  String get parentSubPaymentPending => 'Paiement en attente';

  @override
  String parentSubPendingSwitch(Object plan) {
    return 'Passage à $plan programmé à l\'échéance.';
  }

  @override
  String parentSubPeriodUntil(Object date) {
    return 'Période en cours jusqu\'au $date';
  }

  @override
  String get parentSubRenewNow => 'Renouveler maintenant';

  @override
  String get parentSubResume => 'Reprendre l\'abonnement';

  @override
  String get parentSubTitle => 'Mon Abonnement';

  @override
  String get parentSubTrial => 'Essai';

  @override
  String get parentWatchActivate => 'Activer la veille';

  @override
  String get parentWatchActivateError =>
      'Impossible d\'activer la veille pour le moment.';

  @override
  String get parentWatchBeforeExam => 'avant l\'examen';

  @override
  String parentWatchCountdown(Object n) {
    return 'J-$n';
  }

  @override
  String get parentWatchDeactivate => 'Désactiver la veille';

  @override
  String get parentWatchDeactivateError =>
      'Impossible de désactiver la veille pour le moment.';

  @override
  String get parentWatchExamDate => 'Date de l\'examen';

  @override
  String parentWatchExamOn(Object date) {
    return 'Examen le $date';
  }

  @override
  String get parentWatchExamType => 'Type d\'examen';

  @override
  String get parentWatchExamTypeHint => 'Ex : BEPC, Baccalauréat série C…';

  @override
  String get parentWatchFormRequired =>
      'Choisissez un type d\'examen et une date.';

  @override
  String get parentWatchIntro =>
      'Un suivi rapproché pendant la période d\'examen : WinAI adapte ses conseils et vous propose des questions pertinentes dans l\'assistant familial.';

  @override
  String get parentWatchSubmitError =>
      'La veille n\'a pas pu être activée. Réessayez.';

  @override
  String get parentWatchTitle => 'Veille d\'examen';

  @override
  String get password => 'Mot de passe';

  @override
  String get roleInstitution => 'Établissement';

  @override
  String get roleParent => 'Parent';

  @override
  String get roleStudent => 'Élève';

  @override
  String get roleTeacher => 'Professeur';

  @override
  String get roleTutor => 'Répétiteur';

  @override
  String get shellTabAccount => 'Compte';

  @override
  String get shellTabAnalytics => 'Analyses';

  @override
  String get shellTabCatalog => 'Catalogue';

  @override
  String get shellTabChildren => 'Enfants';

  @override
  String get shellTabContent => 'Contenus';

  @override
  String get shellTabEarnings => 'Revenus';

  @override
  String get shellTabGroups => 'Groupes';

  @override
  String get shellTabHome => 'Accueil';

  @override
  String get shellTabMe => 'Moi';

  @override
  String get shellTabMessages => 'Messages';

  @override
  String get shellTabMySpace => 'Mon espace';

  @override
  String get shellTabProfile => 'Profil';

  @override
  String get shellTabResources => 'Ressources';

  @override
  String get shellTabSessions => 'Sessions';

  @override
  String get shellTabStudents => 'Étudiants';

  @override
  String get shopAccountRequiredBody =>
      'Connexion ou création de compte requise avant le paiement : le contenu acheté est rattaché au compte et reste accessible sur tous les appareils.';

  @override
  String get shopAccountRequiredTitle =>
      'Un compte est nécessaire pour acheter';

  @override
  String get shopAmount => 'Montant';

  @override
  String get shopApply => 'Appliquer';

  @override
  String get shopAwaitingConfirmation => 'En attente de confirmation…';

  @override
  String get shopBackToCatalog => 'Retour au catalogue';

  @override
  String get shopBuy => 'Acheter';

  @override
  String get shopBuyInAppBody =>
      'Ajouter ce contenu au panier, puis le régler par Mobile Money (MTN ou Orange). Il sera ensuite disponible dans l\'espace WinPlus.';

  @override
  String get shopBuyInAppTitle => 'Acheter dans l\'application';

  @override
  String get shopCartEmpty => 'Le panier est vide.';

  @override
  String get shopCartLoadFailed => 'Impossible de charger le panier.';

  @override
  String get shopCartRemoveFailed => 'Impossible de retirer cet article.';

  @override
  String get shopCartTitle => 'Mon panier';

  @override
  String get shopCheckNow => 'Vérifier maintenant';

  @override
  String get shopCheckoutStepConfirm => 'Confirmation';

  @override
  String get shopCheckoutStepSummary => 'Récapitulatif & paiement';

  @override
  String get shopContentAvailable =>
      'Les contenus sont maintenant disponibles.';

  @override
  String get shopExploreCatalog => 'Explorer le catalogue';

  @override
  String get shopInvalidPhone => 'Numéro de téléphone invalide.';

  @override
  String get shopInvoiceLoadFailed => 'Impossible de charger la facture.';

  @override
  String shopInvoiceTitle(Object number) {
    return 'Facture $number';
  }

  @override
  String get shopItems => 'Articles';

  @override
  String shopItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles',
      one: '1 article',
      zero: '0 article',
    );
    return '$_temp0';
  }

  @override
  String get shopMyOrders => 'Mes commandes';

  @override
  String get shopNoOrders => 'Aucune commande pour le moment.';

  @override
  String get shopOrder => 'Commande';

  @override
  String get shopOrderCancelled => 'Annulée';

  @override
  String get shopOrderFailed => 'Échouée';

  @override
  String get shopOrderPaid => 'Payée';

  @override
  String get shopOrderRefundRequested => 'Remboursement demandé';

  @override
  String get shopOrderRefunded => 'Remboursée';

  @override
  String shopPayAmount(Object amount) {
    return 'Payer $amount XAF';
  }

  @override
  String get shopPaymentConfirmed => 'Paiement confirmé !';

  @override
  String get shopPaymentFailed => 'Paiement échoué';

  @override
  String get shopPaymentMethod => 'Mode de paiement';

  @override
  String get shopPaymentNotConfirmed =>
      'Le paiement n\'a pas pu être confirmé.';

  @override
  String get shopPhoneNumber => 'Numéro de téléphone';

  @override
  String get shopPlaceOrder => 'Passer la commande';

  @override
  String shopPromoApplied(Object amount) {
    return 'Réduction appliquée : -$amount XAF';
  }

  @override
  String get shopPromoCode => 'Code promo';

  @override
  String shopReference(Object ref) {
    return 'Réf. : $ref';
  }

  @override
  String get shopRefundFailed => 'Impossible d\'envoyer la demande.';

  @override
  String get shopRefundSent => 'Demande de remboursement envoyée.';

  @override
  String get shopRequestRefund => 'Demander un remboursement';

  @override
  String get shopSeeMyOrders => 'Voir mes commandes';

  @override
  String get shopSlowPayment =>
      'Le paiement met plus de temps que prévu. Vérification possible plus tard dans \"Mes commandes\".';

  @override
  String get shopStillPending => 'Toujours en attente';

  @override
  String shopSubjectFallback(Object id) {
    return 'Sujet #$id';
  }

  @override
  String get shopSubtotal => 'Sous-total';

  @override
  String get shopTotal => 'Total';

  @override
  String get shopTotalTtc => 'Total TTC';

  @override
  String get shopUnexpectedError => 'Erreur inattendue. Merci de réessayer.';

  @override
  String get shopUssdNotice => 'Une notification USSD arrivera pour valider.';

  @override
  String get shopValidateUssd =>
      'Valider le paiement via le message USSD envoyé sur le téléphone.';

  @override
  String get shopVatIncluded => 'dont TVA 19,25 % incluse';

  @override
  String get shopViewInvoice => 'Voir la facture';

  @override
  String studentAchBadgesUnlocked(Object unlocked, Object total) {
    return '$unlocked / $total badges débloqués';
  }

  @override
  String get studentAchCurrentStreak => 'Série actuelle';

  @override
  String get studentAchLocked => 'Verrouillé';

  @override
  String get studentAchMyBadges => 'Mes badges';

  @override
  String studentAchStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours consécutifs',
      one: '$count jour consécutif',
    );
    return '$_temp0';
  }

  @override
  String get studentAchStreakLoadError =>
      'Impossible de charger ta série réelle. La série ci-dessous peut ne pas être à jour.';

  @override
  String get studentAchTitle => 'Mes badges';

  @override
  String get studentAchUnlocked => 'Débloqué';

  @override
  String get studentCatalogAccess => 'Accès';

  @override
  String get studentCatalogAllAccess => 'Tous';

  @override
  String get studentCatalogApply => 'Appliquer';

  @override
  String get studentCatalogCatSciences => 'Sciences';

  @override
  String get studentCatalogEmpty => 'Aucune formation trouvée.';

  @override
  String get studentCatalogFilters => 'Filtres';

  @override
  String get studentCatalogLevelAdvanced => 'avancé';

  @override
  String get studentCatalogLevelBeginner => 'débutant';

  @override
  String get studentCatalogLevelIntermediate => 'intermédiaire';

  @override
  String get studentCatalogLoadMore => 'Charger plus';

  @override
  String get studentCatalogPaid => 'Payant';

  @override
  String studentCatalogPriceTtc(Object amount) {
    return '$amount XAF TTC';
  }

  @override
  String get studentCatalogReset => 'Réinitialiser';

  @override
  String get studentCatalogSearchHint => 'Rechercher une formation…';

  @override
  String get studentCertCourses => 'Formations';

  @override
  String get studentCertDownloadPdf => 'Télécharger PDF';

  @override
  String get studentCertEmpty => 'Aucun certificat pour l\'instant';

  @override
  String get studentCertEmptyHint =>
      'Complète des quiz et des parcours pour\ndécrocher tes premiers certificats.';

  @override
  String studentCertIssuedOn(Object date) {
    return 'Délivré le $date';
  }

  @override
  String get studentCertLoadError => 'Impossible de charger les certificats.';

  @override
  String get studentCertMentionGood => 'Mention Bien';

  @override
  String get studentCertMentionVeryGood => 'Mention Très Bien';

  @override
  String get studentCertPapersAndPaths => 'Épreuves et parcours';

  @override
  String get studentCertPdfLoadError =>
      'Le certificat n\'a pas pu être chargé.';

  @override
  String get studentCertSeePdf => 'Voir le certificat (PDF)';

  @override
  String get studentCertShare => 'Partager';

  @override
  String get studentCertTitle => 'Mes certificats';

  @override
  String studentCertVerificationCode(Object code) {
    return 'Code de vérification : $code';
  }

  @override
  String studentCoachCompletion(Object pct) {
    return '$pct% du plan complété';
  }

  @override
  String studentCoachDaysLeft(Object days) {
    return '$days j restants';
  }

  @override
  String get studentCoachDeleteBody => 'Cette action est irréversible.';

  @override
  String get studentCoachDeletePlan => 'Supprimer le plan';

  @override
  String get studentCoachDeleteTitle => 'Supprimer ce plan ?';

  @override
  String get studentCoachExamDate => 'Date de l\'examen';

  @override
  String get studentCoachGenerate => 'Générer mon plan avec WinAI';

  @override
  String get studentCoachGenerateError =>
      'Impossible de générer le plan. Réessaie dans un instant.';

  @override
  String get studentCoachGenerating => 'Génération…';

  @override
  String get studentCoachHoursPerDay => 'Heures d\'étude par jour';

  @override
  String get studentCoachIntro =>
      'WinAI génère un planning jour par jour adapté à ta date d\'examen et ton rythme.';

  @override
  String get studentCoachLoadError =>
      'Impossible de charger ton plan. Vérifie ta connexion.';

  @override
  String get studentCoachLocked =>
      'Disponible à partir du plan Standard.\nWinAI génère un planning adapté à tes lacunes.';

  @override
  String get studentCoachMarkToday => 'Marquer la session du jour comme faite';

  @override
  String get studentCoachNoWeek => 'Planning indisponible pour cette semaine.';

  @override
  String get studentCoachPickDate => 'Choisir une date';

  @override
  String studentCoachReliability(Object value) {
    return 'Fiabilité du plan : $value%';
  }

  @override
  String get studentCoachRest => 'Repos';

  @override
  String get studentCoachSeePlans => 'Voir les plans';

  @override
  String get studentCoachTargetExam => 'Examen cible';

  @override
  String get studentCoachThisWeek => 'Cette semaine';

  @override
  String studentCoachTodayDay(Object day) {
    return 'Aujourd\'hui · J$day';
  }

  @override
  String get studentCoachTodayDone => 'Session du jour complétée';

  @override
  String get studentCourseBuy => 'Acheter la formation';

  @override
  String studentCourseBuyNote(Object amount) {
    return '$amount XAF TTC (TVA 19,25 % incluse). Formation vendue seule, accès à vie dès la confirmation du paiement.';
  }

  @override
  String get studentCourseCertIncluded => 'Certificat de réussite inclus';

  @override
  String get studentCourseContent => 'Contenu';

  @override
  String get studentCourseContinue => 'Continuer la formation';

  @override
  String studentCourseCurriculumSummary(
    Object sections,
    Object lessons,
    Object duration,
  ) {
    return '$sections sections · $lessons leçons · $duration';
  }

  @override
  String get studentCourseEnrolError => 'Erreur lors de l\'inscription.';

  @override
  String studentCourseEnrolled(Object n) {
    return '$n inscrits';
  }

  @override
  String get studentCourseError => 'Erreur';

  @override
  String get studentCourseLeaveReview => 'Donne ton avis';

  @override
  String studentCourseLessons(Object n) {
    return '$n leçons';
  }

  @override
  String get studentCourseNoChild =>
      'Aucun enfant n\'est rattaché à votre compte.';

  @override
  String get studentCourseNoReviews => 'Aucun avis pour le moment.';

  @override
  String get studentCourseNotFound => 'Formation introuvable.';

  @override
  String get studentCourseObjectives => 'Ce que tu apprendras';

  @override
  String get studentCourseOfferChild => 'Offrir à mon enfant';

  @override
  String studentCourseOfferTitle(Object title, Object amount) {
    return 'Offrir « $title » ($amount XAF TTC, débité du portefeuille)';
  }

  @override
  String studentCourseOffered(Object name) {
    return 'Formation offerte à $name : accès ouvert.';
  }

  @override
  String get studentCoursePayBalance => 'Payer avec mon solde WinPlus';

  @override
  String get studentCoursePayMomo => 'Payer par Mobile Money';

  @override
  String get studentCoursePostReview => 'Publier mon avis';

  @override
  String get studentCoursePreview => 'Aperçu';

  @override
  String get studentCoursePurchased =>
      'Formation achetée : elle est dans « Mes formations ».';

  @override
  String get studentCoursePurchasedBadge => 'Achetée';

  @override
  String get studentCoursePurchasedStart => 'Achetée : commencer';

  @override
  String get studentCourseRequirements => 'Prérequis';

  @override
  String get studentCourseReviewHint => 'Partage ton expérience (optionnel)…';

  @override
  String get studentCourseReviewSubmitError => 'Erreur lors de la soumission.';

  @override
  String get studentCourseReviewThanks => 'Merci pour ton avis !';

  @override
  String get studentCourseReviews => 'Avis';

  @override
  String get studentCourseStartFree => 'Commencer gratuitement';

  @override
  String get studentCourseVatNote =>
      'TTC, TVA 19,25 % incluse · hors abonnement';

  @override
  String get studentCourseYours => 'Ta formation';

  @override
  String get studentDetailAddNote => 'Ajouter une note';

  @override
  String get studentDetailAddNoteHint => 'Ajouter une note…';

  @override
  String get studentDetailAddToCartError => 'Impossible d\'ajouter au panier.';

  @override
  String studentDetailAddToCartPrice(Object price) {
    return 'Ajouter au panier  $price XAF';
  }

  @override
  String get studentDetailAddedToCart => 'Ajouté au panier.';

  @override
  String studentDetailBy(Object teacher) {
    return 'Par $teacher';
  }

  @override
  String get studentDetailDefaultDescription => 'Contenu éducatif de qualité.';

  @override
  String get studentDetailDemoNoDocument =>
      'Ce contenu de démonstration n\'a pas de document à afficher.';

  @override
  String get studentDetailDemoNoSubject =>
      'Ce contenu de démonstration n\'a pas de sujet réel.';

  @override
  String get studentDetailMyNotes => 'Mes notes';

  @override
  String get studentDetailNoReviews => 'Aucun avis pour l\'instant.';

  @override
  String get studentDetailOrSubscriptions => 'ou découvrir les abonnements';

  @override
  String studentDetailRatingCount(Object rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avis',
      one: '$count avis',
    );
    return '$rating ($_temp0)';
  }

  @override
  String get studentDetailReadBook => 'Lire le livre';

  @override
  String get studentDetailReadInApp => 'Lire dans l\'application';

  @override
  String studentDetailReadPreview(Object pages) {
    return 'Lire l\'aperçu ($pages pages)';
  }

  @override
  String studentDetailReviewsHeader(Object count) {
    return 'Avis ($count)';
  }

  @override
  String get studentDetailSimilar => 'Contenus similaires';

  @override
  String get studentDetailStartQuiz => 'Commencer le quiz';

  @override
  String get studentDetailTagHard => 'Difficile';

  @override
  String get studentDetailTagMastered => 'Maîtrisé';

  @override
  String get studentDetailTagToBuy => 'À acheter';

  @override
  String get studentDetailTagToRevise => 'À réviser';

  @override
  String get studentDetailVerified => 'Vérifié';

  @override
  String get studentDetailViewAnswers => 'Voir le corrigé';

  @override
  String get studentDetailViewCart => 'Voir le panier';

  @override
  String studentDetailViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count consultations',
      one: '$count consultations',
    );
    return '$_temp0';
  }

  @override
  String studentFavAddedOn(Object date) {
    return 'Ajouté le $date';
  }

  @override
  String studentFavCount(Object count) {
    return '$count contenu(s) sauvegardé(s)';
  }

  @override
  String get studentFavEmpty => 'Aucun favori pour l\'instant';

  @override
  String get studentFavExplore => 'Explorer le catalogue';

  @override
  String studentFavLimit(Object max) {
    return 'Ton plan permet $max favoris. Passe à un plan supérieur pour en sauvegarder plus.';
  }

  @override
  String get studentFavLoadError => 'Impossible de charger les favoris.';

  @override
  String get studentFavTitle => 'Mes favoris';

  @override
  String get studentGoalsAcceptError =>
      'Impossible d\'accepter cet objectif pour le moment.';

  @override
  String studentGoalsDeadlineOn(Object date) {
    return 'Échéance : $date';
  }

  @override
  String get studentGoalsFieldDeadline => 'Échéance';

  @override
  String get studentGoalsFieldTitle => 'Titre';

  @override
  String get studentGoalsProposedBy => 'Proposé par un de tes parents';

  @override
  String get studentGoalsRefuseConfirm => 'Refuser définitivement ?';

  @override
  String get studentGoalsRefuseError =>
      'Impossible de refuser cet objectif pour le moment.';

  @override
  String get studentGoalsRequired => 'Le titre et l\'échéance sont requis.';

  @override
  String get studentGoalsSaveActivate => 'Enregistrer et activer';

  @override
  String get studentGoalsSaveError =>
      'Impossible d\'enregistrer les modifications pour le moment.';

  @override
  String get studentGoalsTitle => 'Objectifs proposés par tes parents';

  @override
  String studentGroupsAlreadyMember(Object name) {
    return 'Tu fais déjà partie de « $name ».';
  }

  @override
  String get studentGroupsCodeIncomplete =>
      'Entre le code d\'invitation complet.';

  @override
  String get studentGroupsCodeNotFound =>
      'Aucun groupe ne correspond à ce code.';

  @override
  String get studentGroupsCreate => 'Créer un groupe';

  @override
  String get studentGroupsCreateBtn => 'Créer';

  @override
  String get studentGroupsCreateError => 'Le groupe n\'a pas pu être créé.';

  @override
  String get studentGroupsCreatePlus => '+ Créer un groupe';

  @override
  String get studentGroupsCreating => 'Création…';

  @override
  String get studentGroupsDetailLoadError => 'Impossible de charger ce groupe.';

  @override
  String get studentGroupsEmpty => 'Aucun groupe pour le moment.';

  @override
  String get studentGroupsEmptyHint =>
      'Crée un groupe ou rejoins celui d\'un camarade avec son code.';

  @override
  String get studentGroupsInviteCode => 'Code d\'invitation';

  @override
  String get studentGroupsJoin => 'Rejoindre';

  @override
  String get studentGroupsJoinByCode => 'Rejoindre par code';

  @override
  String studentGroupsJoined(Object name) {
    return 'Groupe « $name » rejoint avec succès !';
  }

  @override
  String get studentGroupsLeaderboard => 'Classement (7 derniers jours)';

  @override
  String get studentGroupsLeaderboardUnavailable =>
      'Classement indisponible pour le moment.';

  @override
  String get studentGroupsLeave => 'Quitter';

  @override
  String studentGroupsLeaveConfirm(Object name) {
    return 'Quitter « $name » ?';
  }

  @override
  String get studentGroupsLeaveError => 'Tu n\'as pas pu quitter ce groupe.';

  @override
  String studentGroupsLeaveOwner(Object name) {
    return 'Quitter « $name » ? Le groupe sera archivé pour tous ses membres.';
  }

  @override
  String get studentGroupsLeaveTitle => 'Quitter ce groupe ?';

  @override
  String get studentGroupsLoadError =>
      'Tes groupes n\'ont pas pu être chargés.';

  @override
  String get studentGroupsMember => 'Membre';

  @override
  String studentGroupsMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '$count membre',
    );
    return '$_temp0';
  }

  @override
  String get studentGroupsMembers => 'Membres';

  @override
  String studentGroupsMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '$count membres',
    );
    return '$_temp0';
  }

  @override
  String get studentGroupsMine => 'Mes groupes';

  @override
  String get studentGroupsNameHint => 'Nom du groupe (min 3 caractères)';

  @override
  String get studentGroupsNameTooShort =>
      'Le nom doit contenir au moins 3 caractères.';

  @override
  String get studentGroupsNoActivity =>
      'Personne n\'a encore d\'activité cette semaine.';

  @override
  String get studentGroupsOwner => 'Propriétaire';

  @override
  String studentGroupsRankLine(Object quizzes, Object minutes) {
    return '$quizzes quiz réussis · $minutes d’étude';
  }

  @override
  String get studentGroupsSending => 'Envoi…';

  @override
  String get studentGroupsSubjectHint => 'Matière principale (optionnel)';

  @override
  String get studentHistCatCourse => 'Cours';

  @override
  String get studentHistCatDocument => 'Document';

  @override
  String get studentHistCatExercise => 'Exercice';

  @override
  String get studentHistCatPaper => 'Épreuve';

  @override
  String get studentHistCatSummary => 'Résumé';

  @override
  String studentHistDaysAgo(Object n) {
    return 'Il y a $n jours';
  }

  @override
  String get studentHistEmpty => 'Aucun document consulté pour l\'instant.';

  @override
  String get studentHistEmptyHint => 'Ouvre des épreuves depuis le catalogue.';

  @override
  String studentHistEmptyPeriod(Object period) {
    return 'Aucun document consulté sur $period.';
  }

  @override
  String studentHistFileCount(int count, Object period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers · $period',
      one: '$count fichier · $period',
      zero: '$count fichier · $period',
    );
    return '$_temp0';
  }

  @override
  String get studentHistLoadError => 'Impossible de charger l\'historique.';

  @override
  String get studentHistPeriod1y => '1 an';

  @override
  String get studentHistPeriod30d => '30j';

  @override
  String get studentHistPeriod7d => '7j';

  @override
  String get studentHistPeriod90d => '90j';

  @override
  String get studentHistTitle => 'Documents consultés';

  @override
  String get studentHomeAvgScore => 'score moyen';

  @override
  String get studentHomeBadges => 'Badges';

  @override
  String get studentHomeContinue => 'Continue où tu t\'es arrêté';

  @override
  String studentHomeDate(Object weekday, Object date) {
    return '$weekday $date';
  }

  @override
  String get studentHomeDaysInARow => 'jours d\'affilée';

  @override
  String get studentHomeDaysLabel => 'jours';

  @override
  String get studentHomeDownloads => 'Téléchargements';

  @override
  String get studentHomeGoodAfternoon => 'Bon après-midi';

  @override
  String get studentHomeGoodEvening => 'Bonsoir';

  @override
  String get studentHomeGoodMorning => 'Bonjour';

  @override
  String get studentHomeInARow => ' d\'affilée !';

  @override
  String get studentHomeOpenFailed =>
      'Ce contenu n\'a pas pu être ouvert. Réessaie plus tard.';

  @override
  String get studentHomeQuizPerWeek => 'Quiz / sem.';

  @override
  String get studentHomeResume => 'Reprendre';

  @override
  String get studentHomeSee => 'Voir';

  @override
  String get studentHomeStreak => 'Streak';

  @override
  String studentHomeStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '$count jours',
    );
    return '$_temp0';
  }

  @override
  String get studentHomeStudyPerWeek => 'Étude / sem.';

  @override
  String get studentHomeStudyThisWeek => 'd\'étude cette semaine';

  @override
  String get studentHomeTimeLogged => 'Temps enregistré';

  @override
  String get studentHomeUpcomingExams => 'Examens à venir';

  @override
  String get studentHomeUpgrade =>
      'Avec un abonnement, tout le catalogue s\'ouvre et WinAI t\'accompagne davantage.';

  @override
  String get studentHubAccount => 'Compte';

  @override
  String get studentHubBadgesSub => 'Tes récompenses';

  @override
  String get studentHubCertificates => 'Mes certificats';

  @override
  String get studentHubCertificatesSub => 'Tes attestations de réussite';

  @override
  String get studentHubCommunity => 'Communauté';

  @override
  String get studentHubDefaultName => 'Étudiant';

  @override
  String get studentHubFavorites => 'Mes favoris';

  @override
  String get studentHubFavoritesSub => 'Tes contenus enregistrés';

  @override
  String get studentHubForum => 'Forum communauté';

  @override
  String get studentHubForumSub => 'Questions & réponses';

  @override
  String get studentHubGroups => 'Mes groupes d\'étude';

  @override
  String get studentHubGroupsSub => 'Réviser à plusieurs';

  @override
  String get studentHubHistory => 'Documents consultés';

  @override
  String get studentHubLearning => 'Apprentissage';

  @override
  String get studentHubLogoutBody =>
      'Tu seras redirigé vers l\'écran d\'accueil.';

  @override
  String get studentHubLogoutConfirm => 'Déconnecter';

  @override
  String get studentHubLogoutTitle => 'Se déconnecter ?';

  @override
  String get studentHubNetworkSub => 'Parents, profs, établissement';

  @override
  String studentHubPlan(Object planName) {
    return 'Plan $planName';
  }

  @override
  String get studentHubPomodoroSub => '25 min de travail · 5 min de pause';

  @override
  String get studentHubPrivacy => 'Politique de confidentialité';

  @override
  String get studentHubProfileSettings => 'Paramètres du profil';

  @override
  String get studentHubReports => 'Mes rapports de progression';

  @override
  String get studentHubRevisionQuiz => 'Quiz de révision';

  @override
  String get studentHubRevisionQuizSub => 'Reprendre les questions ratées';

  @override
  String get studentHubSubscription => 'Mon abonnement';

  @override
  String studentHubSubscriptionSub(Object planName) {
    return 'Plan $planName · Gérer';
  }

  @override
  String get studentHubTerms => 'Conditions d\'utilisation';

  @override
  String get studentHubTutorPolicy => 'Politique de tutorat';

  @override
  String get studentHubWinaiSub => 'Ton assistant pédagogique';

  @override
  String get studentLinksActionFailed => 'Action impossible, réessaie.';

  @override
  String get studentLinksAttachAccepted => 'rattachement confirmé';

  @override
  String get studentLinksAttachPending =>
      'rattachement en attente de ta réponse';

  @override
  String get studentLinksAttachRefused =>
      'rattachement refusé pour les cours particuliers';

  @override
  String studentLinksClass(Object group) {
    return 'Classe $group';
  }

  @override
  String get studentLinksInvitations => 'Invitations reçues';

  @override
  String get studentLinksLoadError => 'Erreur de chargement';

  @override
  String get studentLinksParents => 'Parents';

  @override
  String get studentLinksRoleInstitution => 'institution';

  @override
  String get studentLinksRoleParent => 'parent';

  @override
  String get studentLinksSchools => 'Établissements';

  @override
  String get studentLinksSchoolsHint =>
      'En acceptant, l\'établissement peut réserver, payer et attribuer des cours particuliers pour toi. Tu peux changer d\'avis à tout moment.';

  @override
  String get studentLinksStudyGroups => 'Groupes d\'étude';

  @override
  String studentLinksTeacherClass(Object className) {
    return 'Professeur · $className';
  }

  @override
  String get studentLinksTeacherPending => 'Professeur · invitation en attente';

  @override
  String get studentLinksTeachers => 'Professeurs';

  @override
  String get studentLinksTitle => 'Mon réseau';

  @override
  String get studentLinksWithdraw => 'Retirer mon accord';

  @override
  String get studentMyCoursesEmpty => 'Aucune formation en cours';

  @override
  String get studentMyCoursesEmptyHint =>
      'Explore notre catalogue et commence à apprendre dès aujourd\'hui.';

  @override
  String get studentMyCoursesExplore => 'Explorer les formations';

  @override
  String get studentMyCoursesLoadError =>
      'Impossible de charger tes formations.';

  @override
  String get studentMyCoursesReplay => 'Revoir';

  @override
  String get studentMyCoursesStart => 'Commencer';

  @override
  String get studentMyCoursesTitle => 'Mes formations';

  @override
  String get studentNotifAllCaughtUp => 'Tout est à jour !';

  @override
  String studentNotifHoursAgo(Object n) {
    return 'Il y a ${n}h';
  }

  @override
  String get studentNotifJustNow => 'À l\'instant';

  @override
  String get studentNotifMarkFailed =>
      'Impossible de marquer les notifications comme lues. Merci de réessayer.';

  @override
  String studentNotifMinutesAgo(Object n) {
    return 'Il y a $n min';
  }

  @override
  String get studentNotifReadAll => 'Tout lire';

  @override
  String get studentNotifSeeMore => 'Voir plus';

  @override
  String get studentNotifTitle => 'Notifications';

  @override
  String get studentPlayerAttachedFile => 'Fichier joint';

  @override
  String get studentPlayerCertAvailable => 'Ton certificat est disponible.';

  @override
  String get studentPlayerCertGenerating =>
      'Félicitations ! Ton certificat est en cours de génération.';

  @override
  String get studentPlayerCourseDone => 'Formation terminée !';

  @override
  String get studentPlayerCurriculum => 'Curriculum';

  @override
  String get studentPlayerDone => 'Terminé';

  @override
  String get studentPlayerDownloadFailed =>
      'Téléchargement impossible. Réessaie plus tard.';

  @override
  String get studentPlayerDownloadOffline => 'Télécharger hors-ligne';

  @override
  String get studentPlayerDownloaded =>
      'Leçon téléchargée pour un visionnage hors-ligne.';

  @override
  String get studentPlayerLessonDone => 'Leçon terminée';

  @override
  String get studentPlayerMarkDone => 'Marquer terminé';

  @override
  String get studentPlayerOfflinePlayback => 'Lecture hors-ligne';

  @override
  String get studentPlayerOpenViewer =>
      'Ouvrir dans la visionneuse (consultation en ligne)';

  @override
  String get studentPlayerRemoveOffline => 'Retirer le hors-ligne';

  @override
  String get studentPlayerSelectLesson => 'Sélectionne une leçon.';

  @override
  String get studentPlayerTapToDownload => 'Appuie pour télécharger';

  @override
  String get studentPlayerVideoUnavailable =>
      'Vidéo indisponible pour le moment.';

  @override
  String get studentProfile2fa => 'Authentification à 2 facteurs';

  @override
  String get studentProfile2faHint => 'Un code email à chaque connexion.';

  @override
  String get studentProfileActiveSessions => 'Sessions actives';

  @override
  String get studentProfileAnonStats => 'Statistiques anonymisées';

  @override
  String get studentProfileAnonStatsHint => 'Aide à améliorer WinPlus.';

  @override
  String get studentProfileChange => 'Changer';

  @override
  String get studentProfileChangePhoto => 'Modifier la photo';

  @override
  String get studentProfileChangePwd => 'Changer le mot de passe';

  @override
  String get studentProfileCodeReceived => 'Code reçu par email';

  @override
  String studentProfileCodeSent(Object email) {
    return 'Code envoyé à $email. Il expire après 15 minutes.';
  }

  @override
  String get studentProfileConfirmCode => 'Code de confirmation';

  @override
  String get studentProfileCurrentPwd => 'Mot de passe actuel';

  @override
  String get studentProfileCurrentSession => 'Maintenant · Session actuelle';

  @override
  String get studentProfileDangerZone => 'Zone dangereuse';

  @override
  String get studentProfileDeleteAccount => 'Supprimer mon compte';

  @override
  String get studentProfileDeleteBody =>
      'Cette action est irréversible. Toutes tes données seront perdues.';

  @override
  String get studentProfileDeleteTitle => 'Supprimer le compte ?';

  @override
  String get studentProfileDeleteWarning =>
      'La suppression de ton compte est irréversible.';

  @override
  String get studentProfileEmailAddress => 'Adresse e-mail';

  @override
  String get studentProfileEmailChanged => 'Adresse email modifiée.';

  @override
  String studentProfileEmailCurrent(Object email) {
    return 'Actuelle : $email';
  }

  @override
  String get studentProfileEmailInvalid => 'Adresse email invalide.';

  @override
  String get studentProfileEmailSame => 'C\'est déjà ton adresse actuelle.';

  @override
  String get studentProfileEnterCode => 'Saisis le code reçu par email.';

  @override
  String get studentProfileFullName => 'Nom complet';

  @override
  String get studentProfileGetCode => 'Recevoir un code';

  @override
  String get studentProfileLearningStyle => 'Mon style d’apprentissage';

  @override
  String get studentProfileManageSub => 'Gérer mon abonnement';

  @override
  String get studentProfileNewEmail => 'Nouvel email';

  @override
  String get studentProfileNewEmailAddress => 'Nouvelle adresse e-mail';

  @override
  String get studentProfileNotifAi => 'Recommandations WinAI';

  @override
  String get studentProfileNotifAiSub => 'Alertes et conseils personnalisés';

  @override
  String get studentProfileNotifCommunitySub => 'Réponses à tes questions';

  @override
  String get studentProfileNotifExam => 'Rappels d\'examens';

  @override
  String get studentProfileNotifExamSub => 'Compte à rebours avant tes examens';

  @override
  String get studentProfileNotifPromo => 'Offres et promotions';

  @override
  String get studentProfileNotifPromoSub => 'Nouveaux contenus, promotions';

  @override
  String get studentProfileNotifQuiz => 'Résultats de quiz';

  @override
  String get studentProfileNotifQuizSub =>
      'Recevoir tes scores après chaque quiz';

  @override
  String studentProfilePeriodEnd(Object date) {
    return 'Fin de période le $date';
  }

  @override
  String get studentProfilePhone => 'Téléphone';

  @override
  String get studentProfilePwdChanged => 'Mot de passe modifié.';

  @override
  String get studentProfilePwdMismatch =>
      'Les mots de passe ne correspondent pas.';

  @override
  String get studentProfilePwdWrong => 'Mot de passe actuel incorrect.';

  @override
  String get studentProfileSaveChanges => 'Enregistrer les modifications';

  @override
  String get studentProfileTabPrivacy => 'Confidentialité';

  @override
  String get studentProfileTabSecurity => 'Sécurité';

  @override
  String get studentProfileTitle => 'Profil';

  @override
  String get studentProfileUpdateError => 'Erreur lors de la mise à jour.';

  @override
  String get studentProfileUpdated => 'Profil mis à jour.';

  @override
  String get studentProfileVisible => 'Profil visible';

  @override
  String get studentProfileVisibleHint => 'Visible par la communauté WinPlus.';

  @override
  String get studentQuizAvailable => 'Quiz disponibles';

  @override
  String get studentQuizBackToCatalog => 'Retour au catalogue';

  @override
  String get studentQuizCorrect => 'Correctes';

  @override
  String studentQuizCounter(Object current, Object total) {
    return 'Question $current sur $total';
  }

  @override
  String get studentQuizExcellent => 'Excellent !';

  @override
  String get studentQuizFinish => 'Terminer le quiz';

  @override
  String get studentQuizGoodWork => 'Bon travail';

  @override
  String get studentQuizIncorrect => 'Incorrectes';

  @override
  String studentQuizMeta(Object count, Object minutes) {
    return '$count questions · $minutes';
  }

  @override
  String get studentQuizMyQuizzes => 'Mes Quiz';

  @override
  String get studentQuizNone => 'Aucun quiz disponible.';

  @override
  String get studentQuizNow => 'Maintenant';

  @override
  String get studentQuizResults => 'Résultats';

  @override
  String get studentQuizRetake => 'Refaire le quiz';

  @override
  String get studentQuizReview => 'Révision';

  @override
  String get studentQuizReviewAnswers => 'Revoir les réponses';

  @override
  String get studentQuizToImprove => 'À améliorer';

  @override
  String get studentReportsAvgScore => 'Score moyen';

  @override
  String get studentReportsBestSubject => 'Meilleure matière : Maths';

  @override
  String get studentReportsBySubject => 'Score par matière';

  @override
  String get studentReportsExportPdf => 'Exporter PDF';

  @override
  String get studentReportsPeriod30 => '30 jours';

  @override
  String get studentReportsPeriod7 => '7 jours';

  @override
  String get studentReportsPeriod90 => '90 jours';

  @override
  String get studentReportsPlanRequired =>
      'Plan Standard requis pour cette période';

  @override
  String get studentReportsQuiz => 'Quiz';

  @override
  String get studentReportsQuizDone => 'Quiz réalisés';

  @override
  String get studentReportsStandardOnly => 'Disponible avec le Plan Standard';

  @override
  String get studentReportsSuccessRate => 'Taux de réussite';

  @override
  String get studentReportsTitle => 'Mes rapports';

  @override
  String get studentReportsToImprove => 'À améliorer : Chimie';

  @override
  String studentReportsWeekShort(Object n) {
    return 'S$n';
  }

  @override
  String get studentReportsWeekly => 'Progression hebdomadaire';

  @override
  String get studentRevisionAll => 'Toutes';

  @override
  String get studentRevisionBackToCatalog => 'Revoir le catalogue';

  @override
  String studentRevisionDaysAgo(Object n) {
    return 'il y a ${n}j';
  }

  @override
  String get studentRevisionEmpty =>
      'Aucune question à réviser !\nTu maîtrises tout.';

  @override
  String studentRevisionHoursAgo(Object n) {
    return 'il y a ${n}h';
  }

  @override
  String get studentRevisionLoadError => 'Impossible de charger tes erreurs.';

  @override
  String studentRevisionMinutesAgo(Object n) {
    return 'il y a ${n}min';
  }

  @override
  String get studentRevisionSubtitle => 'Questions que tu as ratées récemment';

  @override
  String get studentRevisionYesterday => 'hier';

  @override
  String get studentSearchHint => 'BAC C Maths, ENSP, SVT…';

  @override
  String get studentSearchIdle => 'Rechercher dans le catalogue';

  @override
  String studentSearchNoResults(Object query) {
    return 'Aucun résultat pour « $query »';
  }

  @override
  String get studentSessionDone => 'Session terminée !';

  @override
  String studentSessionDoneScore(Object pct, Object subject) {
    return 'Score : $pct en $subject';
  }

  @override
  String get studentSessionFinish => 'Terminer la session';

  @override
  String get studentSessionHistory => 'Voir mes sessions passées';

  @override
  String studentSessionHistoryLine(Object duration, Object score, Object date) {
    return '$duration · $score · $date';
  }

  @override
  String get studentSessionIntro =>
      'Choisis une matière et une durée. WinAI prépare une présentation, un quiz progressif puis une synthèse personnalisée.';

  @override
  String studentSessionMinutes(Object d) {
    return '$d min';
  }

  @override
  String get studentSessionNextQuestion => 'Question suivante';

  @override
  String get studentSessionNoHistory =>
      'Aucune session terminée pour le moment.';

  @override
  String get studentSessionNoScore => 'sans score';

  @override
  String get studentSessionNoSubjects =>
      'Aucune matière disponible pour le moment.';

  @override
  String get studentSessionPickSubject => 'Choisis une matière pour commencer.';

  @override
  String get studentSessionQuizError =>
      'Impossible de générer le quiz. Réessaie dans un instant.';

  @override
  String studentSessionScoreLine(Object correct, Object total, Object pct) {
    return '$correct/$total correctes · $pct';
  }

  @override
  String get studentSessionSeeSummary => 'Voir la synthèse';

  @override
  String get studentSessionStart => 'Démarrer la session';

  @override
  String get studentSessionStartError =>
      'Impossible de démarrer la session. Réessaie.';

  @override
  String get studentSessionStepBriefing => 'Présentation';

  @override
  String get studentSessionStepQuiz => 'Quiz progressif';

  @override
  String get studentSessionStepSummary => 'Synthèse WinAI';

  @override
  String get studentSessionSummaryError =>
      'La synthèse n\'a pas pu être générée, mais tes réponses sont bien conservées.';

  @override
  String studentTabsAiFileAttached(Object name) {
    return 'Fichier joint : $name';
  }

  @override
  String get studentTabsAiFileReceived => 'Fichier reçu ! Je l\'analyse...';

  @override
  String get studentTabsAiHint => 'Pose ta question à WinAI…';

  @override
  String get studentTabsAiNoReply =>
      'Désolé, je n\'ai pas pu répondre. Merci de réessayer.';

  @override
  String get studentTabsAiSuggest1 => 'Explique-moi les dérivées';

  @override
  String get studentTabsAiSuggest2 => 'Plan de révision BAC C';

  @override
  String get studentTabsAiSuggest3 => 'Mes matières faibles ?';

  @override
  String get studentTabsAiSuggest4 => 'Génère un quiz Chimie';

  @override
  String get studentTabsAiTagline => 'Ton assistant pédagogique personnel';

  @override
  String get studentTabsAttachDocument => 'Document (PDF, Word…)';

  @override
  String get studentTabsAttachFile => 'Joindre un fichier';

  @override
  String get studentTabsAttachImage => 'Image / Photo';

  @override
  String get studentTabsAttachVoice => 'Message vocal';

  @override
  String get studentTabsAttachment => 'Pièce jointe';

  @override
  String get studentTabsCatalogLoadError =>
      'Impossible de charger le catalogue.';

  @override
  String get studentTabsCertificates => 'Certificats';

  @override
  String get studentTabsCourseCatalog => 'Catalogue formations';

  @override
  String get studentTabsExamCoach => 'Coach Exam';

  @override
  String get studentTabsFavorites => 'Favoris';

  @override
  String get studentTabsFindTutor => 'Trouver un tuteur';

  @override
  String get studentTabsFindTutorSub =>
      'Cours particuliers en ligne ou à domicile';

  @override
  String get studentTabsGuidedSession => 'Session d\'étude guidée';

  @override
  String get studentTabsMyBookings => 'Mes réservations';

  @override
  String get studentTabsMyCart => 'Mon panier';

  @override
  String get studentTabsMyOrders => 'Mes commandes';

  @override
  String get studentTabsNoContent => 'Aucun contenu disponible.';

  @override
  String get studentTabsSearchHint => 'BAC C Maths 2023…';

  @override
  String get studentTabsStructuredCourses => 'Formations structurées';

  @override
  String get studentTabsStructuredCoursesSub =>
      'Apprends à ton rythme · Certificats inclus';

  @override
  String get studentTabsStudyThisWeek => 'Étude cette semaine';

  @override
  String get studentTabsTypeBooks => 'Livres';

  @override
  String get studentTabsTypeCorrections => 'Corrections';

  @override
  String get studentTabsTypePacks => 'Packs';

  @override
  String get studentTabsTypePapers => 'Épreuves';

  @override
  String get voiceListening => 'J\'écoute…';

  @override
  String get voiceNothingHeard => 'Rien n\'a été entendu.';

  @override
  String get voiceCheckText => 'Relire le texte avant de l\'utiliser :';

  @override
  String get voiceStop => 'Arrêter';

  @override
  String get voiceUseText => 'Utiliser ce texte';

  @override
  String get voiceRetry => 'Parler à nouveau';

  @override
  String get voiceUnavailable =>
      'La dictée n\'est pas disponible : autoriser le micro pour WinPlus, ou vérifier que la reconnaissance vocale de Google est installée.';

  @override
  String get studentVarkApplied => 'Style appliqué !';

  @override
  String get studentVarkApply => 'Appliquer mon style';

  @override
  String get studentVarkApplying => 'Application…';

  @override
  String get studentVarkAuditory => 'Apprenant Auditif';

  @override
  String get studentVarkKinesthetic => 'Apprenant Kinesthésique';

  @override
  String get studentVarkMixed => 'Profil Mixte';

  @override
  String get studentVarkQ1 =>
      'Quand tu apprends quelque chose de nouveau, tu préfères…';

  @override
  String get studentVarkQ1A => 'Écouter une explication orale';

  @override
  String get studentVarkQ1K => 'Essayer directement par la pratique';

  @override
  String get studentVarkQ1R => 'Lire un cours écrit détaillé';

  @override
  String get studentVarkQ1V => 'Dessiner un schéma ou voir un diagramme';

  @override
  String get studentVarkQ2 => 'Pour mémoriser une formule de mathématiques…';

  @override
  String get studentVarkQ2A => 'La répéter à voix haute plusieurs fois';

  @override
  String get studentVarkQ2K => 'Résoudre des exercices jusqu\'à l\'automatisme';

  @override
  String get studentVarkQ2R => 'L\'écrire et la réécrire dans tes notes';

  @override
  String get studentVarkQ2V => 'La visualiser telle qu\'elle est écrite';

  @override
  String get studentVarkQ3 => 'Quand tu bloques sur un exercice difficile…';

  @override
  String get studentVarkQ3A =>
      'En parler à quelqu\'un pour l\'expliquer oralement';

  @override
  String get studentVarkQ3K => 'Recommencer l\'exercice en variant les étapes';

  @override
  String get studentVarkQ3R => 'Relire tes notes depuis le début';

  @override
  String get studentVarkQ3V => 'Chercher un exemple illustré';

  @override
  String get studentVarkQ4 => 'En classe, tu retiens mieux quand…';

  @override
  String get studentVarkQ4A => 'Le prof explique avec des exemples parlés';

  @override
  String get studentVarkQ4K =>
      'Il y a des exercices pratiques pendant le cours';

  @override
  String get studentVarkQ4R => 'Tu as un cours bien structuré à lire';

  @override
  String get studentVarkQ4V =>
      'Le prof dessine au tableau ou montre des slides';

  @override
  String get studentVarkQ5 => 'Ta méthode de révision favorite…';

  @override
  String get studentVarkQ5A =>
      'M\'enregistrer en train de réciter à voix haute';

  @override
  String get studentVarkQ5K => 'Enchaîner des exercices et annales corrigées';

  @override
  String get studentVarkQ5R => 'Rédiger des résumés écrits condensés';

  @override
  String get studentVarkQ5V => 'Créer des fiches avec schémas et couleurs';

  @override
  String get studentVarkQ6 =>
      'Comment tu sais que tu as vraiment compris quelque chose ?';

  @override
  String get studentVarkQ6A =>
      'L\'expliquer clairement à voix haute à quelqu\'un';

  @override
  String get studentVarkQ6K => 'Résoudre des exercices variés sans aide';

  @override
  String get studentVarkQ6R => 'Rédiger un résumé complet de mémoire';

  @override
  String get studentVarkQ6V =>
      'Le représenter graphiquement sans regarder tes notes';

  @override
  String studentVarkQuestionCount(Object n, Object total) {
    return 'Question $n / $total';
  }

  @override
  String get studentVarkReadWrite => 'Lecteur / Scripteur';

  @override
  String get studentVarkSaved =>
      'Ce résultat est enregistré sur ton profil : WinAI et les contenus générés s’y adaptent, sur le web comme sur mobile.';

  @override
  String get studentVarkTitle => 'Mon style d\'apprentissage';

  @override
  String get studentVarkVisual => 'Apprenant Visuel';

  @override
  String get studentViewerAddToCart => 'Ajouter au panier';

  @override
  String studentViewerCorrectionTitle(Object title) {
    return 'Corrigé · $title';
  }

  @override
  String get studentViewerLoadFailed =>
      'Impossible de charger le document pour le moment.';

  @override
  String get studentViewerNoAccess =>
      'Ce contenu n\'est pas inclus dans ton accès. Achète-le ou abonne-toi pour le consulter.';

  @override
  String get studentViewerNoConnection =>
      'Connexion impossible. Vérifie ton réseau puis réessaie.';

  @override
  String get studentViewerNoCorrection =>
      'Le corrigé de cette épreuve n\'est pas encore disponible.';

  @override
  String get studentViewerNoDocument =>
      'Ce document n\'est pas disponible pour le moment.';

  @override
  String studentViewerPreviewFirst(int pages) {
    String _temp0 = intl.Intl.pluralLogic(
      pages,
      locale: localeName,
      other: 'Aperçu : $pages premières pages',
      one: 'Aperçu : $pages première page',
      zero: 'Aperçu : $pages première page',
    );
    return '$_temp0';
  }

  @override
  String studentViewerPreviewOf(int pages, Object total) {
    String _temp0 = intl.Intl.pluralLogic(
      pages,
      locale: localeName,
      other: 'Aperçu : $pages pages sur $total',
      one: 'Aperçu : $pages page sur $total',
      zero: 'Aperçu : $pages page sur $total',
    );
    return '$_temp0';
  }

  @override
  String get studentViewerReadOnly =>
      'Lecture seule : ni téléchargement, ni partage, ni impression';

  @override
  String get studentViewerSessionExpired =>
      'Ta session a expiré. Reconnecte-toi pour consulter ce document.';

  @override
  String get studentViewerSubscriptions => 'Abonnements';

  @override
  String get studentViewerUnlockRest =>
      'La suite se débloque avec l\'achat de ce contenu ou un abonnement qui inclut le catalogue.';

  @override
  String get subActivate => 'Activer';

  @override
  String get subActivated => 'Abonnement activé.';

  @override
  String get subAutoRenew => 'Renouveler avec mon solde à l\'échéance';

  @override
  String get subAutoRenewHint =>
      '3 jours de grâce si le solde manque · résiliable à tout moment';

  @override
  String get subBadgeCurrent => 'ACTUEL';

  @override
  String get subBadgePopular => 'POPULAIRE';

  @override
  String get subChoosePlan => 'Choisir ce plan';

  @override
  String get subComputingPrice => 'Calcul du prix…';

  @override
  String subDiscount(Object code) {
    return 'Remise $code';
  }

  @override
  String get subDueNow => 'À payer maintenant';

  @override
  String get subEnterMomoNumber =>
      'Saisissez un numéro Mobile Money (9 chiffres).';

  @override
  String subFeatureAvailableFrom(Object feature, Object plan) {
    return '$feature est disponible à partir du plan $plan.';
  }

  @override
  String subFeatureOfPlan(Object plan) {
    return 'Fonctionnalité $plan';
  }

  @override
  String get subFinalizeFailed => 'Impossible de finaliser. Réessayez.';

  @override
  String get subFooterTtc =>
      'Prix TTC · accès jusqu\'à la fin de la période payée en cas de résiliation';

  @override
  String subFromPerMonth(Object amount) {
    return 'À partir de $amount XAF TTC/mois';
  }

  @override
  String get subInstitutionLicenseNote =>
      'Les établissements passent par une licence (sièges élèves, année scolaire) : elle se gère depuis l\'onglet Licence de l\'espace établissement.';

  @override
  String get subLater => 'Plus tard';

  @override
  String get subLoadError => 'Erreur de chargement';

  @override
  String get subMyBalance => 'Mon solde';

  @override
  String get subNotOffered => 'Non proposé sur cette période';

  @override
  String get subOurPlans => 'Nos plans';

  @override
  String get subPaymentInitiated =>
      'Paiement initié : confirmez-le sur votre téléphone. Votre abonnement s\'active à la confirmation.';

  @override
  String subPerUnitTtc(Object unit) {
    return ' XAF TTC / $unit';
  }

  @override
  String get subPeriodMonthly => 'Mensuel';

  @override
  String get subPeriodQuarterly => 'Trimestriel';

  @override
  String subPeriodTtc(Object period) {
    return '$period · prix TTC';
  }

  @override
  String get subPeriodYearly => 'Annuel';

  @override
  String get subPleaseWait => 'Patientez…';

  @override
  String get subPricingFootnote =>
      'Prix TTC · MTN Mobile Money, Orange Money ou solde WinPlus · résiliable à tout moment, accès jusqu\'à la fin de la période payée';

  @override
  String get subQuoteUnavailable => 'Devis indisponible.';

  @override
  String get subRenewOrChange => 'Renouveler ou changer de période';

  @override
  String get subScheduleChange => 'Programmer le changement';

  @override
  String get subSeePlans => 'Voir les plans';

  @override
  String get subStartTrial => 'Commencer l\'essai gratuit';

  @override
  String get subUnitMonth => 'mois';

  @override
  String get subUnitQuarter => 'trimestre';

  @override
  String get subUnitYear => 'an';

  @override
  String get subUnusedPeriod => 'Période en cours non utilisée';

  @override
  String get svcAssignmentActive => 'Active';

  @override
  String get svcAssignmentEnded => 'Terminée';

  @override
  String get svcBalancePaymentFailed =>
      'Le paiement par solde a échoué. Merci de réessayer.';

  @override
  String svcBookedForOthers(Object names, Object payer) {
    return 'Pour : $names · payée par $payer.';
  }

  @override
  String svcBookedForYou(Object payer, Object group, Object count) {
    return 'Réservée pour toi par $payer$group$count.';
  }

  @override
  String get svcCancelFailed => 'Annulation impossible.';

  @override
  String get svcCartAddCourseFailed =>
      'Impossible d\'ajouter la formation au panier.';

  @override
  String svcDurationHours(Object h) {
    return '$h h';
  }

  @override
  String svcDurationHoursMin(Object h, Object m) {
    return '$h h $m';
  }

  @override
  String svcDurationMin(Object m) {
    return '$m min';
  }

  @override
  String get svcEndorseFailed => 'Caution impossible.';

  @override
  String get svcEngStatusActive => 'En cours';

  @override
  String get svcEngStatusCancelled => 'Annulé';

  @override
  String get svcEngStatusCompleted => 'Terminé';

  @override
  String get svcEngStatusExpired => 'Expiré (sans réponse)';

  @override
  String get svcEngStatusRejected => 'Refusé par le tuteur';

  @override
  String get svcGenericError => 'Une erreur est survenue. Merci de réessayer.';

  @override
  String get svcIdDocCni => 'Carte nationale d\'identité';

  @override
  String get svcIdDocDrivingLicense => 'Permis de conduire';

  @override
  String get svcIdDocOther => 'Autre pièce officielle';

  @override
  String get svcIdDocPassport => 'Passeport';

  @override
  String get svcIdDocResidencePermit => 'Titre de séjour';

  @override
  String get svcInterviewCancelled => 'Annulé';

  @override
  String get svcInterviewFailed => 'Non concluant';

  @override
  String get svcInterviewNoShow => 'Absent';

  @override
  String get svcInterviewPassed => 'Réussi';

  @override
  String get svcInterviewRequested => 'Demandé';

  @override
  String get svcInterviewScheduled => 'Planifié';

  @override
  String get svcInvalidCode => 'Code invalide';

  @override
  String get svcInvalidPromo => 'Code promo invalide.';

  @override
  String get svcLoginFailed => 'Connexion impossible';

  @override
  String get svcMaterialDraft => 'Support en brouillon';

  @override
  String get svcMaterialShared => 'Support partagé';

  @override
  String get svcMaterialSharedWithChanges => 'Support modifié, non repartagé';

  @override
  String get svcMoneyPartial => 'Remboursé en partie';

  @override
  String get svcMoneyUnpaid => 'Non payé';

  @override
  String get svcOfflineAction =>
      'Cette action nécessite une connexion internet.';

  @override
  String get svcOfflineFileMissing =>
      'Fichier hors-ligne introuvable (a-t-il été effacé par le système ?).';

  @override
  String get svcOfflineNotSaved => 'Cette leçon n\'a pas été téléchargée.';

  @override
  String get svcOfflinePlayNoAccount =>
      'Lecture hors-ligne impossible : aucun compte connecté.';

  @override
  String get svcOfflineSaveNoAccount =>
      'Téléchargement hors-ligne impossible : aucun compte connecté.';

  @override
  String get svcOrderCreateFailed => 'Impossible de créer la commande.';

  @override
  String svcPartyCount(Object n) {
    return ' · $n élèves';
  }

  @override
  String svcPartyGroup(Object name) {
    return ' (groupe $name)';
  }

  @override
  String get svcPayerInstitution => 'Institution';

  @override
  String get svcPayerStudyGroup => 'Groupe d\'étude';

  @override
  String get svcPaymentInitFailed => 'Impossible d\'initier le paiement.';

  @override
  String get svcPurchaseNotCompleted => 'L\'achat n\'a pas pu être finalisé.';

  @override
  String svcRefundFeeDeducted(Object fee) {
    return 'frais Mobile Money de $fee XAF déduits';
  }

  @override
  String svcRefundFeesExceed(Object fee) {
    return 'Aucun remboursement : les frais Mobile Money ($fee XAF) dépassent la part remboursable.';
  }

  @override
  String get svcRefundFull => ' (remboursement intégral)';

  @override
  String get svcRefundInstitutionWallet => 'le portefeuille de l\'institution';

  @override
  String get svcRefundMyWallet => 'le portefeuille WinPlus';

  @override
  String svcRefundPartial(Object percent, Object fee) {
    return ' ($percent % selon la politique du tuteur$fee)';
  }

  @override
  String get svcRefundTooLate =>
      'Aucun remboursement : annulation trop tardive selon la politique du tuteur.';

  @override
  String get svcRefundWhoPaid => 'celui qui a payé';

  @override
  String svcRefundedOn(Object amount, Object target, Object detail) {
    return '$amount XAF remboursés sur $target$detail.';
  }

  @override
  String svcRefundedTo(Object amount, Object name, Object detail) {
    return '$amount XAF remboursés à $name$detail.';
  }

  @override
  String get svcReplySendFailed => 'Impossible d\'envoyer la réponse.';

  @override
  String get svcReportFailed => 'Signalement impossible.';

  @override
  String get svcReportHarassment => 'Harcèlement ou propos déplacés';

  @override
  String get svcReportIdentity => 'Ce n\'est pas la personne du profil';

  @override
  String get svcReportInappropriate => 'Comportement inapproprié';

  @override
  String get svcReportNoShow => 'Absent à la séance';

  @override
  String get svcReportOffPlatform => 'Demande de paiement hors WinPlus';

  @override
  String get svcReportPoorQuality => 'Séance de mauvaise qualité';

  @override
  String get svcReportSafety => 'Problème de sécurité';

  @override
  String get svcRequestFailed => 'Demande impossible.';

  @override
  String get svcReviewSendFailed => 'Impossible d\'envoyer l\'avis.';

  @override
  String get svcSendFailed => 'Envoi impossible.';

  @override
  String get svcSessionStatusConfirmed => 'Prévue';

  @override
  String get svcSignupFailed => 'Inscription impossible';

  @override
  String svcStudentFallback(Object id) {
    return 'Élève #$id';
  }

  @override
  String get svcTopUpDone => 'Recharge effectuée.';

  @override
  String get svcTutorsLoadFailed => 'Impossible de charger vos répétiteurs.';

  @override
  String get svcVerifEventIdentityApproved => 'Pièce d\'identité validée';

  @override
  String get svcVerifEventIdentityFilesPurged =>
      'Fichiers supprimés (conservation limitée)';

  @override
  String get svcVerifEventIdentityRejected => 'Pièce d\'identité refusée';

  @override
  String get svcVerifEventIdentitySubmitted => 'Pièce d\'identité déposée';

  @override
  String get svcVerifEventIdentitySuperseded => 'Dépôt remplacé';

  @override
  String get svcVerifEventInstitutionEndorsed => 'Caution d\'une institution';

  @override
  String get svcVerifEventInstitutionRevoked => 'Caution retirée';

  @override
  String get svcVerifEventInterviewCancelled => 'Entretien annulé';

  @override
  String get svcVerifEventInterviewFailed => 'Entretien non concluant';

  @override
  String get svcVerifEventInterviewNoShow => 'Absent à l\'entretien';

  @override
  String get svcVerifEventInterviewPassed => 'Entretien réussi';

  @override
  String get svcVerifEventInterviewRequested => 'Entretien demandé';

  @override
  String get svcVerifEventInterviewScheduled => 'Entretien planifié';

  @override
  String get svcVerifEventStatusUnverified => 'Vérification retirée';

  @override
  String get svcVerifEventSuspensionLifted => 'Suspension levée';

  @override
  String get svcVerifLoadFailed => 'Impossible de charger votre vérification.';

  @override
  String get svcVerifRouteInstitution => 'Caution d\'une institution';

  @override
  String get svcVerifRouteInterview => 'Entretien';

  @override
  String get svcWinaiLimit =>
      'Limite WinAI atteinte. Un plan supérieur permet de continuer.';

  @override
  String get svcWinaiUnavailable =>
      'WinAI est momentanément indisponible. Merci de réessayer dans quelques minutes.';

  @override
  String get svcWithdrawFailed => 'Retrait impossible.';

  @override
  String switchToLanguage(String lang) {
    return 'Passer en $lang';
  }

  @override
  String get teacherAiInputHint => 'Génère un quiz, une fiche, une correction…';

  @override
  String get teacherAiSuggestCorrection => 'Correction type';

  @override
  String get teacherAiSuggestQuiz => 'Quiz Terminale C (10 QCM)';

  @override
  String get teacherAiSuggestSheet => 'Fiche de cours';

  @override
  String get teacherAiSuggestTitle => 'Optimiser un titre';

  @override
  String get teacherAiTagline => 'Votre assistant éditorial & pédagogique';

  @override
  String get teacherBookingAcceptError =>
      'Impossible d\'accepter cette demande.';

  @override
  String get teacherBookingAcceptMonth => 'Accepter le mois';

  @override
  String get teacherBookingAssignments => 'Attributions';

  @override
  String get teacherBookingAutoMaterial =>
      'Support WinAI généré à l\'acceptation';

  @override
  String get teacherBookingAutoMaterialHint =>
      'Décompté de votre usage WinAI ; vous le relisez avant de le partager.';

  @override
  String teacherBookingBeneficiaries(Object count) {
    return '$count élève(s) :';
  }

  @override
  String get teacherBookingCompleteError =>
      'Impossible de clôturer cette séance.';

  @override
  String get teacherBookingConfirmedEmpty =>
      'Aucune séance confirmée pour le moment.';

  @override
  String get teacherBookingDeclineEngagementMessage =>
      'Le payeur est remboursé intégralement, séance par séance ; si le mois a été payé par Mobile Money, les frais sont retenus sur votre solde.';

  @override
  String get teacherBookingDeclineEngagementTitle =>
      'Refuser l\'engagement entier';

  @override
  String get teacherBookingDeclineError =>
      'Impossible de refuser cette demande.';

  @override
  String get teacherBookingDeclineMessage =>
      'Celui qui a payé (élève, parent, institution ou membre du groupe) sera remboursé intégralement sur son portefeuille WinPlus ; si la séance a été payée par Mobile Money, les frais de l\'opérateur seront retenus sur votre solde.';

  @override
  String get teacherBookingDeclineTitle => 'Refuser la demande';

  @override
  String get teacherBookingDeclined =>
      'Demande refusée : le payeur est remboursé sur son portefeuille.';

  @override
  String teacherBookingDeclinedFee(Object amount) {
    return 'Demande refusée : le payeur est remboursé, $amount XAF de frais Mobile Money retenus sur votre solde.';
  }

  @override
  String get teacherBookingDetail => 'Détail';

  @override
  String teacherBookingDiscount(Object percent) {
    return '(remise $percent %)';
  }

  @override
  String teacherBookingDisputeReason(Object reason) {
    return 'Motif de contestation : $reason';
  }

  @override
  String get teacherBookingEngagementAccepted =>
      'Engagement accepté : toutes les séances du mois sont confirmées.';

  @override
  String get teacherBookingEngagementRequests =>
      'Demandes d\'engagement mensuel';

  @override
  String get teacherBookingExpiresSoon => 'Expire bientôt';

  @override
  String teacherBookingGroupSession(Object count) {
    return 'Séance de groupe · $count élèves';
  }

  @override
  String get teacherBookingHidePrice => 'Masquer le détail du prix';

  @override
  String get teacherBookingMarkCompleted => 'Marquer effectuée';

  @override
  String teacherBookingMinutes(Object count) {
    return '$count min';
  }

  @override
  String teacherBookingMinutesToAnswer(Object count) {
    return '$count min pour répondre';
  }

  @override
  String get teacherBookingModeStudentHome => 'À domicile (élève)';

  @override
  String teacherBookingPaidBy(Object payer) {
    return 'Payée par : $payer';
  }

  @override
  String teacherBookingPaidInAdvance(Object amount) {
    return '$amount XAF payés d\'avance';
  }

  @override
  String get teacherBookingPaidPerSession => 'versés séance par séance';

  @override
  String teacherBookingParticipants(Object who, Object names) {
    return '$who : $names';
  }

  @override
  String get teacherBookingPendingEmpty =>
      'Aucune demande en attente pour le moment.';

  @override
  String get teacherBookingPendingTitle => 'Demandes en attente';

  @override
  String get teacherBookingPrepareMaterial => 'Préparer le support avec WinAI';

  @override
  String teacherBookingQuote(Object note) {
    return '« $note »';
  }

  @override
  String get teacherBookingReasonHint => 'Motif (optionnel)';

  @override
  String teacherBookingSessionsCount(Object count) {
    return '$count séances';
  }

  @override
  String get teacherBookingSettingError => 'Réglage impossible.';

  @override
  String get teacherBookingShowPrice => 'Voir le détail du prix';

  @override
  String get teacherBookingTheStudent => 'l\'élève';

  @override
  String get teacherBookingTopics => 'Sujets à travailler';

  @override
  String get teacherBookingUpcomingTitle => 'Séances à venir / à clôturer';

  @override
  String get teacherBookingViaAssignment => 'via une attribution';

  @override
  String get teacherClassAdd => 'Ajouter';

  @override
  String get teacherClassAddStudent => 'Ajouter un élève';

  @override
  String get teacherClassAddStudentError =>
      'Cet élève n\'a pas pu être ajouté.';

  @override
  String get teacherClassAddStudentErrorDetail =>
      'Cet élève n\'a pas pu être ajouté (email inconnu ou déjà membre).';

  @override
  String get teacherClassAssignmentCreateError =>
      'Le devoir n\'a pas pu être créé.';

  @override
  String get teacherClassAssignmentCreated =>
      'Devoir créé. Les élèves sont notifiés.';

  @override
  String get teacherClassAssignmentTitle => 'Titre du devoir';

  @override
  String get teacherClassAssignmentTitleHint => 'Ex. Devoir maison n°3';

  @override
  String get teacherClassAssignmentsLoadError =>
      'Les devoirs n\'ont pas pu être chargés.';

  @override
  String get teacherClassAssignmentsTab => 'Devoirs';

  @override
  String teacherClassCopies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count copies',
      one: '$count copie',
    );
    return '$_temp0';
  }

  @override
  String get teacherClassCreateAssignment => 'Créer le devoir';

  @override
  String get teacherClassNewAssignment => 'Nouveau devoir';

  @override
  String get teacherClassNoAssignments => 'Aucun devoir pour l\'instant';

  @override
  String get teacherClassNoStudents => 'Aucun élève dans cette classe';

  @override
  String get teacherClassNoStudentsHint =>
      'Ajoutez un élève par son email WinPlus.';

  @override
  String get teacherClassReferenceHint => 'Votre propre corrigé…';

  @override
  String get teacherClassReferenceLabel => 'Corrigé de référence (facultatif)';

  @override
  String get teacherClassRemove => 'Retirer';

  @override
  String get teacherClassRemoveFromClass => 'Retirer de la classe';

  @override
  String teacherClassRemoveStudentBody(Object name, Object className) {
    return '$name sera retiré(e) de « $className ».';
  }

  @override
  String get teacherClassRemoveStudentError =>
      'Cet élève n\'a pas pu être retiré.';

  @override
  String get teacherClassRemoveStudentTitle => 'Retirer cet élève ?';

  @override
  String get teacherClassStatementHint => 'Collez l\'énoncé…';

  @override
  String get teacherClassStatementLabel => 'Énoncé (génère le barème WinAI)';

  @override
  String get teacherClassStudentAdded => 'Élève ajouté.';

  @override
  String get teacherClassStudentEmailHint => 'eleve@exemple.cm';

  @override
  String get teacherClassStudentEmailLabel => 'Email WinPlus de l\'élève';

  @override
  String get teacherClassStudentsLoadError =>
      'Les élèves n\'ont pas pu être chargés.';

  @override
  String teacherClassToMark(Object count) {
    return '$count à corriger';
  }

  @override
  String get teacherClassesActionFailed => 'Cette action a échoué.';

  @override
  String teacherClassesAverage(Object avg) {
    return 'moy. $avg';
  }

  @override
  String get teacherClassesCreate => 'Créer une classe';

  @override
  String get teacherClassesCreateError =>
      'Cette classe n\'a pas pu être créée (nom déjà utilisé ?).';

  @override
  String teacherClassesCreated(Object name) {
    return 'Classe « $name » créée.';
  }

  @override
  String teacherClassesDeactivateBody(Object name, Object count) {
    return '« $name » contient $count élève(s) : elle sera désactivée (pas supprimée) et retirée de la liste.';
  }

  @override
  String get teacherClassesDeactivateTitle => 'Désactiver la classe ?';

  @override
  String teacherClassesDeleteBody(Object name) {
    return 'Supprimer définitivement « $name » ?';
  }

  @override
  String get teacherClassesDeleteTitle => 'Supprimer la classe ?';

  @override
  String get teacherClassesHideInactive => 'Masquer désactivées';

  @override
  String get teacherClassesInactive => 'Désactivée';

  @override
  String get teacherClassesLevelHint => 'Ex: Terminale';

  @override
  String get teacherClassesLoadError =>
      'Vos classes n\'ont pas pu être chargées.';

  @override
  String get teacherClassesMyBookings => 'Mes réservations élèves';

  @override
  String get teacherClassesMyLinks => 'Mes liaisons directes';

  @override
  String get teacherClassesName => 'Nom de la classe';

  @override
  String get teacherClassesNameHint => 'Ex: Terminale C Maths';

  @override
  String get teacherClassesNone => 'Aucune classe';

  @override
  String get teacherClassesNoneYet => 'Aucune classe pour le moment';

  @override
  String get teacherClassesReactivateError =>
      'Cette classe n\'a pas pu être réactivée.';

  @override
  String get teacherClassesRequired => 'Nom, niveau et année sont requis.';

  @override
  String get teacherClassesShowInactive => 'Voir désactivées';

  @override
  String teacherClassesStudents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count élèves',
      one: '$count élève',
    );
    return '$_temp0';
  }

  @override
  String get teacherClassesTitle => 'Mes classes';

  @override
  String get teacherClassesYear => 'Année académique';

  @override
  String get teacherClassesYearHint => 'Ex: 2026-2027';

  @override
  String get teacherContentChangeStatus => 'Changer le statut';

  @override
  String get teacherContentCoursesBanner =>
      'Créez et gérez vos cours structurés';

  @override
  String teacherContentDeleteBody(Object title) {
    return '« $title » sera définitivement supprimé.';
  }

  @override
  String get teacherContentDeleteTitle => 'Supprimer ?';

  @override
  String get teacherContentDownloadsShort => 'Téléch.';

  @override
  String get teacherContentEditInfo => 'Modifier les infos';

  @override
  String get teacherContentEmpty => 'Aucun contenu.';

  @override
  String get teacherContentManage => 'Gérer';

  @override
  String get teacherContentRating => 'Note';

  @override
  String get teacherContentStats => 'Statistiques';

  @override
  String teacherStatsRating(int count) {
    return 'Note moyenne ($count avis)';
  }

  @override
  String get teacherStatsEnrollments => 'Élèves inscrits';

  @override
  String get teacherStatsSales => 'Ventes';

  @override
  String get teacherStatsGross => 'Revenu brut';

  @override
  String get teacherStatsNet => 'Votre part';

  @override
  String get teacherStatsLoadError =>
      'Les statistiques de ce contenu n\'ont pas pu être chargées.';

  @override
  String get teacherContentStatusArchived => 'Archivé';

  @override
  String teacherContentStatusChanged(Object status) {
    return 'Statut changé : $status';
  }

  @override
  String get teacherContentStatusReview => 'En révision';

  @override
  String get teacherCorrectionCorrect => 'Corriger';

  @override
  String get teacherCorrectionEmpty => 'Aucune copie';

  @override
  String get teacherCorrectionFeedbackHint => 'Commentaire pour l\'élève…';

  @override
  String get teacherCorrectionFilterMarked => 'Corrigé';

  @override
  String get teacherCorrectionGrade => 'Note : ';

  @override
  String teacherCorrectionPendingCount(Object count) {
    return '$count en attente';
  }

  @override
  String get teacherCorrectionQueueTitle => 'Corrections';

  @override
  String get teacherCorrectionSend => 'Envoyer la correction';

  @override
  String get teacherCorrectionSendError => 'Erreur lors de l\'envoi.';

  @override
  String teacherCorrectionSent(Object name) {
    return 'Correction envoyée à $name.';
  }

  @override
  String teacherCorrectionSheetTitle(Object name) {
    return 'Corriger : $name';
  }

  @override
  String get teacherCorrectionView => 'Voir la correction';

  @override
  String get teacherCoursesCopyLink => 'Copier le lien';

  @override
  String get teacherCoursesOpenSite => 'Ouvrir le site';

  @override
  String get commonLinkOpenError =>
      'Impossible d\'ouvrir le lien sur ce téléphone.';

  @override
  String teacherCoursesCreateOnWeb(Object url) {
    return 'La création et l\'édition des formations se font sur le site WinPlus, depuis votre espace enseignant, avec le même compte :\n\n$url\n\nVos formations apparaissent ensuite ici.';
  }

  @override
  String get teacherCoursesCreateTitle => 'Créer une formation';

  @override
  String teacherCoursesDeleteBody(Object title) {
    return 'Cette action est irréversible. La formation « $title » sera définitivement supprimée.';
  }

  @override
  String get teacherCoursesDeleteError =>
      'Impossible de supprimer la formation.';

  @override
  String get teacherCoursesDeleteTitle => 'Supprimer la formation ?';

  @override
  String get teacherCoursesDeleted => 'Formation supprimée.';

  @override
  String get teacherCoursesDetailError => 'Impossible de charger les détails.';

  @override
  String get teacherCoursesEmptyAll => 'Vous n\'avez pas encore de formation.';

  @override
  String get teacherCoursesEmptyStatus => 'Aucune formation avec ce statut.';

  @override
  String teacherCoursesEnrolled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inscrits',
      one: '$count inscrit',
    );
    return '$_temp0';
  }

  @override
  String teacherCoursesEnrolledMany(Object count) {
    return '$count inscrits';
  }

  @override
  String teacherCoursesLessons(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leçons',
      one: '$count leçon',
    );
    return '$_temp0';
  }

  @override
  String teacherCoursesLimitPending(Object count) {
    return '$count en attente de validation';
  }

  @override
  String teacherCoursesLimitPublished(Object published, Object max) {
    return 'Formations publiées : $published / $max';
  }

  @override
  String get teacherCoursesLimitReached =>
      'limite de votre plan atteinte : passez à un plan supérieur pour en publier davantage.';

  @override
  String get teacherCoursesLimitUnlimited =>
      'Votre plan permet de publier un nombre illimité de formations.';

  @override
  String get teacherCoursesLinkCopied =>
      'Lien copié : ouvrez-le dans votre navigateur.';

  @override
  String get teacherCoursesLoadError => 'Impossible de charger les formations.';

  @override
  String get teacherCoursesSubmit => 'Soumettre à validation';

  @override
  String get teacherCoursesSubmitError =>
      'La formation n\'a pas pu être soumise.';

  @override
  String get teacherCoursesSubmitted => 'Formation soumise à validation.';

  @override
  String get teacherCoursesViewDetails => 'Voir détails';

  @override
  String get teacherDashActiveStudents => 'Étudiants actifs';

  @override
  String get teacherDashAvgRating => 'Note moyenne';

  @override
  String get teacherDashAvgShort => 'note moy.';

  @override
  String get teacherDashDownloads => 'Téléchargements';

  @override
  String teacherDashDownloadsCount(Object count) {
    return '$count téléch.';
  }

  @override
  String get teacherDashLast4Weeks => '4 dernières semaines';

  @override
  String get teacherDashMonthRevenue => 'Revenus du mois';

  @override
  String get teacherDashNoContent => 'Aucun contenu publié.';

  @override
  String get teacherDashOutOf5 => 'Sur 5';

  @override
  String teacherDashPlan(Object plan) {
    return 'PLAN $plan';
  }

  @override
  String get teacherDashPublished => 'publiés';

  @override
  String get teacherDashPublishedContent => 'Contenus publiés';

  @override
  String get teacherDashRecentContent => 'Contenus récents';

  @override
  String get teacherDashShareLabel => 'Part sur vos séances : ';

  @override
  String teacherDashShareValue(Object percent) {
    return '$percent % de vos revenus';
  }

  @override
  String teacherDashThisMonth(Object amount) {
    return '$amount XAF ce mois';
  }

  @override
  String get teacherGroupApplyFlat => 'Prix fixe';

  @override
  String get teacherGroupApplyPerStudent => 'Prix par élève';

  @override
  String teacherGroupBasedOn(Object count) {
    return '(d\'après $count tuteurs)';
  }

  @override
  String get teacherGroupEstimate => '(estimation)';

  @override
  String get teacherGroupFlatExample =>
      'Ex. 150 % : une séance individuelle à 6 000 XAF coûte 9 000 XAF pour le groupe, quel que soit le nombre d\'élèves.';

  @override
  String get teacherGroupFlatLabel => 'Prix du groupe (% du prix individuel)';

  @override
  String teacherGroupFlatLine(Object percent) {
    return 'Ou prix fixe pour le groupe : $percent % du prix individuel';
  }

  @override
  String get teacherGroupIntro =>
      'Un parent, une institution ou un groupe d\'étude peut réserver pour plusieurs élèves. Une séance de groupe occupe votre créneau une seule fois.';

  @override
  String get teacherGroupMaxSizeLabel => 'Taille maximale du groupe (élèves)';

  @override
  String teacherGroupMaxSizeLine(Object count) {
    return 'Taille maximale : $count élèves';
  }

  @override
  String get teacherGroupMethodFlat => 'Prix fixe pour le groupe';

  @override
  String get teacherGroupMethodNone => 'Individuel seulement';

  @override
  String get teacherGroupMethodPerStudent => 'Prix par élève dégressif';

  @override
  String teacherGroupPerStudentLine(Object count, Object percent) {
    return 'Prix par élève, dès $count élèves : −$percent %';
  }

  @override
  String teacherGroupStudents(Object count) {
    return '$count élèves';
  }

  @override
  String get teacherGroupSubjectsFirst => 'Choisissez d\'abord vos matières.';

  @override
  String get teacherGroupSuggest => 'Proposer (WinAI)';

  @override
  String get teacherGroupSuggestError =>
      'WinAI n\'a pas pu proposer de réglages de groupe pour l\'instant.';

  @override
  String get teacherGroupSuggested => 'Réglages proposés par WinAI';

  @override
  String get teacherGroupTierHint =>
      'Seul le palier le plus haut atteint s\'applique. Sans palier, chaque élève paie le prix individuel.';

  @override
  String get teacherGroupTitle => 'Séances de groupe';

  @override
  String get teacherLinksInvite => 'Inviter un élève';

  @override
  String get teacherLinksInviteSent => 'Invitation envoyée !';

  @override
  String get teacherLinksLinkedTab => 'Liés';

  @override
  String get teacherLinksNoLinked => 'Aucun élève lié';

  @override
  String get teacherLinksNoPending => 'Aucune invitation en attente';

  @override
  String get teacherLinksSearchHint =>
      'Nom (3 lettres au moins) ou e-mail exact…';

  @override
  String get teacherLinksTitle => 'Mes liaisons élèves';

  @override
  String get teacherPricingAddMod => '+ Ajouter une modulation';

  @override
  String get teacherPricingAddRate => '+ Ajouter un tarif';

  @override
  String get teacherPricingAddTier => 'Ajouter un palier';

  @override
  String get teacherPricingAddTierPlus => '+ Ajouter un palier';

  @override
  String get teacherPricingAllDay => 'Toute la journée';

  @override
  String get teacherPricingAllModes => 'Tous modes';

  @override
  String get teacherPricingBaseTitle => 'Tarif de base par matière et par mode';

  @override
  String get teacherPricingDurHint =>
      'Seul le palier le plus haut atteint s\'applique.';

  @override
  String get teacherPricingDurTitle => 'Dégressivité selon la durée';

  @override
  String get teacherPricingEnd => 'Fin';

  @override
  String get teacherPricingFrom => 'Dès ';

  @override
  String get teacherPricingGridIntro =>
      'Sans grille, votre tarif horaire s\'applique partout. Facturation au prorata des tranches de 30 min ; le prix exact est calculé par WinPlus et montré à l\'élève avant paiement.';

  @override
  String get teacherPricingGridTitle => 'Grille tarifaire (facultatif)';

  @override
  String get teacherPricingIgnore => 'Ignorer';

  @override
  String get teacherPricingInPerson => 'Présentiel';

  @override
  String get teacherPricingModExample => 'Ex. +20 % le soir, −10 % en matinée.';

  @override
  String get teacherPricingModName => 'Nom (ex. Soir)';

  @override
  String get teacherPricingModTitle => 'Modulation par créneau';

  @override
  String get teacherPricingRemoveMod => 'Supprimer cette modulation';

  @override
  String get teacherPricingRemoveRate => 'Supprimer ce tarif';

  @override
  String get teacherPricingRemoveTier => 'Supprimer ce palier';

  @override
  String get teacherPricingSubjectsFirst =>
      'Choisissez d\'abord vos matières (étape 1).';

  @override
  String get teacherPricingSuggest => 'Proposer une grille (WinAI)';

  @override
  String get teacherPricingSuggestError =>
      'WinAI n\'a pas pu proposer de grille.';

  @override
  String get teacherPricingSuggested => 'Grille proposée par WinAI';

  @override
  String get teacherProfileActivate => 'Activer';

  @override
  String get teacherProfileActivateError =>
      'Complétez les champs essentiels avant d\'activer votre profil.';

  @override
  String get teacherProfileActivated =>
      'Votre profil tuteur est visible dans la recherche !';

  @override
  String get teacherProfileActiveAfterSuspension =>
      'Actif après examen de la suspension';

  @override
  String get teacherProfileActiveAfterVerification =>
      'Actif après vérification';

  @override
  String get teacherProfileAddZone => 'Ajouter cette zone';

  @override
  String get teacherProfileAiSuggestion => 'Suggestion WinAI';

  @override
  String get teacherProfileAiUnavailable =>
      'WinAI indisponible pour l\'instant.';

  @override
  String get teacherProfileAtMyHome => 'À domicile chez moi';

  @override
  String get teacherProfileAtStudentHome => 'À domicile chez l\'élève';

  @override
  String get teacherProfileBackToEdit => 'Retour à l\'édition';

  @override
  String get teacherProfileBio => 'Bio courte (300 caractères max)';

  @override
  String get teacherProfileBlockedDefault =>
      'Le présentiel est réservé aux tuteurs vérifiés.';

  @override
  String get teacherProfileBookPreview => 'Réserver (aperçu  désactivé)';

  @override
  String get teacherProfileChooseCity => 'Choisir une ville…';

  @override
  String get teacherProfileCityOrDistrictHint => 'Nom de la ville / quartier';

  @override
  String get teacherProfileCompletion => 'Complétude du profil';

  @override
  String get teacherProfileDiploma =>
      'Diplôme (facultatif, badge « Diplôme vérifié », sans effet sur le présentiel)';

  @override
  String get teacherProfileDistrictHint => 'Quartier (optionnel)…';

  @override
  String teacherProfileDocStatus(Object status) {
    return 'Statut : $status';
  }

  @override
  String get teacherProfileDocUrlHint => 'URL du document uploadé';

  @override
  String get teacherProfileFullRefund =>
      'Remboursement total si annulé au moins';

  @override
  String get teacherProfileGetVerified => 'Me faire vérifier';

  @override
  String get teacherProfileHourlyRate => 'Tarif horaire (XAF)';

  @override
  String get teacherProfileHourlyRateHint => 'ex: 3000';

  @override
  String teacherProfileHours(Object count) {
    return '$count h';
  }

  @override
  String get teacherProfileHoursBefore => 'h avant';

  @override
  String get teacherProfileKeptSuspended =>
      'Vos choix présentiels restent enregistrés et redeviendront actifs à la levée de la suspension.';

  @override
  String get teacherProfileKeptUnverified =>
      'Vos choix présentiels sont enregistrés et deviendront actifs dès votre vérification.';

  @override
  String get teacherProfileLevelEnam => 'ENAM Administration';

  @override
  String get teacherProfileLevelsCovered => 'Niveaux couverts';

  @override
  String get teacherProfileLoadError =>
      'Impossible de charger votre profil tuteur.';

  @override
  String get teacherProfileMaxPerWeek => 'Séances max par semaine';

  @override
  String get teacherProfileModes => 'Modes d\'intervention';

  @override
  String get teacherProfileMonthlyDesc =>
      'Mêmes créneaux chaque semaine pendant 4 semaines, payés d\'avance ; vous êtes payé séance par séance.';

  @override
  String teacherProfileMonthlyDiscountHint(Object max) {
    return 'Remise mensuelle en % (0 à $max)';
  }

  @override
  String get teacherProfileMonthlyHint =>
      'Appliquée au prix de chaque séance du mois, calculé par votre grille.';

  @override
  String get teacherProfileMonthlyToggle => 'Proposer l\'engagement mensuel';

  @override
  String get teacherProfileNeutralPlace => 'Présentiel en espace neutre';

  @override
  String get teacherProfileNoRefund => 'Aucun remboursement à moins de';

  @override
  String get teacherProfileNoneF => 'Aucune';

  @override
  String get teacherProfileNoneM => 'Aucun';

  @override
  String get teacherProfileNotice => 'Délai de préavis minimum';

  @override
  String get teacherProfileOnHoliday => 'En vacances';

  @override
  String get teacherProfileOnlineViaWinplus => 'En ligne via WinPlus';

  @override
  String get teacherProfileOtherCity => 'Autre ville';

  @override
  String get teacherProfilePartialRefund => 'Ensuite, part remboursée';

  @override
  String teacherProfilePolicyBounds(
    Object fullMin,
    Object fullMax,
    Object partialMin,
    Object partialMax,
    Object noMin,
    Object noMax,
  ) {
    return 'Limites fixées par WinPlus : remboursement total entre $fullMin h et $fullMax h avant, part remboursée de $partialMin à $partialMax %, aucun remboursement en dessous de $noMin à $noMax h.';
  }

  @override
  String get teacherProfilePolicyIntro =>
      'Ce que l\'élève récupère s\'il annule lui-même (les frais Mobile Money restent à sa charge).';

  @override
  String get teacherProfilePreview => 'Voir mon profil comme un élève';

  @override
  String get teacherProfilePrevious => 'Précédent';

  @override
  String get teacherProfileProTitle => 'Titre professionnel';

  @override
  String get teacherProfileProTitleHint => 'ex: Prof de Maths  Terminale C/D';

  @override
  String get teacherProfileRate => 'Tarif';

  @override
  String teacherProfileRateSuggested(
    Object rate,
    Object low,
    Object high,
    Object explanation,
  ) {
    return '$rate XAF/h suggéré ($low-$high). $explanation';
  }

  @override
  String teacherProfileRating(String rating, int count) {
    return '★ $rating · $count avis';
  }

  @override
  String get teacherProfileNoReviews => 'Aucun avis pour le moment';

  @override
  String get teacherProfileSaveError => 'Erreur lors de l\'enregistrement.';

  @override
  String get teacherProfileSaving => 'Enregistrement…';

  @override
  String get teacherProfileSpecCatchUp => 'Rattrapage express';

  @override
  String get teacherProfileSpecContestPrep => 'Préparation concours';

  @override
  String get teacherProfileSpecHoliday => 'Cours de vacances';

  @override
  String get teacherProfileSpecSchoolSupport => 'Soutien scolaire';

  @override
  String get teacherProfileSpecialties => 'Spécialités';

  @override
  String get teacherProfileStepSaved => 'Étape enregistrée.';

  @override
  String get teacherProfileStyle => 'Style pédagogique';

  @override
  String get teacherProfileStyleInteractive => 'Interactif';

  @override
  String get teacherProfileStyleMixed => 'Mixte';

  @override
  String get teacherProfileStyleStructured => 'Structuré';

  @override
  String get teacherProfileSubjectsTaught => 'Matières enseignées';

  @override
  String get teacherProfileTitle => 'Mode Tuteur';

  @override
  String get teacherProfileTrialOffered => 'Séance d\'essai proposée';

  @override
  String get teacherProfileTrialPriceHint => 'Prix (0 = gratuite)';

  @override
  String get teacherProfileTrialToggle => 'Proposer une séance d\'essai';

  @override
  String get teacherProfileUnlimited => 'Illimité';

  @override
  String get teacherProfileUseRate => 'Utiliser ce tarif';

  @override
  String get teacherProfileVerifOpen => 'Vérifié : présentiel ouvert';

  @override
  String get teacherProfileVerifRoutes =>
      'Pièce d\'identité, entretien ou caution d\'institution';

  @override
  String get teacherProfileVerifSuspended =>
      'Présentiel suspendu en attendant un examen';

  @override
  String get teacherProfileVerification => 'Vérification pour le présentiel';

  @override
  String get teacherProfileVideo => 'Vidéo de présentation (optionnel)';

  @override
  String get teacherProfileWeeklySlots =>
      'Créneaux hebdomadaires (tap pour activer)';

  @override
  String get teacherProfileZones => 'Zones géographiques couvertes';

  @override
  String get teacherPublishAmountHint => 'Montant en XAF (ex: 500)';

  @override
  String get teacherPublishChooseFile => 'Choisir un fichier';

  @override
  String get teacherPublishDescriptionHint =>
      'Décrivez le contenu (objectifs, niveau, contenu…)';

  @override
  String get teacherPublishFileRequired => 'Veuillez choisir un fichier.';

  @override
  String get teacherPublishFreePrice => 'Prix libre';

  @override
  String get teacherPublishFreePriceHint => 'Fixez votre propre prix en XAF';

  @override
  String get teacherPublishNetworkError => 'Erreur réseau. Réessayez.';

  @override
  String get teacherPublishReviewNote =>
      'Votre contenu sera examiné avant d\'être publié (24-48h)';

  @override
  String teacherPublishSizeBytes(Object size) {
    return '$size o';
  }

  @override
  String teacherPublishSizeKb(Object size) {
    return '$size Ko';
  }

  @override
  String teacherPublishSizeMb(Object size) {
    return '$size Mo';
  }

  @override
  String get teacherPublishSubmit => 'Publier pour révision';

  @override
  String get teacherPublishSubmitFailed => 'Échec de la soumission. Réessayez.';

  @override
  String get teacherPublishSubmitted => 'Contenu soumis pour révision !';

  @override
  String get teacherPublishSubscriptionOnly => 'Abonnement uniquement';

  @override
  String get teacherPublishSubscriptionOnlyHint =>
      'Accessible à tous les abonnés';

  @override
  String get teacherPublishTitle => 'Publier un contenu';

  @override
  String get teacherPublishTitleHint => 'Ex: BAC C Mathématiques 2024';

  @override
  String get teacherPublishTitleRequired => 'Veuillez saisir un titre.';

  @override
  String get teacherPublishType => 'Type';

  @override
  String get teacherPublishTypePack => 'Pack';

  @override
  String get teacherPublishTypeSheet => 'Fiche';

  @override
  String get teacherPublishYear => 'Année';

  @override
  String get teacherPublishYearHint => 'Ex: 2024';

  @override
  String get teacherSession30Min => '30 min';

  @override
  String get teacherSession3h => '3h';

  @override
  String get teacherSessionCreateButton => 'Créer la session';

  @override
  String get teacherSessionCreateError => 'Erreur lors de la création.';

  @override
  String get teacherSessionCreateTitle => 'Créer une session';

  @override
  String get teacherSessionCreated => 'Session créée !';

  @override
  String get teacherSessionCreatedHint =>
      'Les étudiants inscrits recevront une notification.';

  @override
  String get teacherSessionDateHint => '25 août 2026 à 14h00';

  @override
  String get teacherSessionDateLabel => 'Date et heure';

  @override
  String teacherSessionDuration(Object minutes) {
    return 'Durée : $minutes';
  }

  @override
  String get teacherSessionLinkLabel => 'Lien de la session (Zoom, Meet…)';

  @override
  String teacherSessionMaxStudents(Object count) {
    return 'Max étudiants : $count';
  }

  @override
  String get teacherSessionTitleHint => 'Révision Dérivées  BAC C';

  @override
  String get teacherSessionTitleLabel => 'Titre de la session *';

  @override
  String get teacherSessionsDemo1 => 'Révision Dérivées  Tle C';

  @override
  String get teacherSessionsDemo2 => 'Correction épreuve Physique';

  @override
  String get teacherSessionsPlan => 'Planifier une session';

  @override
  String get teacherSessionsSoon => '● Bientôt';

  @override
  String teacherSessionsToday(Object weekday, Object date) {
    return 'Aujourd\'hui, $weekday $date';
  }

  @override
  String get teacherSessionsViewDetails => 'Voir les détails';

  @override
  String get teacherVerifActive => 'Active';

  @override
  String get teacherVerifAttach =>
      'Joindre ma pièce et mon selfie à l\'entretien';

  @override
  String get teacherVerifAvailability => 'Vos disponibilités';

  @override
  String get teacherVerifAvailabilityHint => 'Ex. : mardi et jeudi après 17 h';

  @override
  String get teacherVerifBack => 'Verso (si besoin)';

  @override
  String get teacherVerifCameraUnavailable =>
      'Appareil photo indisponible : choisissez plutôt une photo de votre visage dans vos fichiers.';

  @override
  String get teacherVerifCancelRequest => 'Annuler la demande';

  @override
  String get teacherVerifCancelled => 'Demande annulée.';

  @override
  String get teacherVerifChoose => 'Choisir';

  @override
  String get teacherVerifCityHint => 'Douala, Yaoundé…';

  @override
  String get teacherVerifDocType => 'Type de pièce';

  @override
  String get teacherVerifFile => 'Fichier';

  @override
  String teacherVerifFileLine(Object label, Object fileName) {
    return '$label : $fileName';
  }

  @override
  String get teacherVerifFileTooBig =>
      'Fichier trop volumineux (8 Mo maximum).';

  @override
  String get teacherVerifFront => 'Recto de la pièce';

  @override
  String get teacherVerifHistory => 'Historique';

  @override
  String get teacherVerifIdentityOk => 'Votre pièce d\'identité est validée.';

  @override
  String get teacherVerifIdentityText =>
      'Un administrateur compare la photo de votre pièce et votre visage.';

  @override
  String get teacherVerifIdentityTitle => 'Pièce d\'identité et selfie';

  @override
  String get teacherVerifInactiveLink => '(rattachement inactif)';

  @override
  String get teacherVerifInstitutionText =>
      'Si vous êtes rattaché à un établissement sur WinPlus, il peut vous cautionner après vous avoir vérifié par ses propres moyens. Si le rattachement ou la caution est retiré, cette voie tombe.';

  @override
  String get teacherVerifInstitutionTitle => 'Caution de votre institution';

  @override
  String get teacherVerifInterviewText =>
      'En visio ou en rencontre. L\'entretien ne remplace pas l\'identité : préparez votre pièce, elle est jointe au dossier avec un selfie.';

  @override
  String get teacherVerifInterviewTitle => 'Entretien avec un agent';

  @override
  String get teacherVerifIntro =>
      'Les séances chez l\'élève, chez vous ou en lieu neutre sont réservées aux tuteurs vérifiés. Choisissez une des trois voies : une seule suffit. Le diplôme reste un badge facultatif.';

  @override
  String teacherVerifLastInterview(Object reason) {
    return 'Dernier entretien : $reason';
  }

  @override
  String get teacherVerifJoinInterview => 'Rejoindre l\'entretien';

  @override
  String get teacherVerifJoinInterviewHint =>
      'La salle de visio WinPlus ouvre 15 minutes avant l\'heure prévue. Garde ta pièce d\'identité à portée de main.';

  @override
  String teacherVerifLink(Object url) {
    return 'Lien : $url';
  }

  @override
  String get teacherVerifMeeting => 'Rencontre';

  @override
  String get teacherVerifMeetingCity => 'Ville de la rencontre';

  @override
  String get teacherVerifMessage => 'Message (facultatif)';

  @override
  String get teacherVerifNeedFiles =>
      'Ajoutez au moins le recto de votre pièce et un selfie.';

  @override
  String get teacherVerifNoEndorsement =>
      'Aucune caution pour le moment. Demandez à votre établissement de rattachement (Réseau) de vous cautionner.';

  @override
  String get teacherVerifPassed => 'Entretien réussi.';

  @override
  String get teacherVerifPassedNeedIdentity =>
      'Il reste à valider votre pièce d\'identité et votre selfie pour ouvrir le présentiel.';

  @override
  String teacherVerifPendingSince(Object date) {
    return 'En cours de vérification depuis le $date.';
  }

  @override
  String get teacherVerifPhotoTooBig =>
      'Photo trop volumineuse (8 Mo maximum).';

  @override
  String teacherVerifPlace(Object place) {
    return 'Lieu : $place';
  }

  @override
  String teacherVerifReasonSuffix(Object reason) {
    return ' : $reason';
  }

  @override
  String teacherVerifRejected(Object reason) {
    return 'Refusée : $reason. Vous pouvez envoyer de nouveaux documents.';
  }

  @override
  String get teacherVerifRequestInterview => 'Demander un entretien';

  @override
  String get teacherVerifRequested =>
      'Demande envoyée. Un agent WinPlus va vous proposer une date.';

  @override
  String teacherVerifRequestedOn(Object date) {
    return 'Demande envoyée le $date. Un agent va vous proposer une date.';
  }

  @override
  String get teacherVerifRetake => 'Reprendre';

  @override
  String teacherVerifRetention(Object approved, Object rejected) {
    return 'Fichiers privés, vus seulement par l\'équipe WinPlus, jamais affichés sur votre profil. Supprimés $approved jours après la validation ($rejected jours après un refus) ; seule la décision est conservée.';
  }

  @override
  String teacherVerifRevoked(Object name, Object date) {
    return 'Caution de $name retirée le $date';
  }

  @override
  String teacherVerifRoutesValidated(Object routes) {
    return 'Voie(s) validée(s) : $routes';
  }

  @override
  String teacherVerifScheduledOn(Object date) {
    return 'Prévu le $date';
  }

  @override
  String get teacherVerifSelfie => 'Selfie (votre visage)';

  @override
  String get teacherVerifSent =>
      'Documents envoyés. L\'équipe WinPlus va les comparer.';

  @override
  String get teacherVerifSubmit => 'Envoyer pour vérification';

  @override
  String get teacherVerifSuspended => 'Présentiel suspendu';

  @override
  String get teacherVerifSuspendedBanner =>
      'Suite à des signalements, vos séances présentielles sont suspendues le temps qu\'un membre de l\'équipe WinPlus examine la situation. Vos séances en ligne restent possibles.';

  @override
  String get teacherVerifTake => 'Prendre';

  @override
  String get teacherVerifTitle => 'Vérification présentiel';

  @override
  String get teacherVerifValidated => 'Validée';

  @override
  String teacherVerifVerifiedBy(Object name) {
    return 'vérifié par $name';
  }

  @override
  String get teacherVerifVideo => 'Visio';

  @override
  String get timerBackToWork => 'Retour au travail !';

  @override
  String get timerBreakDone => 'Pause terminée !';

  @override
  String timerDoneBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pomodoros',
      one: '$count pomodoro',
      zero: '$count pomodoro',
    );
    return 'Bravo ! Tu as complété $_temp0 aujourd\'hui.';
  }

  @override
  String get timerModeLongBreak => 'Pause longue';

  @override
  String get timerModePomodoro => 'Pomodoro';

  @override
  String get timerModeShortBreak => 'Pause courte';

  @override
  String get timerNewPomodoro => 'Nouveau pomodoro';

  @override
  String get timerPomodoroDone => 'Pomodoro terminé !';

  @override
  String get timerReset => 'Réinitialiser';

  @override
  String get timerTip =>
      '25 min de travail + 5 min de pause = 1 pomodoro. Après 4 pomodoros, prends une pause longue de 15 min.';

  @override
  String get timerTitle => 'Minuteur Pomodoro';

  @override
  String timerTodayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pomodoros aujourd\'hui',
      one: '$count pomodoro aujourd\'hui',
      zero: '$count pomodoros aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get tutoringActionFailed => 'Action impossible.';

  @override
  String get tutoringAddTopic => 'Ajouter ce sujet';

  @override
  String get tutoringAllClasses => 'Toutes les classes';

  @override
  String get tutoringAllLevels => 'Tous niveaux';

  @override
  String get tutoringAllSubjects => 'Toutes matières';

  @override
  String get tutoringAnotherTopic => 'Autre sujet…';

  @override
  String tutoringAssignAllClass(Object name) {
    return 'Toute la classe $name';
  }

  @override
  String get tutoringAssignChildrenLabel => 'Enfants bénéficiaires';

  @override
  String get tutoringAssignChooseChild => 'Choisissez au moins un enfant.';

  @override
  String get tutoringAssignChooseStudents =>
      'Choisissez des élèves ou une classe.';

  @override
  String get tutoringAssignChooseTutor => 'Choisissez un répétiteur.';

  @override
  String get tutoringAssignError => 'Attribution impossible.';

  @override
  String get tutoringAssignIntro =>
      'Le répétiteur reçoit la demande et l\'accepte ou la refuse. L\'attribution ne réserve rien : elle le met en avant et présélectionne les élèves pour réserver en un clic.';

  @override
  String get tutoringAssignNoChild =>
      'Aucun enfant lié (le lien doit être accepté par l\'enfant).';

  @override
  String get tutoringAssignNoStudent =>
      'Aucun élève actif au rattachement confirmé dans votre institution.';

  @override
  String get tutoringAssignNoTutor => 'Aucun répétiteur trouvé.';

  @override
  String get tutoringAssignNoWholeClass => 'Pas de classe entière';

  @override
  String get tutoringAssignNoteHint =>
      'Un mot pour le répétiteur (objectifs, fréquence…)';

  @override
  String tutoringAssignPending(Object count) {
    return '$count élève(s) rattaché(s) n\'ont pas encore confirmé leur rattachement : ils n\'apparaissent pas ici tant qu\'ils ne l\'ont pas accepté depuis leur compte.';
  }

  @override
  String tutoringAssignResponse(Object note) {
    return 'Réponse : « $note »';
  }

  @override
  String get tutoringAssignStudentsLabel => 'Élèves bénéficiaires';

  @override
  String get tutoringAssignSubjectHint => 'Matière (ex. Mathématiques)';

  @override
  String get tutoringAssignSubmit => 'Envoyer l\'attribution';

  @override
  String get tutoringAssignTutor => 'Attribuer un tuteur';

  @override
  String tutoringAssignedBy(Object name) {
    return 'attribué par $name';
  }

  @override
  String get tutoringAssignedLabel => 'Attribués :';

  @override
  String get tutoringAssignedTitle => 'Tes répétiteurs attribués';

  @override
  String get tutoringAssignedTutor => 'Répétiteur attribué';

  @override
  String get tutoringAssignedTutors => 'Répétiteurs attribués';

  @override
  String get tutoringAvailability14 => 'Disponibilités (14 prochains jours)';

  @override
  String get tutoringAvailableSlots => 'Créneaux disponibles';

  @override
  String get tutoringAvailableSoon => 'Disponible sous 48h';

  @override
  String tutoringBalanceNotCover(Object hint) {
    return 'Le solde ne couvre pas le prix de cette séance. $hint';
  }

  @override
  String tutoringBaseRate(Object rate) {
    return 'Tarif de base : $rate XAF / h';
  }

  @override
  String get tutoringBook => 'Réserver';

  @override
  String get tutoringBookMonthly => 'Réserver au mois';

  @override
  String get tutoringBookSession => 'Réserver une séance';

  @override
  String get tutoringBookedSessions => 'Séances réservées';

  @override
  String get tutoringBookingCancelled => 'Réservation annulée';

  @override
  String get tutoringBookingCreateError =>
      'Erreur lors de la création de la réservation.';

  @override
  String get tutoringBookingsDisputeError =>
      'Impossible d\'envoyer le signalement.';

  @override
  String get tutoringBookingsDisputeSent => 'Signalement envoyé.';

  @override
  String get tutoringBookingsEmpty => 'Aucune réservation pour le moment.';

  @override
  String get tutoringBookingsLoadError =>
      'Impossible de charger les réservations.';

  @override
  String get tutoringBookingsTitle => 'Mes réservations';

  @override
  String get tutoringCalendarError =>
      'Impossible de charger les disponibilités.';

  @override
  String get tutoringCancellationPolicy => 'Politique d\'annulation';

  @override
  String get tutoringCheckNow => 'Vérifier maintenant';

  @override
  String get tutoringChooseDay => 'Choisir un jour';

  @override
  String tutoringClassName(Object name) {
    return 'Classe $name';
  }

  @override
  String get tutoringDate => 'Date';

  @override
  String get tutoringDefaultName => 'Tuteur WinPlus';

  @override
  String get tutoringDiplomaVerified => 'Diplôme vérifié';

  @override
  String get tutoringDispute => 'Contester';

  @override
  String tutoringDisputeSentReason(Object reason) {
    return 'Signalement envoyé : $reason';
  }

  @override
  String get tutoringDisputeSession => 'Contester la séance';

  @override
  String tutoringDisputeUntil(Object date, Object time, Object hours) {
    return 'Un problème ? Contestation possible jusqu\'au $date à $time ($hours h après la séance). Ensuite, le paiement est versé au tuteur.';
  }

  @override
  String get tutoringDurationHint =>
      'Par tranches de 30 min, jusqu\'à la fin de la plage libre.';

  @override
  String get tutoringEndAssignment => 'Mettre fin';

  @override
  String tutoringEndorsedBy(Object name) {
    return 'Caution : $name';
  }

  @override
  String tutoringEndsAt(Object time) {
    return '· fin à $time';
  }

  @override
  String get tutoringEngAccept => 'Accepter l\'engagement';

  @override
  String get tutoringEngAccepted =>
      'Engagement accepté : les séances sont confirmées.';

  @override
  String get tutoringEngAddSlot => 'Ajouter un créneau';

  @override
  String tutoringEngAutoFailed(Object reason) {
    return 'Renouvellement automatique impossible : $reason';
  }

  @override
  String get tutoringEngAutoOff => 'Renouvellement automatique désactivé.';

  @override
  String get tutoringEngAutoOn => 'Renouvellement automatique activé.';

  @override
  String get tutoringEngAutoRenew =>
      'Renouveler automatiquement chaque mois sur le solde';

  @override
  String tutoringEngAutoRenewAt(Object date) {
    return 'Tentative le $date, si les créneaux sont encore libres et le solde suffisant.';
  }

  @override
  String get tutoringEngAutoRenewHelp =>
      'Mêmes créneaux. Tentative 3 jours avant la fin, après un rappel 7 jours avant ; si le solde ne suffit pas ou si un créneau n\'est plus libre, rien n\'est débité et le payeur est prévenu.';

  @override
  String get tutoringEngAutoRenewIf =>
      'Si les créneaux sont encore libres et le solde suffisant.';

  @override
  String get tutoringEngAutoRenewTitle =>
      'Renouvellement automatique sur le solde';

  @override
  String get tutoringEngAutoRenewWalletOnly =>
      'Le renouvellement automatique n\'est possible qu\'avec un paiement par solde.';

  @override
  String get tutoringEngAutoWalletOnly =>
      'Le renouvellement automatique n\'est possible que pour un engagement payé par solde.';

  @override
  String get tutoringEngCancel => 'Annuler l\'engagement';

  @override
  String get tutoringEngCancelPayerConfirm =>
      'Annuler ? Les séances passées restent dues ; chaque séance à venir est remboursée selon la politique du tuteur.';

  @override
  String get tutoringEngCancelSession => 'Annuler cette séance';

  @override
  String tutoringEngCancelSessionConfirm(Object date) {
    return 'Annuler seulement la séance du $date ?';
  }

  @override
  String get tutoringEngCancelTutorConfirm =>
      'Annuler ? Les séances à venir sont remboursées intégralement au payeur.';

  @override
  String get tutoringEngCancelled =>
      'Engagement annulé, remboursements crédités.';

  @override
  String get tutoringEngCreateError => 'Création de l\'engagement impossible.';

  @override
  String get tutoringEngDay => 'Jour';

  @override
  String get tutoringEngDeclineConfirm =>
      'Refuser l\'engagement ? Le payeur est remboursé intégralement.';

  @override
  String get tutoringEngDeclined =>
      'Engagement refusé : le payeur est remboursé.';

  @override
  String tutoringEngDiscountNote(Object percent, Object amount) {
    return 'Remise mensuelle $percent % ($amount XAF). ';
  }

  @override
  String get tutoringEngDisputePrompt => 'Pourquoi contester cette séance ?';

  @override
  String tutoringEngDisputeUntil(Object date) {
    return 'contestation possible jusqu\'au $date';
  }

  @override
  String get tutoringEngDisputed =>
      'Séance contestée : le support va examiner. Les autres séances ne sont pas bloquées.';

  @override
  String get tutoringEngEditSlots => 'Modifier les créneaux';

  @override
  String get tutoringEngExplainProblem => 'Expliquer le problème';

  @override
  String tutoringEngFeesNote(Object amount) {
    return ' Frais Mobile Money retenus sur les remboursements : $amount XAF.';
  }

  @override
  String get tutoringEngFirstDay => 'Premier jour';

  @override
  String get tutoringEngHeld => 'Bloqué';

  @override
  String get tutoringEngIntro =>
      'Les mêmes créneaux chaque semaine pendant 4 semaines, payés d\'avance';

  @override
  String tutoringEngIntroDiscount(Object percent) {
    return ', avec $percent % de remise mensuelle';
  }

  @override
  String get tutoringEngIntroEnd =>
      '. Le tuteur est payé séance par séance, après chaque séance effectuée.';

  @override
  String get tutoringEngMarkedCompleted => 'Séance marquée effectuée.';

  @override
  String get tutoringEngMmSent =>
      'Demande de paiement envoyée sur le téléphone.';

  @override
  String get tutoringEngMomoChip => 'Mobile Money (MTN MoMo ou Orange Money)';

  @override
  String get tutoringEngMoneyFlow =>
      'L\'argent est versé au tuteur séance par séance, après chaque séance effectuée et non contestée.';

  @override
  String tutoringEngMonthlyDiscount(Object percent) {
    return 'Remise mensuelle ($percent %)';
  }

  @override
  String get tutoringEngNotFound => 'Engagement introuvable.';

  @override
  String get tutoringEngNotOffered =>
      'Ce tuteur ne propose pas l\'engagement mensuel.';

  @override
  String get tutoringEngPaidAdvance => 'Payé d\'avance';

  @override
  String tutoringEngPaidByLine(Object subject, Object payer, Object method) {
    return '$subject · payé par $payer · $method';
  }

  @override
  String get tutoringEngPayMonth => 'Payer le mois';

  @override
  String get tutoringEngPaymentNotConfirmed => 'Paiement non confirmé';

  @override
  String get tutoringEngPaymentPending => 'Paiement en attente de confirmation';

  @override
  String get tutoringEngPaymentReceived =>
      'Paiement reçu, en attente du tuteur';

  @override
  String tutoringEngPerMonth(Object count) {
    return '$count séances sur le mois, vérifiées dans l\'agenda du tuteur.';
  }

  @override
  String get tutoringEngPhoneFormat =>
      'Numéro Mobile Money : 9 chiffres (ex. 670000000).';

  @override
  String get tutoringEngQuoteError => 'Impossible de calculer le devis.';

  @override
  String get tutoringEngQuoteHelp =>
      'Le tuteur accepte ou refuse l\'engagement entier ; s\'il refuse ou ne répond pas, tout est remboursé. L\'argent reste bloqué et n\'est versé au tuteur que séance par séance. En cas d\'annulation, la politique ci-dessus s\'applique à chaque séance à venir.';

  @override
  String tutoringEngQuoteRange(Object from, Object to, Object count) {
    return 'Du $from au $to · $count séances';
  }

  @override
  String tutoringEngQuoteStudents(Object count) {
    return ' · $count élèves';
  }

  @override
  String get tutoringEngQuoteUnavailable => 'Devis indisponible.';

  @override
  String tutoringEngRangeSummary(Object from, Object to, Object slots) {
    return 'Du $from au $to · $slots';
  }

  @override
  String tutoringEngReason(Object reason) {
    return 'Motif : $reason';
  }

  @override
  String tutoringEngRefundedAmount(Object amount) {
    return '$amount XAF remboursés';
  }

  @override
  String get tutoringEngRefundedTile => 'Remboursé';

  @override
  String get tutoringEngReleased => 'Versé au tuteur';

  @override
  String get tutoringEngRemoveSlot => 'Retirer ce créneau';

  @override
  String get tutoringEngRenewMm => 'Renouveler par Mobile Money';

  @override
  String get tutoringEngRenewWallet => 'Renouveler (payer avec le solde)';

  @override
  String get tutoringEngRenewal => 'Renouvellement';

  @override
  String get tutoringEngRenewedWallet =>
      'Mois suivant réservé et payé par solde.';

  @override
  String tutoringEngReplyBefore(Object date) {
    return 'Répondez avant le $date';
  }

  @override
  String tutoringEngSameSlots(Object date) {
    return 'Mêmes créneaux à partir du $date. Manuel par défaut ; rappel 7 jours avant la fin.';
  }

  @override
  String get tutoringEngSeeEngagement => 'Voir l\'engagement';

  @override
  String get tutoringEngSeeNextMonth => 'Voir le mois suivant';

  @override
  String get tutoringEngSeeQuote => 'Voir le devis du mois';

  @override
  String get tutoringEngSessionCancelled => 'Séance annulée.';

  @override
  String tutoringEngSessions(Object done, Object total) {
    return 'Séances ($done effectuée(s) sur $total)';
  }

  @override
  String get tutoringEngSomeUnavailable =>
      'Certaines séances ne sont pas disponibles : change le jour, l\'heure ou la date de début.';

  @override
  String get tutoringEngStagePayment => 'Paiement d\'avance';

  @override
  String get tutoringEngStagePlan => 'Engagement mensuel';

  @override
  String get tutoringEngStageQuote => 'Devis du mois';

  @override
  String get tutoringEngStageSuccess => 'Engagement payé';

  @override
  String get tutoringEngStart => 'Début';

  @override
  String get tutoringEngSubtotal => 'Sous-total (grille du tuteur)';

  @override
  String tutoringEngSuccessText(Object count, Object from, Object to) {
    return '$count séances du $from au $to. Le tuteur doit accepter l\'engagement entier ; s\'il refuse ou ne répond pas à temps, tout est remboursé sur le portefeuille WinPlus du payeur.';
  }

  @override
  String tutoringEngTileTotal(Object amount, Object done, Object total) {
    return '$amount XAF · $done/$total séances effectuées';
  }

  @override
  String get tutoringEngTotalAdvance => 'Total payé d\'avance';

  @override
  String get tutoringEngValidateOnPhone =>
      'Valider le paiement sur le téléphone';

  @override
  String tutoringEngWalletMissing(Object amount) {
    return 'Solde insuffisant : il manque $amount XAF.';
  }

  @override
  String get tutoringEngWalletShort =>
      'Le solde ne couvre pas le total du mois. Choisir Mobile Money ou recharger le portefeuille.';

  @override
  String get tutoringEngWeeklySlots => 'Créneaux de chaque semaine';

  @override
  String tutoringEngWith(Object name) {
    return 'Avec $name';
  }

  @override
  String get tutoringEngagementsTitle => 'Engagements mensuels';

  @override
  String get tutoringEveryDay => 'tous les jours';

  @override
  String get tutoringFilterInPerson => 'Présentiel (vérifiés)';

  @override
  String get tutoringFilterNeutralPlace => 'Espace neutre';

  @override
  String get tutoringFilterStudentHome => 'À mon domicile';

  @override
  String get tutoringForMe => 'Pour moi';

  @override
  String get tutoringForStudentsTitle => 'Tutorat de mes élèves';

  @override
  String get tutoringForWhomGroupHelp =>
      'C\'est toi qui paies la séance du groupe (ton solde ou Mobile Money) et qui reçois un éventuel remboursement.';

  @override
  String tutoringForWhomInstitutionHelp(Object count) {
    return '$count élève(s) choisi(s). Payé par le portefeuille de l\'institution ou Mobile Money.';
  }

  @override
  String tutoringForWhomMaxGroup(Object count) {
    return 'Ce tuteur accepte au plus $count élèves par séance.';
  }

  @override
  String get tutoringForWhomNoChild =>
      'Aucun enfant lié à votre compte (le lien doit être accepté par l\'enfant).';

  @override
  String get tutoringForWhomNoGroup =>
      'Ce tuteur ne propose pas de séances de groupe : choisir un seul élève.';

  @override
  String tutoringForWhomNoStudent(Object name) {
    return 'Aucun élève actif rattaché à $name.';
  }

  @override
  String get tutoringForWhomParentHelp =>
      'Vous payez avec votre portefeuille parent ou Mobile Money ; vos enfants voient la séance dans leur espace.';

  @override
  String tutoringForWhomPendingConfirmation(Object count) {
    return '$count élève(s) rattaché(s) n\'apparaissent pas : ils doivent d\'abord confirmer leur rattachement à l\'institution depuis leur compte (Mon réseau).';
  }

  @override
  String get tutoringForWhomTitle => 'Pour qui ?';

  @override
  String get tutoringFrom => 'à partir de';

  @override
  String tutoringFromDuration(Object duration, Object percent) {
    return 'À partir de $duration : −$percent %';
  }

  @override
  String tutoringGroupDiscount(Object percent) {
    return 'Prix de groupe : −$percent % par élève';
  }

  @override
  String get tutoringGroupEachPays =>
      'Chaque élève paie le prix d\'une séance individuelle.';

  @override
  String tutoringGroupFlat(Object count) {
    return 'Prix fixe du groupe ($count élèves)';
  }

  @override
  String tutoringGroupFlatHint(Object percent, Object amount) {
    return '$percent % du prix individuel · ≈ $amount XAF par élève';
  }

  @override
  String tutoringGroupFlatSummary(Object percent) {
    return 'Prix fixe pour le groupe : $percent % du prix d\'une séance individuelle.';
  }

  @override
  String tutoringGroupFromSize(Object count, Object percent) {
    return 'À partir de $count élèves : −$percent % par élève';
  }

  @override
  String tutoringGroupName(Object name) {
    return 'Groupe : $name';
  }

  @override
  String tutoringGroupUpTo(Object count) {
    return 'Séances de groupe jusqu\'à $count élèves.';
  }

  @override
  String get tutoringInPersonPossible => 'Présentiel possible';

  @override
  String get tutoringInPersonVerified => 'Vérifié pour le présentiel';

  @override
  String get tutoringInstitutionWalletHelp =>
      'Partagé par tous les comptes de l\'institution : il se recharge par Mobile Money, paie les séances et reçoit les remboursements. Il ne se retire pas vers Mobile Money.';

  @override
  String get tutoringIntroVideo => 'Vidéo de présentation';

  @override
  String get tutoringLeaveReview => 'Laisser un avis';

  @override
  String get tutoringLevels => 'Niveaux';

  @override
  String tutoringLongSession(Object percent) {
    return 'Séance longue (−$percent %)';
  }

  @override
  String get tutoringMatAddExercise => 'Ajouter un exercice';

  @override
  String get tutoringMatAddPart => 'Ajouter une partie';

  @override
  String get tutoringMatAddQuestion => 'Ajouter une question';

  @override
  String tutoringMatAnswerLine(Object title, Object answer) {
    return '$title : $answer';
  }

  @override
  String get tutoringMatAnswersSent => 'Réponses envoyées à ton tuteur.';

  @override
  String get tutoringMatChanged => 'Modifié depuis le partage';

  @override
  String get tutoringMatCourse => 'Cours';

  @override
  String get tutoringMatDraftSaved => 'Brouillon enregistré.';

  @override
  String get tutoringMatEasy => 'Facile';

  @override
  String get tutoringMatEditTitle => 'Modifier le support';

  @override
  String tutoringMatExample(Object text) {
    return 'Exemple : $text';
  }

  @override
  String tutoringMatExerciseN(Object n) {
    return 'Exercice $n';
  }

  @override
  String get tutoringMatExercises => 'Exercices';

  @override
  String get tutoringMatExercisesSubmitted => 'Exercices rendus';

  @override
  String tutoringMatFieldAnswer(Object id) {
    return 'Réponse $id';
  }

  @override
  String get tutoringMatFieldContent => 'Contenu';

  @override
  String get tutoringMatFieldExample => 'Exemple (facultatif)';

  @override
  String get tutoringMatFieldExplanation => 'Explication';

  @override
  String get tutoringMatFieldHints => 'Indices (un par ligne)';

  @override
  String get tutoringMatFieldKeyPoints => 'Points clés (un par ligne)';

  @override
  String get tutoringMatFieldObjectives => 'Objectifs (un par ligne)';

  @override
  String get tutoringMatFieldPartTitle => 'Titre de la partie';

  @override
  String get tutoringMatFieldSolution =>
      'Corrigé (visible après la réponse de l\'élève)';

  @override
  String get tutoringMatFieldStatement => 'Énoncé';

  @override
  String get tutoringMatFieldTitle => 'Titre';

  @override
  String get tutoringMatGenerate => 'Générer avec WinAI';

  @override
  String get tutoringMatGenerateHelp =>
      'WinAI prépare un cours, un quiz et des exercices à partir des sujets de la séance. La génération est décomptée de votre usage WinAI ; rien n\'est envoyé aux élèves avant que vous partagiez.';

  @override
  String get tutoringMatGenerated =>
      'Support généré : relis-le avant de le partager.';

  @override
  String tutoringMatGroupPrefix(Object count) {
    return 'Groupe ($count élèves) : ';
  }

  @override
  String get tutoringMatHard => 'Difficile';

  @override
  String get tutoringMatHints => 'Indices';

  @override
  String get tutoringMatInstructionsHint =>
      'Consigne pour WinAI (facultatif) : « plus d\'exercices », « niveau plus simple »…';

  @override
  String get tutoringMatMedium => 'Moyen';

  @override
  String get tutoringMatNoAnswer => 'Aucune réponse pour l\'instant.';

  @override
  String get tutoringMatNotFound => 'Support introuvable.';

  @override
  String get tutoringMatNotShared =>
      'Le tuteur n\'a pas encore partagé de support pour cette séance.';

  @override
  String tutoringMatNotYet(Object names) {
    return 'Pas encore répondu : $names';
  }

  @override
  String get tutoringMatObjectives => 'Objectifs';

  @override
  String get tutoringMatOutdated => 'Réponses à une version précédente';

  @override
  String tutoringMatPart(Object n) {
    return 'Partie $n';
  }

  @override
  String tutoringMatQuizCount(Object count) {
    return 'Quiz ($count questions)';
  }

  @override
  String get tutoringMatReadOnly =>
      'Consultation seule : les élèves répondent au quiz et aux exercices dans leur compte.';

  @override
  String get tutoringMatRegenerate => 'Régénérer';

  @override
  String get tutoringMatRegenerateConfirm =>
      'Régénérer remplace votre brouillon actuel (la version partagée reste visible jusqu\'au prochain partage). Continuer ?';

  @override
  String get tutoringMatResults => 'Résultats';

  @override
  String get tutoringMatSaveDraft => 'Enregistrer le brouillon';

  @override
  String get tutoringMatShare => 'Partager avec les élèves';

  @override
  String get tutoringMatShareNew => 'Partager la nouvelle version';

  @override
  String get tutoringMatShared => 'Partagé';

  @override
  String get tutoringMatSharedToast =>
      'Support partagé avec les élèves et le payeur.';

  @override
  String tutoringMatSolution(Object solution) {
    return 'Corrigé : $solution';
  }

  @override
  String get tutoringMatStudentAnswers => 'Réponses des élèves';

  @override
  String get tutoringMatStudentPrefix => 'Élève : ';

  @override
  String get tutoringMatSubmit => 'Envoyer mes réponses';

  @override
  String get tutoringMatSummary => 'À retenir';

  @override
  String tutoringMatUnanswered(Object count) {
    return '$count question(s) sans réponse. Envoyer quand même ? Tu ne pourras plus modifier tes réponses.';
  }

  @override
  String tutoringMatYourAnswer(Object answer) {
    return 'Ta réponse : $answer';
  }

  @override
  String get tutoringMatYourAnswerHint => 'Ta réponse…';

  @override
  String get tutoringMaterial => 'Support de séance';

  @override
  String get tutoringMaterialFull => 'Support, quiz et exercices';

  @override
  String get tutoringMe => 'Moi';

  @override
  String get tutoringMode => 'Mode';

  @override
  String get tutoringModeAll => 'tous modes';

  @override
  String get tutoringModeInPerson => 'présentiel';

  @override
  String get tutoringModeNeutralPlace => 'Lieu neutre';

  @override
  String get tutoringModeOnlineLower => 'en ligne';

  @override
  String get tutoringModeStudentHome => 'À domicile';

  @override
  String get tutoringModeStudentHomeMine => 'À domicile (chez moi)';

  @override
  String get tutoringModeTutorHome => 'Chez le tuteur';

  @override
  String tutoringModifierLine(Object label, Object when, Object adjust) {
    return '$label ($when) : $adjust';
  }

  @override
  String get tutoringMomoHint => 'MTN MoMo ou Orange Money';

  @override
  String get tutoringMomoNumber => 'Numéro Mobile Money';

  @override
  String get tutoringMonthly => 'Au mois';

  @override
  String get tutoringMonthlyText =>
      'Mêmes créneaux chaque semaine pendant 4 semaines, payés d\'avance et versés au tuteur séance par séance.';

  @override
  String get tutoringMustAccept =>
      'Le tuteur doit accepter la demande. Une notification arrive dès sa réponse, et le remboursement est intégral sur le portefeuille WinPlus s\'il refuse ou ne répond pas à temps.';

  @override
  String tutoringMyRating(Object rating) {
    return 'Note donnée : $rating/5';
  }

  @override
  String get tutoringNoAssignment => 'Aucune attribution pour l\'instant.';

  @override
  String get tutoringNoModeConfigured =>
      'Ce tuteur n\'a pas encore configuré de mode de séance.';

  @override
  String get tutoringNoReviewsYet => 'Pas encore d\'avis';

  @override
  String get tutoringNoSlotAvailable =>
      'Aucun créneau disponible pour le moment.';

  @override
  String get tutoringNoSlotThatDay => 'Aucun créneau ce jour-là.';

  @override
  String get tutoringNotSpecified => 'Non renseigné';

  @override
  String get tutoringOnlineOnly => 'En ligne uniquement';

  @override
  String get tutoringPay => 'Payer';

  @override
  String tutoringPayAmount(Object amount) {
    return 'Payer $amount XAF';
  }

  @override
  String get tutoringPayMethod => 'Moyen de paiement';

  @override
  String get tutoringPayNow => 'Payer maintenant';

  @override
  String get tutoringPayWithBalance => 'Payer avec mon solde';

  @override
  String get tutoringPayWithInstitutionWallet =>
      'Payer avec le portefeuille de l\'institution';

  @override
  String get tutoringPayWithParentWallet =>
      'Payer avec mon portefeuille parent';

  @override
  String get tutoringPaymentNotConfirmed =>
      'Le paiement n\'a pas pu être confirmé.';

  @override
  String get tutoringPaymentReceivedAwaiting =>
      'Paiement reçu  en attente du tuteur';

  @override
  String get tutoringPaymentSlow =>
      'Le paiement met plus de temps que prévu. Vérification possible plus tard dans \"Mes séances\".';

  @override
  String get tutoringPerHour => '/ heure';

  @override
  String tutoringPerStudentLine(Object count, Object amount) {
    return '$count élèves × $amount XAF';
  }

  @override
  String tutoringPercent(Object value) {
    return '$value %';
  }

  @override
  String get tutoringPhoneHint =>
      'Numéro Cameroun sans indicatif pays (ex: 670000000).';

  @override
  String get tutoringPhoneInvalid => 'Numéro de téléphone invalide.';

  @override
  String get tutoringPolicyCardTitle => 'Politique d\'annulation de ce tuteur';

  @override
  String tutoringPolicyDispute(Object hours) {
    return 'Après la séance, $hours h pour la contester.';
  }

  @override
  String get tutoringPolicyFactDispute => 'pour contester une séance';

  @override
  String get tutoringPolicyFactFee =>
      'de frais Mobile Money en cas d\'annulation par le payeur';

  @override
  String get tutoringPolicyFactImmediate => 'Immédiat';

  @override
  String get tutoringPolicyFactRefund => 'remboursement au portefeuille';

  @override
  String tutoringPolicyFull(Object hours) {
    return 'Remboursement intégral pour une annulation au moins $hours h avant la séance.';
  }

  @override
  String get tutoringPolicyIntro =>
      'Les règles communes à toutes les séances de cours particuliers réservées sur WinPlus.';

  @override
  String get tutoringPolicyLoadError => 'Impossible de charger la politique.';

  @override
  String tutoringPolicyNone(Object hours) {
    return 'Aucun remboursement à moins de $hours h.';
  }

  @override
  String tutoringPolicyPartial(Object percent, Object min, Object max) {
    return '$percent % remboursés entre $min h et $max h avant.';
  }

  @override
  String get tutoringPolicyRead => 'Lire la politique de tutorat';

  @override
  String get tutoringPolicyTutorCancels =>
      'Si le tuteur annule, refuse ou ne répond pas : remboursement intégral.';

  @override
  String get tutoringPolicyUntilStart =>
      'Remboursement possible jusqu\'au début de la séance.';

  @override
  String tutoringPolicyVersion(Object date) {
    return 'Version du $date.';
  }

  @override
  String get tutoringPolicyWallet =>
      'Remboursements versés immédiatement sur le portefeuille WinPlus.';

  @override
  String tutoringPolicyWalletFee(Object fee) {
    return 'Remboursements versés immédiatement sur le portefeuille WinPlus. Pour une séance payée par Mobile Money puis annulée, $fee % de frais de l\'opérateur sont déduits ; aucun frais pour un paiement par solde.';
  }

  @override
  String get tutoringPrice => 'Prix';

  @override
  String get tutoringPriceUnavailable => 'Prix indisponible.';

  @override
  String get tutoringPrivateLessons => 'Cours particuliers';

  @override
  String get tutoringProfileLoadError => 'Impossible de charger ce profil.';

  @override
  String get tutoringProrata =>
      'Facturation au prorata des tranches de 30 min.';

  @override
  String get tutoringQuoteError => 'Impossible de calculer le prix.';

  @override
  String tutoringRateFrom(Object amount) {
    return 'dès $amount XAF/h';
  }

  @override
  String tutoringRateLine(Object subject, Object mode, Object rate) {
    return '$subject · $mode : $rate XAF / h';
  }

  @override
  String get tutoringRateNa => 'Tarif ND';

  @override
  String get tutoringRateNotGiven => 'Tarif non communiqué';

  @override
  String get tutoringRatesPackages => 'Tarifs & forfaits';

  @override
  String tutoringRatingReviews(Object rating, Object count) {
    return '$rating/5 ($count avis)';
  }

  @override
  String get tutoringReasonOptional => 'Motif (facultatif)';

  @override
  String tutoringRechargeAmount(Object amount) {
    return 'Montant (minimum $amount FCFA)';
  }

  @override
  String get tutoringRechargeConfirmOnPhone =>
      'Confirmez le paiement sur votre téléphone ; le solde s\'actualise dès la confirmation.';

  @override
  String get tutoringRechargeConfirmed =>
      'Recharge confirmée : le solde de l\'institution est à jour.';

  @override
  String get tutoringRechargeFailed =>
      'La recharge n\'a pas abouti : aucun montant n\'a été débité.';

  @override
  String get tutoringRechargePending =>
      'Recharge en attente de confirmation sur le téléphone…';

  @override
  String get tutoringRechargePhone => 'Numéro (6XXXXXXXX)';

  @override
  String get tutoringRechargeStartError =>
      'La recharge n\'a pas pu être lancée.';

  @override
  String get tutoringRechargeStillPending =>
      'Recharge toujours en attente : tirez vers le bas pour actualiser le solde plus tard.';

  @override
  String get tutoringRechargeTitle => 'Recharger le portefeuille';

  @override
  String tutoringReference(Object ref) {
    return 'Réf. : $ref';
  }

  @override
  String get tutoringReportChooseReason => 'Choisir un motif.';

  @override
  String get tutoringReportDescribe =>
      'Décrire ce qui s\'est passé (10 caractères au moins).';

  @override
  String get tutoringReportDescriptionOptional => 'Description (facultative)';

  @override
  String get tutoringReportIntro =>
      'Le signalement est transmis à l\'équipe WinPlus, qui l\'examine. Le tuteur ne voit pas qui l\'a signalé. Pour un remboursement, utiliser plutôt « Contester la séance ».';

  @override
  String tutoringReportName(Object name) {
    return 'Signaler $name';
  }

  @override
  String get tutoringReportPlaceholder =>
      'Ce qui s\'est passé, quand, comment.';

  @override
  String get tutoringReportProblem => 'Signaler un problème';

  @override
  String get tutoringReportProblemHint =>
      'Décrire le problème rencontré pendant cette séance.';

  @override
  String get tutoringReportProblemPlaceholder =>
      'Ex : le tuteur ne s\'est pas présenté…';

  @override
  String get tutoringReportReason => 'Motif';

  @override
  String get tutoringReportSentTeam =>
      'Signalement du tuteur envoyé à l\'équipe WinPlus.';

  @override
  String get tutoringReportSubmit => 'Envoyer le signalement';

  @override
  String get tutoringReportTutor => 'Signaler le tuteur';

  @override
  String get tutoringReviewChooseRating => 'Choisir une note avant d\'envoyer.';

  @override
  String get tutoringReviewCommentHint =>
      'Commentaire (optionnel, 300 caractères max)';

  @override
  String get tutoringReviewSubmit => 'Envoyer mon avis';

  @override
  String get tutoringReviewThanks => 'Merci pour cet avis !';

  @override
  String get tutoringSearchEmpty => 'Aucun tuteur trouvé pour ces critères.';

  @override
  String get tutoringSearchLoadError => 'Impossible de charger les tuteurs.';

  @override
  String get tutoringSearchStudent => 'Rechercher un élève';

  @override
  String get tutoringSearchTopicsHint =>
      'Sujets à travailler (ex. dérivées, dissertation)';

  @override
  String get tutoringSending => 'Envoi en cours…';

  @override
  String get tutoringSession => 'Séance';

  @override
  String get tutoringSessionConfirmed => 'Séance confirmée !';

  @override
  String get tutoringSessionMode => 'Mode de séance';

  @override
  String get tutoringShortfallInstitution =>
      'Choisissez Mobile Money ou rechargez le portefeuille de l\'institution (écran Tutorat).';

  @override
  String get tutoringShortfallMine => 'Choisis Mobile Money.';

  @override
  String get tutoringShortfallParent =>
      'Choisissez Mobile Money ou rechargez votre portefeuille parent.';

  @override
  String get tutoringSlotGone => 'Ce créneau n\'est plus disponible.';

  @override
  String get tutoringSoloPrice => 'Prix pour un élève';

  @override
  String get tutoringStatusCancelled => 'Annulée';

  @override
  String get tutoringStatusCompleted => 'Effectuée';

  @override
  String get tutoringStatusConfirmed => 'Confirmée';

  @override
  String get tutoringStatusDisputed => 'Contestée';

  @override
  String get tutoringStatusExpired => 'Expirée';

  @override
  String get tutoringStatusPendingPayment => 'Paiement en cours';

  @override
  String get tutoringStatusPendingTutor => 'En attente du tuteur';

  @override
  String get tutoringStatusRejected => 'Refusée';

  @override
  String get tutoringStepChooseSlot => 'Choisir un créneau';

  @override
  String get tutoringStepPayment => 'Paiement';

  @override
  String get tutoringStepRecap => 'Récapitulatif';

  @override
  String get tutoringStepSlot => 'Créneau';

  @override
  String get tutoringStillWaiting => 'Toujours en attente';

  @override
  String tutoringStudentFallback(Object id) {
    return 'Élève #$id';
  }

  @override
  String tutoringStudentsCountPrefix(Object count) {
    return '$count élève(s) : ';
  }

  @override
  String tutoringStudentsN(Object count) {
    return 'Élèves ($count)';
  }

  @override
  String get tutoringSubjectEconomics => 'Économie';

  @override
  String get tutoringSubjects => 'Matières';

  @override
  String get tutoringSubjectsLevels => 'Matières & niveaux';

  @override
  String get tutoringSubtotal => 'Sous-total';

  @override
  String get tutoringTheTutor => 'le tuteur';

  @override
  String get tutoringTime => 'Heure';

  @override
  String get tutoringTopUp => 'Recharger';

  @override
  String get tutoringTopics => 'Sujets';

  @override
  String get tutoringTopicsHelp =>
      'Le tuteur les verra dans la demande pour préparer la séance.';

  @override
  String get tutoringTopicsOptional => 'Sujets à travailler (facultatif)';

  @override
  String get tutoringTopicsPlaceholder => 'Ex. équations du second degré';

  @override
  String get tutoringTotal => 'Total';

  @override
  String get tutoringTotalGroup => 'Total (groupe)';

  @override
  String get tutoringTrialFree => 'Séance d\'essai gratuite';

  @override
  String tutoringTrialPrice(Object amount) {
    return 'Séance d\'essai : $amount XAF';
  }

  @override
  String get tutoringTutor => 'Tuteur';

  @override
  String get tutoringTutoring => 'Tutorat';

  @override
  String get tutoringUnavailable => 'Indisponible';

  @override
  String get tutoringUnavailableParen => '(indisponible)';

  @override
  String get tutoringUnavailableShort => '(indisp.)';

  @override
  String get tutoringViewMySession => 'Voir ma séance';

  @override
  String get tutoringWaitingConfirmation => 'En attente de confirmation…';

  @override
  String get tutoringWaitingUssd =>
      'Valider le paiement via le message USSD envoyé sur le téléphone.';

  @override
  String tutoringWalletAvailable(Object amount) {
    return 'Disponible : $amount XAF';
  }

  @override
  String get tutoringWalletInstitution => 'Portefeuille de l\'institution';

  @override
  String get tutoringWalletLoading => 'Lecture du solde…';

  @override
  String get tutoringWalletMine => 'Mon solde WinPlus';

  @override
  String get tutoringWalletMineGroup =>
      'Mon solde WinPlus (je paie pour le groupe)';

  @override
  String tutoringWalletMissing(Object amount, Object hint) {
    return 'Solde insuffisant : il manque $amount XAF. $hint';
  }

  @override
  String get tutoringWalletOk =>
      'Paiement immédiat et sans frais. La demande part tout de suite au tuteur.';

  @override
  String get tutoringWalletParent => 'Mon portefeuille parent';

  @override
  String get tutoringWalletUnavailable => 'Solde indisponible';

  @override
  String get tutoringWinplusBalance => 'solde WinPlus';

  @override
  String tutoringWithName(Object name) {
    return 'avec $name';
  }

  @override
  String get tutoringYourInstitution => 'votre institution';

  @override
  String get tutoringYourTutor => 'le tuteur';

  @override
  String get welcomeTagline => 'Ta réussite, notre mission';

  @override
  String get widgetKbOff =>
      ' · désactivée. L\'activer cherche dans les cours et les fichiers, mais consomme plus de tokens.';

  @override
  String get widgetKbOn =>
      ' · activée : chaque message consomme nettement plus de tokens.';

  @override
  String get widgetKbTitle => 'Base de connaissance';

  @override
  String get widgetMemDeleteFailed => 'Suppression échouée.';

  @override
  String get widgetMemDifficulty => 'Difficulté';

  @override
  String get widgetMemEmpty =>
      'WinAI n\'a pas encore mémorisé d\'informations. Continuer à interagir !';

  @override
  String get widgetMemExam => 'Examen';

  @override
  String get widgetMemLoadError => 'Impossible de charger les mémoires.';

  @override
  String get widgetMemMastered => 'Maîtrisé';

  @override
  String get widgetMemMemory => 'Mémoire';

  @override
  String get widgetMemMotivation => 'Motivation';

  @override
  String get widgetMemPreference => 'Préférence';

  @override
  String get widgetMemRefresh => 'Actualiser';

  @override
  String get widgetMemSubtitle => 'Ce que WinAI a retenu';

  @override
  String widgetOfflineBanner(Object when) {
    return 'Hors ligne  dernière mise à jour : $when';
  }

  @override
  String get widgetOfflineUnknown => 'inconnue';

  @override
  String get wrongCredentials => 'Email ou mot de passe incorrect.';

  @override
  String get instMonthlyReportTitle => 'Rapport mensuel par e-mail';

  @override
  String get instMonthlyReportSub => 'Reçu par e-mail le 1er de chaque mois';

  @override
  String get instMonthlyReportMeta =>
      'Chiffres du mois, devoirs, annonces, bulletins, élèves à relancer et plan d\'action WinAI.';

  @override
  String get instMonthlyReportSendNow => 'Recevoir maintenant';

  @override
  String get instMonthlyReportSending => 'Envoi…';

  @override
  String get instMonthlyReportSent =>
      'Envoyé : vérifiez votre boîte de réception (et les indésirables).';

  @override
  String get instMonthlyReportError =>
      'L\'envoi a échoué. Réessayez dans un instant.';

  @override
  String get instMonthlyReportNoEmail => 'Aucune adresse e-mail sur ce compte.';

  @override
  String get studentPdfLoadError => 'Le document n\'a pas pu être chargé.';

  @override
  String get studentPlayerTapToOpen => 'Appuie pour ouvrir le document';

  @override
  String get studentPlayerOpenWithApp =>
      'Touche pour l\'ouvrir avec une application du téléphone.';

  @override
  String get mobileHomeForYou => 'Pour toi';

  @override
  String get mobileHomeFilters => 'Filtres';

  @override
  String get mobileHomeSeeAll => 'Tout voir';

  @override
  String get mobileHomeQuick => 'Accès rapide';

  @override
  String get mobileHomeAllShortcuts => 'Tous les raccourcis';

  @override
  String get mobileHomeStatsDetail => 'Voir le détail';

  @override
  String get mobileHomeStatsTitle => 'Mes statistiques';

  @override
  String get mobileHomeClose => 'Fermer';

  @override
  String get mobileHomeEyebrow => 'À faire maintenant';

  @override
  String mobileHomeSlide(int n, int total) {
    return 'Carte $n sur $total';
  }

  @override
  String get mobileHomeSearchPaper => 'Rechercher une épreuve…';

  @override
  String get mobileHomeSearchStudent => 'Rechercher un élève…';

  @override
  String get mobileHomeStudentTitle => 'Ta séance du jour';

  @override
  String get mobileHomeStudentMeta => '20 minutes sur tes points faibles.';

  @override
  String get mobileHomeStudentCta => 'Commencer';

  @override
  String get mobileHomeResumeTag => 'En cours';

  @override
  String get mobileHomeResumeTitle => 'Reprends là où tu en étais';

  @override
  String get mobileHomeResumeMeta => 'Tes épreuves et quiz commencés.';

  @override
  String get mobileHomeResumeCta => 'Reprendre';

  @override
  String get mobileHomeCoachTag => 'Coach d\'examen';

  @override
  String get mobileHomeCoachTitle => 'Ton plan jusqu\'au jour J';

  @override
  String get mobileHomeCoachMeta => 'Ton examen, ta date : on organise tout.';

  @override
  String get mobileHomeCoachCta => 'Créer';

  @override
  String get mobileHomePapersTag => 'Nouveau';

  @override
  String get mobileHomePapersTitle => 'Épreuves et corrigés';

  @override
  String get mobileHomePapersMeta => 'BEPC, Probatoire, Bac, concours.';

  @override
  String get mobileHomePapersCta => 'Voir';

  @override
  String get mobileHomeQuiz => 'Quiz';

  @override
  String get mobileHomePapers => 'Épreuves';

  @override
  String get mobileHomeRevisions => 'Révisions';

  @override
  String get mobileHomeGroups => 'Groupes';

  @override
  String get mobileHomeLinkTitle => 'Liez le compte de votre enfant';

  @override
  String get mobileHomeLinkMeta =>
      'Vous suivez ensuite ses révisions et ses résultats.';

  @override
  String get mobileHomeAddChild => 'Ajouter';

  @override
  String mobileHomeFollowTitle(String name) {
    return 'Où en est $name cette semaine';
  }

  @override
  String get mobileHomeFollowMeta =>
      'Régularité, résultats, points à travailler.';

  @override
  String get mobileHomeFollowCta => 'Voir';

  @override
  String get mobileHomeYourChild => 'votre enfant';

  @override
  String get mobileHomeTutorTag => 'Cours particuliers';

  @override
  String get mobileHomeTutorTitle => 'Un répétiteur près de chez vous';

  @override
  String get mobileHomeTutorMeta => 'Profils vérifiés, à domicile ou en ligne.';

  @override
  String get mobileHomeTutorCta => 'Trouver';

  @override
  String get mobileHomeSheetTag => 'WinAI';

  @override
  String get mobileHomeSheetTitle => 'Une fiche de révision sur mesure';

  @override
  String get mobileHomeSheetMeta => 'Sur la matière où votre enfant bloque.';

  @override
  String get mobileHomeSheetCta => 'Créer';

  @override
  String get mobileHomeSheetPrompt =>
      'Prépare une fiche de révision sur la matière où mon enfant a le plus de difficultés.';

  @override
  String get mobileHomeSuivi => 'Suivi';

  @override
  String get mobileHomeMessages => 'Messages';

  @override
  String get mobileHomeAdvice => 'Conseils';

  @override
  String get mobileHomeSubscription => 'Abonnement';

  @override
  String get mobileHomeBuy => 'Acheter';

  @override
  String get mobileHomeAdviceCount => 'Conseils WinAI';

  @override
  String get mobileHomeChildrenAvg => 'Moyenne des enfants';

  @override
  String mobileHomeCorrectTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count copies à corriger',
      one: '$count copie à corriger',
    );
    return '$_temp0';
  }

  @override
  String get mobileHomeCorrectMeta => 'Vos élèves attendent leur note.';

  @override
  String get mobileHomeCorrectCta => 'Corriger';

  @override
  String get mobileHomePublishTitle => 'Partagez un nouveau contenu';

  @override
  String get mobileHomePublishMeta => 'Vos élèves le retrouvent tout de suite.';

  @override
  String get mobileHomePublishCta => 'Publier';

  @override
  String get mobileHomeTeachTutorTag => 'Revenus en plus';

  @override
  String get mobileHomeTeachTutorTitle => 'Activez le mode répétiteur';

  @override
  String get mobileHomeTeachTutorMeta => 'Proposez des cours particuliers.';

  @override
  String get mobileHomeTeachTutorCta => 'Activer';

  @override
  String get mobileHomeCoursesTag => 'Formations';

  @override
  String get mobileHomeCoursesTitle => 'Créez une formation complète';

  @override
  String get mobileHomeCoursesMeta => 'Modules, quiz et examen final.';

  @override
  String get mobileHomeCoursesCta => 'Ouvrir';

  @override
  String get mobileHomeClasses => 'Classes';

  @override
  String get mobileHomeCorrections => 'Corrections';

  @override
  String get mobileHomeSessions => 'Séances';

  @override
  String get mobileHomeRevenue => 'Revenus';

  @override
  String get mobileHomeShare => 'Votre part';

  @override
  String get mobileHomeInstTitle => 'Élèves à accompagner';

  @override
  String get mobileHomeInstMeta =>
      'Régularité ou résultats en baisse, classe par classe.';

  @override
  String get mobileHomeInstCta => 'Voir';

  @override
  String get mobileHomeReportTag => 'Rapport';

  @override
  String get mobileHomeReportTitle => 'Le bilan de l\'établissement';

  @override
  String get mobileHomeReportMeta => 'Un PDF prêt à partager.';

  @override
  String get mobileHomeReportCta => 'Exporter';

  @override
  String get mobileHomePlanTag => 'WinAI';

  @override
  String get mobileHomePlanTitle => 'Un plan d\'action pour vos classes';

  @override
  String get mobileHomePlanMeta => 'Des pistes concrètes, classe par classe.';

  @override
  String get mobileHomePlanCta => 'Créer';

  @override
  String get mobileHomeDirectory => 'Annuaire';

  @override
  String get mobileHomeAnalytics => 'Analyses';

  @override
  String get mobileHomeLicense => 'Licence';

  @override
  String get mobileHomeStatStudy => 'Temps d\'étude';

  @override
  String get mobileHomeStatQuiz => 'Quiz cette semaine';

  @override
  String get mobileHomeStatStreak => 'Série en cours';

  @override
  String get mobileHomeStatChildren => 'Enfants suivis';

  @override
  String get mobileHomeStatCredits => 'Crédits disponibles';

  @override
  String get mobileHomeStatActive => 'Élèves actifs';

  @override
  String get mobileHomeThisWeek => 'Cette semaine';

  @override
  String mobileHomeDays(int n) {
    return '$n j';
  }

  @override
  String mobileHomeAtRiskMeta(int n) {
    return '$n élèves à suivre de près, classe par classe.';
  }

  @override
  String mobileCatalogCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contenus',
      one: '1 contenu',
      zero: 'Aucun contenu',
    );
    return '$_temp0';
  }

  @override
  String get mobileCatalogCart => 'Panier';

  @override
  String get notifChannelName => 'Notifications WinPlus';

  @override
  String get notifChannelDesc =>
      'Messages, corrections, rappels et alertes du compte.';

  @override
  String get notifServiceChannelName => 'Écoute des notifications';

  @override
  String get notifServiceChannelDesc =>
      'Notification discrète tant que WinPlus reste à l’écoute.';

  @override
  String get notifServiceTitle => 'WinPlus reste à l’écoute';

  @override
  String get notifServiceText =>
      'Les notifications arrivent à l’instant. Désactivable dans le profil.';

  @override
  String get notifInstantTitle => 'Notifications instantanées';

  @override
  String get notifInstantHint =>
      'Une notification discrète reste affichée pour recevoir les alertes à l’instant, même application fermée. Désactivées, WinPlus vérifie environ toutes les 15 minutes.';

  @override
  String get notifPermissionDenied =>
      'Notifications refusées : les autoriser dans les réglages du téléphone pour les recevoir.';

  @override
  String get offlineStripOffline => 'Hors ligne';

  @override
  String get offlineStripServerDown => 'Serveur injoignable';

  @override
  String offlineStripDataOf(String when) {
    return 'données du $when';
  }

  @override
  String offlineStripPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count actions en attente d’envoi',
      one: '1 action en attente d’envoi',
    );
    return '$_temp0';
  }

  @override
  String get walletErrOffline =>
      'Connexion impossible. Vérifiez votre réseau et réessayez.';

  @override
  String get walletErrSession => 'Votre session a expiré. Reconnectez-vous.';

  @override
  String get walletErrUnverified =>
      'Action non autorisée : vérifiez votre adresse e-mail pour effectuer un retrait.';

  @override
  String get walletErrSummary => 'Impossible de charger votre solde.';

  @override
  String get walletErrHistory => 'Impossible de charger l\'historique.';

  @override
  String get walletErrActive => 'Impossible de vérifier le retrait en cours.';

  @override
  String get walletErrWithdrawalStatus =>
      'Impossible de lire le statut du retrait.';

  @override
  String get walletErrWithdrawal => 'Le retrait n\'a pas pu être enregistré.';

  @override
  String get walletErrRecharge => 'La recharge n\'a pas pu être lancée.';

  @override
  String get walletErrPaymentStatus =>
      'Impossible de lire le statut du paiement.';

  @override
  String get walletSrcAll => 'Tout';

  @override
  String get walletSrcSales => 'Ventes';

  @override
  String get walletSrcTutoring => 'Cours particuliers';

  @override
  String get walletSrcAffiliation => 'Affiliation';

  @override
  String get walletSrcRecharge => 'Recharges';

  @override
  String get walletSrcAdmin => 'Crédits admin';

  @override
  String get walletSrcPurchases => 'Achats';

  @override
  String get walletSrcWithdrawals => 'Retraits';

  @override
  String get walletSessionExpired => 'Session expirée';

  @override
  String get walletUnavailable => 'Solde indisponible';

  @override
  String get walletSignInAgain => 'Se reconnecter';

  @override
  String get walletAvailableCaps => 'SOLDE DISPONIBLE';

  @override
  String walletPending(String amount) {
    return 'En attente : $amount';
  }

  @override
  String walletEngaged(String amount) {
    return 'Engagé (retrait en cours) : $amount';
  }

  @override
  String walletMinWithdrawal(String amount) {
    return 'Retrait minimum $amount, sans frais';
  }

  @override
  String get walletAnomaly => 'Anomalie de solde signalée au support WinPlus.';

  @override
  String get walletWithdraw => 'Retirer';

  @override
  String get walletRecharge => 'Recharger';

  @override
  String get walletEmpty =>
      'Votre portefeuille est vide pour l\'instant. Vos ventes, vos séances de cours particulier, vos commissions et vos recharges l\'alimenteront.';

  @override
  String walletTutoringShare(String plan) {
    return 'Cours particuliers$plan';
  }

  @override
  String walletPlanSuffix(String name) {
    return ' · plan $name';
  }

  @override
  String walletShareSplit(String teacher, String platform) {
    return '$teacher % pour vous · $platform % WinPlus';
  }

  @override
  String get walletHistory => 'Historique';

  @override
  String get walletRevenueByContent => 'Revenus par contenu';

  @override
  String walletSalesCount(String count) {
    return '$count ventes';
  }

  @override
  String get walletNoEntries => 'Aucune opération pour l\'instant.';

  @override
  String get walletNoEntriesSource => 'Aucune opération pour cette source.';

  @override
  String get walletLoading => 'Chargement…';

  @override
  String walletSeeMore(String count) {
    return 'Voir plus ($count)';
  }

  @override
  String get walletStatusPending => ' · en attente';

  @override
  String get walletStatusReversed => ' · annulée';

  @override
  String get walletPaidOut => 'Versé';

  @override
  String get walletWithdrawalDone => 'Retrait effectué';

  @override
  String get walletWithdrawalFailed => 'Retrait non abouti';

  @override
  String get walletWithdrawalInProgress => 'Transfert en cours…';

  @override
  String walletWithdrawalDoneDetail(
    String amount,
    String operator,
    String phone,
    String date,
  ) {
    return '$amount envoyés vers $operator $phone$date.';
  }

  @override
  String walletOnDate(String date) {
    return ' le $date';
  }

  @override
  String get walletTransferFailed => 'Le transfert a échoué.';

  @override
  String walletWithdrawalFailedDetail(String reason, String amount) {
    return '$reason Les $amount ont été remis sur votre solde.';
  }

  @override
  String walletWithdrawalProgressDetail(
    String amount,
    String operator,
    String phone,
  ) {
    return '$amount vers $operator $phone. L\'opération se poursuit même si vous quittez l\'application ; vous serez notifié de son issue.';
  }

  @override
  String get walletClose => 'Fermer';

  @override
  String get walletInvalidPhone =>
      'Numéro Mobile Money invalide : 9 chiffres (ex. 6XXXXXXXX).';

  @override
  String get walletPhonesMismatch =>
      'Les deux numéros saisis ne correspondent pas.';

  @override
  String walletMinWithdrawalError(String amount) {
    return 'Le montant minimum de retrait est de $amount.';
  }

  @override
  String walletInsufficient(String amount) {
    return 'Solde insuffisant : $amount disponibles.';
  }

  @override
  String get walletConfirmWithdrawal => 'Confirmer le retrait';

  @override
  String get walletWithdrawFunds => 'Retirer des fonds';

  @override
  String walletWithdrawIntro(String min, String available) {
    return 'Minimum $min, aucun frais, pas de plafond. Disponible : $available.';
  }

  @override
  String get walletPhoneLabel => 'Numéro Mobile Money';

  @override
  String get walletPhoneConfirm => 'Confirmez le numéro';

  @override
  String get walletAmountLabel => 'Montant (FCFA)';

  @override
  String walletWithdrawAll(String amount) {
    return 'Tout retirer ($amount)';
  }

  @override
  String get walletAmountReceived => 'Montant reçu';

  @override
  String get walletFees => 'Frais';

  @override
  String get walletNoFees => 'Aucun';

  @override
  String get walletOperator => 'Opérateur';

  @override
  String get walletNumber => 'Numéro';

  @override
  String get walletReservedNotice =>
      'Le montant est réservé sur votre solde dès la validation, puis envoyé automatiquement.';

  @override
  String get walletEdit => 'Modifier';

  @override
  String get walletCancel => 'Annuler';

  @override
  String walletWithdrawAmount(String amount) {
    return 'Retirer $amount';
  }

  @override
  String get walletContinue => 'Continuer';

  @override
  String walletMinRechargeError(String amount) {
    return 'Le montant minimum de recharge est de $amount.';
  }

  @override
  String get walletPaymentRefused =>
      'Paiement refusé ou expiré. Aucun montant n\'a été crédité.';

  @override
  String get walletTimeout =>
      'Délai dépassé. Si vous avez confirmé sur votre téléphone, le montant apparaîtra dès confirmation.';

  @override
  String get walletConfirmOnPhone =>
      'Confirmez le paiement sur votre téléphone…';

  @override
  String get walletRechargeDone => 'Recharge confirmée';

  @override
  String get walletRechargeFailed => 'Recharge non aboutie';

  @override
  String walletVia(String amount, String operator) {
    return '$amount via $operator';
  }

  @override
  String get walletDone => 'Terminé';

  @override
  String get walletRechargeTitle => 'Recharger mon portefeuille';

  @override
  String walletRechargeIntro(String amount) {
    return 'Le montant est crédité dès la confirmation du paiement Mobile Money. Minimum $amount.';
  }

  @override
  String get walletRetry => 'Réessayer';

  @override
  String get pendingTitle => 'En attente d’envoi';

  @override
  String get pendingEmpty => 'Rien en attente : tout est envoyé.';

  @override
  String get pendingIntro =>
      'Ces actions ont été faites sans réseau. Elles partent seules au retour de la connexion, une seule fois.';

  @override
  String get pendingWaiting => 'En attente du réseau';

  @override
  String get pendingFailed => 'Non envoyée';

  @override
  String get pendingRetry => 'Réessayer';

  @override
  String get pendingDelete => 'Supprimer';

  @override
  String get pendingQueuedSnack =>
      'Hors ligne : ce sera envoyé dès le retour du réseau.';

  @override
  String get pendingLabelQuiz => 'Réponses à un quiz';

  @override
  String get pendingLabelMessage => 'Message';

  @override
  String get pendingLabelFavoriteAdd => 'Ajout aux favoris';

  @override
  String get pendingLabelFavoriteRemove => 'Retrait des favoris';

  @override
  String get pendingLabelGoalAccept => 'Objectif accepté';

  @override
  String get pendingLabelGoalRefuse => 'Objectif refusé';

  @override
  String get pendingLabelNotificationRead => 'Notification lue';

  @override
  String get pendingLabelAlertRead => 'Conseil WinAI lu';

  @override
  String get pendingLabelConversationRead => 'Conversation lue';

  @override
  String get pendingLabelForumReply => 'Réponse au forum';

  @override
  String get pendingLabelOther => 'Action';

  @override
  String get studentProfileThisDevice => 'Ce téléphone';

  @override
  String get parentSubjectFallback => 'Matière';

  @override
  String get parentCoveredSaveError => 'Le choix n\'a pas pu être enregistré.';

  @override
  String get teacherPricingEveningDefault => 'Soir';

  @override
  String studentTabsAnalyseFile(String name) {
    return 'Analyse ce fichier : $name';
  }

  @override
  String get biometricReason => 'Déverrouiller WinPlus';

  @override
  String get biometricLockedTitle => 'WinPlus est verrouillé';

  @override
  String get biometricLockedHint =>
      'Utiliser l\'empreinte pour ouvrir l\'espace.';

  @override
  String get biometricUnlock => 'Déverrouiller';

  @override
  String get biometricOfferTitle => 'Déverrouiller avec l\'empreinte ?';

  @override
  String get biometricOfferBody =>
      'WinPlus s\'ouvrira avec l\'empreinte, sans code de vérification par e-mail. Modifiable plus tard depuis l\'avatar.';

  @override
  String get biometricOfferYes => 'Activer';

  @override
  String get biometricOfferNo => 'Plus tard';

  @override
  String get biometricToggleTitle => 'Déverrouillage par empreinte';

  @override
  String get biometricToggleHint =>
      'Demandé à chaque ouverture de l’application.';

  @override
  String studentReportsBest(String subject) {
    return 'Meilleure matière : $subject';
  }

  @override
  String studentReportsWeakest(String subject) {
    return 'À travailler : $subject';
  }

  @override
  String get studentReportsStudyHours => 'Heures d’étude';

  @override
  String get studentReportsDownloads => 'Téléchargements';

  @override
  String get studentReportsNoData =>
      'Aucun quiz terminé sur cette période. Tes résultats apparaîtront ici dès ton premier quiz.';

  @override
  String get studentReportsLoadError => 'Le rapport n’a pas pu être chargé.';

  @override
  String get instGroupNoStudents =>
      'Aucun élève inscrit dans l’établissement pour le moment. Vous pourrez en ajouter au groupe plus tard.';

  @override
  String get instGroupStudentsLoadError =>
      'La liste des élèves n’a pas pu être chargée.';

  @override
  String teacherSessionsDay(String weekday, String date) {
    return '$weekday $date';
  }

  @override
  String get teacherSessionsEmpty =>
      'Aucune séance prévue dans les 14 prochains jours.';

  @override
  String get teacherSessionsLoadError =>
      'Les séances n’ont pas pu être chargées.';

  @override
  String get teacherSessionsJoin => 'Rejoindre';

  @override
  String teacherSessionsEnrolled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inscrits',
      one: '1 inscrit',
      zero: 'Aucun inscrit',
    );
    return '$_temp0';
  }

  @override
  String get teacherSessionsCancelled => 'Annulée';

  @override
  String get shellTabMore => 'Plus';

  @override
  String get settingsEmailNotif => 'Notifications par e-mail';

  @override
  String get settingsEmailNotifDesc =>
      'Les mises à jour importantes par e-mail';

  @override
  String get settingsPushNotif => 'Notifications de l’application';

  @override
  String get settingsPushNotifDesc => 'Alertes en temps réel sur ce téléphone';

  @override
  String get settingsCommunity => 'Communauté et cours';

  @override
  String get settingsCommunityDesc => 'Activité dans tes cours et forums';

  @override
  String get settingsPromotions => 'Promotions';

  @override
  String get settingsPromotionsDesc => 'Offres spéciales et réductions';

  @override
  String get settingsNewsletter => 'Newsletter';

  @override
  String get settingsNewsletterDesc => 'Actualités et conseils WinPlus';

  @override
  String get settingsReminders => 'Rappels d’apprentissage';

  @override
  String get settingsRemindersDesc => 'Rappels pour tes sessions de révision';

  @override
  String get settingsProfileVisible => 'Profil visible';

  @override
  String get settingsProfileVisibleDesc =>
      'Ton profil est visible par les autres membres';

  @override
  String get settingsProgressPublic => 'Progression publique';

  @override
  String get settingsProgressPublicDesc =>
      'Afficher tes progrès sur ton profil public';

  @override
  String get settingsAllowMessages => 'Messages privés';

  @override
  String get settingsAllowMessagesDesc =>
      'Autoriser les autres membres à t’écrire';

  @override
  String get settingsAllowFriends => 'Demandes d’amis';

  @override
  String get settingsAllowFriendsDesc => 'Autoriser les demandes de connexion';

  @override
  String get settingsAutoSave =>
      'Les modifications sont enregistrées automatiquement.';

  @override
  String get settingsLoadError => 'Impossible de charger les paramètres.';

  @override
  String get settingsSaveError => 'Le réglage n’a pas pu être enregistré.';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get commonLoadError =>
      'Chargement impossible. Vérifier la connexion, puis réessayer.';

  @override
  String get visioTitle => 'Cours en direct';

  @override
  String get visioPreparing => 'Préparation de la salle…';

  @override
  String get visioHost => 'Vous animez';

  @override
  String get visioJoin => 'Rejoindre la visio';

  @override
  String get visioStart => 'Démarrer la visio';

  @override
  String get visioReopen => 'Rouvrir la salle';

  @override
  String get visioOpenedHint =>
      'La salle s’est ouverte. Revenir ici pour la rouvrir après l’avoir quittée.';

  @override
  String visioNotYet(String date, String time) {
    return 'La salle ouvre le $date à $time.';
  }

  @override
  String get visioNotYetHint =>
      'Garder cet écran ouvert : l’entrée se fera automatiquement à l’ouverture.';

  @override
  String get visioEnded => 'Cette séance est terminée.';

  @override
  String get visioNotFound =>
      'Cette séance n’existe pas ou aucune inscription n’y correspond.';

  @override
  String get visioUnavailable =>
      'La visio est momentanément indisponible. Réessayer dans quelques instants.';

  @override
  String get visioError => 'Impossible d’ouvrir la salle pour le moment.';

  @override
  String get visioLeave => 'Quitter';

  @override
  String get studentGroupsCodeCopied => 'Code du groupe copié.';

  @override
  String get studentProfilePhotoUpdated => 'Photo de profil mise à jour.';

  @override
  String get studentProfilePhotoError =>
      'Impossible d\'envoyer la photo. Choisis une image JPG ou PNG de moins de 5 Mo puis réessaie.';

  @override
  String get liveTitle => 'Cours en direct';

  @override
  String get liveSectionOpen => 'En ce moment';

  @override
  String get liveSectionUpcoming => 'À venir';

  @override
  String get liveSectionEnded => 'Terminés';

  @override
  String get liveEmpty => 'Aucun cours en direct pour l’instant.';

  @override
  String get liveEmptyHint =>
      'Tes séances en direct et tes tutorats en ligne apparaîtront ici.';

  @override
  String liveWith(String name) {
    return 'Avec $name';
  }

  @override
  String liveForChild(String name) {
    return 'Pour $name';
  }

  @override
  String get liveChildReadOnly =>
      'Seul votre enfant peut entrer dans la salle.';

  @override
  String get livePendingPayment => 'Paiement en attente';

  @override
  String get liveStateOpen => 'Salle ouverte';

  @override
  String get liveStateUpcoming => 'À venir';

  @override
  String get liveStateEnded => 'Terminé';

  @override
  String liveRecordingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count enregistrements',
      one: '1 enregistrement',
    );
    return '$_temp0';
  }

  @override
  String get liveRecordingsTitle => 'Enregistrements';

  @override
  String get liveRecordingsEmpty => 'Aucun enregistrement pour cette séance.';

  @override
  String get liveRecordingsHint =>
      'Le lien de chaque vidéo est valable 6 heures.';

  @override
  String get liveSessionTitle => 'Séance en direct';

  @override
  String liveSessionBy(String name) {
    return 'Par $name';
  }

  @override
  String liveSessionPrice(String price) {
    return '$price XAF';
  }

  @override
  String liveSessionPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places restantes',
      one: '1 place restante',
      zero: 'Complet',
    );
    return '$_temp0';
  }

  @override
  String get liveSessionEnroll => 'M’inscrire';

  @override
  String get liveSessionPay => 'Payer et m’inscrire';

  @override
  String get liveSessionPhone => 'Numéro Mobile Money';

  @override
  String get liveSessionPhoneRequired => 'Indiquer le numéro Mobile Money.';

  @override
  String get liveSessionEnrolled => 'Inscription confirmée à cette séance.';

  @override
  String get liveSessionPendingPayment =>
      'Paiement en attente : le valider sur le téléphone, puis vérifier.';

  @override
  String get liveSessionCheckPayment => 'Vérifier le paiement';

  @override
  String get liveSessionCancelled => 'Cette séance a été annulée.';

  @override
  String get liveSessionExternal => 'Ouvrir le lien de la séance';

  @override
  String get liveSessionEnrollError => 'L’inscription n’a pas abouti.';

  @override
  String get dlTitle => 'Mes téléchargements';

  @override
  String dlTotal(String size) {
    return '$size utilisés sur ce téléphone';
  }

  @override
  String get dlLessonsTitle => 'Leçons hors ligne';

  @override
  String get dlLessonsEmpty =>
      'Aucune leçon enregistrée. Dans une formation, enregistrer une leçon pour la regarder sans réseau.';

  @override
  String dlSavedOn(String date) {
    return 'Enregistrée le $date';
  }

  @override
  String get dlDeleteAll => 'Tout supprimer';

  @override
  String get dlDeleteLessonTitle => 'Supprimer cette leçon ?';

  @override
  String get dlDeleteLessonBody =>
      'Elle ne sera plus disponible sans réseau. Tu pourras l’enregistrer à nouveau.';

  @override
  String get dlDeleteAllTitle => 'Supprimer toutes les leçons ?';

  @override
  String dlDeleteAllBody(String size) {
    return 'Elles ne seront plus disponibles sans réseau ($size libérés).';
  }

  @override
  String get dlCacheTitle => 'Données pour le mode hors ligne';

  @override
  String dlCacheBody(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages gardées',
      one: '1 page gardée',
    );
    return '$_temp0 pour s’afficher sans réseau ($size).';
  }

  @override
  String get dlCacheEmpty => 'Aucune donnée gardée pour l’instant.';

  @override
  String get dlCacheClear => 'Vider';

  @override
  String get dlCacheClearTitle => 'Vider les données hors ligne ?';

  @override
  String get dlCacheClearBody =>
      'Les écrans se rechargeront depuis le serveur à la prochaine connexion.';

  @override
  String get dlFreed => 'Place libérée.';

  @override
  String get spaceGroupLearn => 'Apprendre';

  @override
  String get spaceGroupPractice => 'Réviser et s\'entraîner';

  @override
  String get spaceGroupSupport => 'Être accompagné';

  @override
  String get spaceGroupProgress => 'Ma progression';

  @override
  String get spaceGroupPurchases => 'Mes achats';

  @override
  String get winaiTabChat => 'Discussion';

  @override
  String get winaiTabStudio => 'Atelier';

  @override
  String get winaiNewChat => 'Nouvelle discussion';

  @override
  String get winaiHistoryTitle => 'Mes conversations';

  @override
  String get winaiHistoryEmpty => 'Aucune conversation pour le moment';

  @override
  String get winaiStudioHint =>
      'Choisir un outil : WinAI prépare le travail, il ne reste plus qu\'à le relire.';

  @override
  String get winaiStudioGenerate => 'Générer';

  @override
  String get winaiStudioFollow => 'Suivre';

  @override
  String get winaiToolQuiz => 'Quiz sur un chapitre';

  @override
  String get winaiToolSheet => 'Fiche de révision';

  @override
  String get winaiSettingsTopic => 'Chapitre ou notion';

  @override
  String get winaiSettingsTopicHint => 'Ex. : les suites numériques';

  @override
  String get winaiSettingsGenerate => 'Générer maintenant';

  @override
  String get winaiTopicAny => 'au choix, selon le programme';

  @override
  String winaiPromptQuiz(String subject, String topic, String level) {
    return 'Prépare un quiz de 10 questions à choix multiples en $subject, niveau $level. Chapitre ou notion : $topic. Donne ensuite les réponses avec une courte explication pour chacune.';
  }

  @override
  String winaiPromptSheet(String subject, String topic, String level) {
    return 'Rédige une fiche de révision en $subject, niveau $level. Chapitre ou notion : $topic. Mets l\'essentiel à retenir, les formules ou définitions clés, un exemple corrigé et les erreurs fréquentes.';
  }

  @override
  String get hwTitle => 'Mes devoirs';

  @override
  String get hwSectionTeacher => 'Devoirs des professeurs';

  @override
  String get hwSectionMock => 'Examens blancs';

  @override
  String get hwSectionSchool => 'Devoirs de l’établissement';

  @override
  String get hwEmpty => 'Aucun devoir pour l’instant.';

  @override
  String get hwEmptyHint =>
      'Les devoirs de tes professeurs et de ton établissement apparaîtront ici.';

  @override
  String hwDue(String date) {
    return 'À rendre le $date';
  }

  @override
  String get hwStatusTodo => 'À rendre';

  @override
  String get hwStatusLate => 'En retard';

  @override
  String get hwStatusDone => 'Rendu';

  @override
  String hwScore(String score, String max) {
    return '$score/$max';
  }

  @override
  String get hwQuiz => 'Quiz';

  @override
  String get hwTakeQuiz => 'Faire le quiz';

  @override
  String get hwWriteHint => 'Écris ta réponse ici…';

  @override
  String get hwSubmitCopy => 'Rendre ma copie';

  @override
  String get hwCopySent => 'Copie envoyée à ton professeur.';

  @override
  String get hwEmptyCopy => 'Écris ta réponse avant de l’envoyer.';

  @override
  String get hwAlreadySubmitted =>
      'Tu as rendu ce devoir. Ton professeur le corrige.';

  @override
  String hwGrade(String score, String max) {
    return 'Note : $score/$max';
  }

  @override
  String get hwTeacherComment => 'Commentaire du professeur';

  @override
  String get hwSubmitFailed => 'L’envoi n’a pas abouti.';

  @override
  String hwMockUpcoming(String date, String minutes) {
    return 'Ouvre le $date · $minutes';
  }

  @override
  String hwMockOpen(String date, String minutes) {
    return 'Ouvert jusqu’au $date · $minutes';
  }

  @override
  String get hwMockSubmitted => 'Copie rendue, résultats bientôt publiés';

  @override
  String get hwMockMissed => 'Manqué';

  @override
  String hwMockResult(String score, int rank, int total, String average) {
    return '$score · ${rank}e sur $total · moyenne $average';
  }

  @override
  String get hwChipUpcoming => 'À venir';

  @override
  String get hwChipOpen => 'Ouvert';

  @override
  String get hwMockStart => 'Commencer';

  @override
  String get hwMockStartTitle => 'Commencer l’examen ?';

  @override
  String hwMockStartBody(int minutes) {
    return 'Tu auras $minutes minutes. Le chrono continue même si tu quittes l’écran.';
  }

  @override
  String get hwSchoolMissing => 'Non fait';

  @override
  String get msgReply => 'Répondre';

  @override
  String msgReplyingTo(String name) {
    return 'Réponse à $name';
  }

  @override
  String get msgYou => 'Moi';

  @override
  String get msgCancelReply => 'Annuler la réponse';

  @override
  String get msgDeleted => 'Message supprimé';

  @override
  String get msgReactError => 'La réaction n’a pas été enregistrée.';

  @override
  String get msgActions => 'Réagir ou répondre';

  @override
  String get dpTitle => 'Alertes de décrochage';

  @override
  String get dpEmpty => 'Aucun élève à relancer.';

  @override
  String get dpEmptyHint =>
      'WinPlus signale ici les élèves de vos formations qui décrochent.';

  @override
  String dpDetected(String date) {
    return 'Signalé le $date';
  }

  @override
  String get dpRelaunch => 'Relancer';

  @override
  String dpRelaunchAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Relancer les $count élèves',
      one: 'Relancer l’élève',
    );
    return '$_temp0';
  }

  @override
  String get dpConfirmTitle => 'Relancer les élèves';

  @override
  String dpConfirmAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Envoyer un message de relance à ces $count élèves ?',
      one: 'Envoyer un message de relance à cet élève ?',
    );
    return '$_temp0';
  }

  @override
  String dpSent(String name) {
    return 'Message envoyé à $name.';
  }

  @override
  String dpSentMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count élèves relancés.',
      one: '1 élève relancé.',
    );
    return '$_temp0';
  }

  @override
  String dpSentPartial(int sent, int total) {
    return '$sent sur $total élèves relancés ; réessayez pour les autres.';
  }

  @override
  String get dpSendError => 'La relance n’a pas abouti.';

  @override
  String get barometerTitle => 'Baromètre';

  @override
  String get barometerStateHigh => 'Des signaux méritent votre attention';

  @override
  String get barometerStateMedium => 'Quelques changements à surveiller';

  @override
  String get barometerStateNone => 'Rien à signaler pour le moment';

  @override
  String get barometerHintSignals =>
      'Ce sont des observations, pas un diagnostic : un moment pour prendre des nouvelles peut suffire.';

  @override
  String barometerHintNone(String name) {
    return 'L’activité de $name ne montre pas de changement de rythme notable ces 30 derniers jours.';
  }

  @override
  String barometerWriteTo(String name) {
    return 'Écrire à $name';
  }

  @override
  String get barometerRecent => 'Signaux récents';

  @override
  String get barometerRecentSub => '30 derniers jours';

  @override
  String get barometerEmpty =>
      'Aucun signal enregistré. Les changements de rythme, de résultats ou de sommeil apparaîtront ici.';

  @override
  String get barometerSeverityHigh => 'Prioritaire';

  @override
  String get barometerSeverityMedium => 'À surveiller';

  @override
  String get barometerSeverityLow => 'Information';

  @override
  String get barometerTypeDrop => 'Baisse de performance';

  @override
  String get barometerTypeInactive => 'Inactivité';

  @override
  String get barometerTypeOverwork => 'Surmenage';

  @override
  String get barometerTypeAnxiety => 'Anxiété liée à un examen';

  @override
  String crTitle(String name) {
    return 'Fiche de révision pour $name';
  }

  @override
  String crSub(String name) {
    return 'WinAI prépare une fiche que $name retrouvera dans ses révisions.';
  }

  @override
  String crNotify(String name) {
    return 'Dire à $name que la fiche vient de moi';
  }

  @override
  String crDoneNamed(String name) {
    return 'Fiche prête : $name est prévenu(e) qu’elle vient de vous.';
  }

  @override
  String crDoneAnonymous(String name) {
    return 'Fiche prête : $name la trouvera dans ses révisions.';
  }

  @override
  String get crError => 'La fiche n’a pas pu être générée.';

  @override
  String get helpTitle => 'Aide et contact';

  @override
  String get helpFaq => 'Questions fréquentes';

  @override
  String get helpQ1 => 'Qu’est-ce que WinPlus ?';

  @override
  String get helpA1 =>
      'WinPlus prépare aux examens et concours au Cameroun : annales corrigées, exercices interactifs et WinAI, disponible à toute heure, du BEPC jusqu’aux grands concours (ENSP, FMSB, ENS…).';

  @override
  String get helpQ2 => 'Qui peut utiliser WinPlus ?';

  @override
  String get helpA2 =>
      'Les élèves de tous les niveaux, les parents qui suivent le parcours de leurs enfants, les professeurs et les établissements.';

  @override
  String get helpQ3 => 'Combien coûte l’abonnement ?';

  @override
  String get helpA3 =>
      'Le plan Gratuit permet de découvrir WinPlus. Les plans payants (élève, parent, professeur) et leurs prix TTC au mois, au trimestre et à l’année sont dans « Abonnement ».';

  @override
  String get helpQ4 => 'Comment réinitialiser mon mot de passe ?';

  @override
  String get helpA4 =>
      'Sur l’écran de connexion, toucher « Mot de passe oublié », saisir l’e-mail et suivre les instructions reçues.';

  @override
  String get helpQ5 => 'Puis-je consulter les annales hors connexion ?';

  @override
  String get helpA5 =>
      'Non : les annales se consultent dans la visionneuse de WinPlus, avec une connexion, et ne sont pas téléchargeables. Les leçons de formation peuvent, elles, être enregistrées pour les regarder sans réseau.';

  @override
  String get helpQ6 => 'Quels moyens de paiement ?';

  @override
  String get helpA6 =>
      'Dans l’application, le paiement se fait par Mobile Money (MTN, Orange) ou avec le solde du portefeuille WinPlus.';

  @override
  String get helpQ7 => 'Puis-je annuler mon abonnement ?';

  @override
  String get helpA7 =>
      'Oui, à tout moment depuis « Abonnement ». L’annulation prend effet à la fin de la période en cours.';

  @override
  String get helpQ8 => 'Quelle connexion faut-il ?';

  @override
  String get helpA8 =>
      'Une connexion de 1 à 2 Mbit/s suffit pour naviguer ; les vidéos en HD demandent au moins 5 Mbit/s. Sans réseau, les écrans déjà ouverts restent consultables et les actions partent au retour de la connexion.';

  @override
  String get helpWrite => 'Nous écrire';

  @override
  String get helpWriteText =>
      'Une question, un problème de paiement ou de compte ? Écrire au support : l’application e-mail s’ouvre avec le message prêt à compléter.';

  @override
  String get helpWriteButton => 'Écrire au support';

  @override
  String get helpMailSubject => 'Aide WinPlus (application)';

  @override
  String helpMailBody(String email, String role) {
    return 'Bonjour,\n\n\n\n---\nCompte : $email\nProfil : $role';
  }

  @override
  String get helpNoMailApp =>
      'Aucune application e-mail : écrire à support@winplus.cm.';

  @override
  String get helpCopy => 'Copier l’adresse';

  @override
  String get helpCopied => 'Adresse copiée.';

  @override
  String get helpFormIntro =>
      'Une question, un problème de paiement ou de compte ? Écrire à l’équipe WinPlus : la réponse arrive par e-mail.';

  @override
  String get helpFormName => 'Nom';

  @override
  String get helpFormEmail => 'E-mail';

  @override
  String get helpFormSubject => 'Sujet';

  @override
  String get helpFormMessage => 'Message';

  @override
  String get helpErrName => '2 caractères au moins.';

  @override
  String get helpErrEmail => 'Adresse e-mail invalide.';

  @override
  String get helpErrSubject => '3 caractères au moins.';

  @override
  String get helpErrMessage => '10 caractères au moins.';

  @override
  String get helpSentTitle => 'Message envoyé';

  @override
  String get helpSentText => 'L’équipe WinPlus répondra par e-mail.';

  @override
  String get helpTooMany =>
      'Trop d’envois, réessayer dans une heure ou écrire à support@winplus.cm.';

  @override
  String get helpUnavailable =>
      'L’envoi depuis l’application n’est pas encore disponible : nous écrire par e-mail ci-dessous.';

  @override
  String get helpSendError => 'Le message n’a pas pu être envoyé.';

  @override
  String get winaiTabSources => 'Sources';

  @override
  String get winaiSourcesHint =>
      'Cocher ce sur quoi WinAI doit s\'appuyer : la discussion et les outils de l\'atelier s\'en tiendront à ces sources.';

  @override
  String get winaiSourcesMine => 'Mes fichiers';

  @override
  String get winaiSourcesProgress => 'Mon travail';

  @override
  String get winaiSourcesExams => 'Mes épreuves';

  @override
  String get winaiSourcesCourses => 'Mes formations';

  @override
  String get winaiSourcesAdd => 'Ajouter un fichier';

  @override
  String get winaiSourcesPending => 'Analyse en cours…';

  @override
  String get winaiSourcesFailed => 'L\'analyse a échoué';

  @override
  String get winaiSourcesDeleteTitle => 'Supprimer ce fichier ?';

  @override
  String winaiSourcesDeleteBody(String title) {
    return '« $title » ne sera plus utilisable par WinAI.';
  }

  @override
  String winaiSourcesUsage(int files, int max) {
    return '$files sur $max fichiers';
  }

  @override
  String winaiSourcesUsageUnlimited(int files) {
    return '$files fichiers, sans plafond';
  }

  @override
  String winaiSourcesFormats(String size) {
    return 'PDF, Word, texte ou image, $size au plus par fichier.';
  }

  @override
  String winaiSourcesTooBig(String size) {
    return 'Ce fichier dépasse $size.';
  }

  @override
  String winaiSourcesMax(int max) {
    return '$max sources au plus par discussion.';
  }

  @override
  String winaiSourcesSelected(int count) {
    return '$count sources cochées';
  }

  @override
  String get winaiSourcesNone => 'Aucune source cochée';

  @override
  String winaiCitationPage(String title, int page) {
    return '$title, page $page';
  }

  @override
  String get moreGroupTeach => 'Enseigner';

  @override
  String get moreGroupFollow => 'Suivre mes élèves';

  @override
  String get moreGroupTutoring => 'Tutorat';

  @override
  String get moreGroupEarnings => 'Mes revenus';

  @override
  String get moreGroupChildren => 'Suivre mes enfants';

  @override
  String get moreGroupAccount => 'Mon compte';

  @override
  String get moreGroupSteer => 'Piloter';

  @override
  String get moreGroupResources => 'Ressources';

  @override
  String get moreGroupSchool => 'Mon établissement';

  @override
  String get annTitle => 'Annonces';

  @override
  String get annSeeAll => 'Tout voir';

  @override
  String get annFeedEmpty => 'Aucune annonce pour l’instant.';

  @override
  String get annFeedEmptyHint =>
      'Les annonces de l\'établissement apparaîtront ici.';

  @override
  String get annTypeInfo => 'Info';

  @override
  String get annTypeImportant => 'Important';

  @override
  String get annTypeUrgent => 'Urgent';

  @override
  String get annAudienceAll => 'Élèves et parents';

  @override
  String get annAudienceStudents => 'Élèves';

  @override
  String get annAudienceParents => 'Parents';

  @override
  String get annNew => 'Nouvelle annonce';

  @override
  String get annSentEmpty =>
      'Aucune annonce envoyée. Les élèves et les parents reçoivent une notification à chaque annonce.';

  @override
  String annRecipients(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count destinataires',
      one: '1 destinataire',
      zero: 'aucun destinataire',
    );
    return '$_temp0';
  }

  @override
  String annSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Annonce envoyée à $count personnes.',
      one: 'Annonce envoyée à 1 personne.',
      zero: 'Annonce publiée (aucun destinataire pour l’instant).',
    );
    return '$_temp0';
  }

  @override
  String get annNoEnd => 'Sans date de fin';

  @override
  String get annExpired => 'Terminée';

  @override
  String annUntil(String date) {
    return 'Jusqu’au $date';
  }

  @override
  String get annDeleteTitle => 'Supprimer cette annonce ?';

  @override
  String get annDeleteBody =>
      'Elle disparaîtra pour les élèves et les parents.';

  @override
  String get annDeleteError => 'L’annonce n’a pas pu être supprimée.';

  @override
  String get annFormTitle => 'Titre';

  @override
  String get annFormContent => 'Message';

  @override
  String get annFormAudience => 'Destinataires';

  @override
  String get annFormType => 'Type';

  @override
  String get annFormClass => 'Classe';

  @override
  String get annFormUntil => 'Fin d’affichage';

  @override
  String get annAllClasses => 'Tout l’établissement';

  @override
  String get annChooseDate => 'Choisir';

  @override
  String get annRemoveEnd => 'Retirer la date de fin';

  @override
  String get annRequired => 'Le titre et le message sont obligatoires.';

  @override
  String get annSendError => 'L’annonce n’a pas pu être publiée.';

  @override
  String get annPublish => 'Publier';

  @override
  String get certVerifyTitle => 'Vérifier un certificat';

  @override
  String get certVerifyIntro =>
      'Saisir le code imprimé sur le certificat WinPlus pour vérifier qu’il est authentique.';

  @override
  String get certVerifyCode => 'Code du certificat';

  @override
  String get certVerifyButton => 'Vérifier';

  @override
  String get certVerifyCodeRequired => 'Saisir le code du certificat.';

  @override
  String get certVerifyAuthentic => 'Certificat authentique';

  @override
  String get certVerifyInvalid =>
      'Aucun certificat WinPlus ne correspond à ce code.';

  @override
  String certVerifyIssued(String date) {
    return 'Délivré le $date';
  }

  @override
  String certVerifyGrade(String grade) {
    return 'Note : $grade';
  }

  @override
  String get studentDetailNotesEmpty =>
      'Aucune note pour cette épreuve. Elles sont aussi disponibles sur le site et sur les autres appareils.';

  @override
  String get studentDetailNotePending => 'En attente d’envoi';

  @override
  String get studentDetailNoteKeptOffline =>
      'Pas de réseau : la note est gardée sur le téléphone et partira à la prochaine ouverture.';

  @override
  String get studentDetailNoteError => 'La note n’a pas pu être enregistrée.';

  @override
  String get studentDetailTagError =>
      'L’étiquette n’a pas pu être enregistrée.';

  @override
  String get peersTitle => 'Parmi les élèves';

  @override
  String peersScope(int count) {
    return 'Comparaison anonyme avec les $count élèves de WinPlus actifs ces 30 derniers jours (moyenne des scores, sur 20).';
  }

  @override
  String get peersScopeGeneric =>
      'Comparaison anonyme avec les élèves de WinPlus actifs ces 30 derniers jours.';

  @override
  String get peersNotEnough =>
      'Pas encore assez d’activité pour comparer : fais quelques quiz et reviens ici.';

  @override
  String get peersYou => 'Toi';

  @override
  String get peersAverage => 'Moyenne des élèves';

  @override
  String peersTop(String avg) {
    return '20 % les plus réguliers : $avg';
  }

  @override
  String get peersAbove => 'Au-dessus de la moyenne';

  @override
  String get peersClose => 'Proche de la moyenne';

  @override
  String get peersBelow => 'En dessous de la moyenne';

  @override
  String peersBetterThan(int pct) {
    return 'Tu fais mieux que $pct % des élèves actifs.';
  }

  @override
  String get affTitle => 'Affiliation';

  @override
  String get affIntro =>
      'Partagez votre lien : quand une personne venue par vous achète sur WinPlus, vous touchez une commission.';

  @override
  String get affLinkTitle => 'Votre lien de parrainage';

  @override
  String affRate(String rate) {
    return 'Commission : $rate %';
  }

  @override
  String affCode(String code) {
    return 'Code : $code';
  }

  @override
  String get affCopy => 'Copier';

  @override
  String get affShare => 'Partager';

  @override
  String get affShareMyLink => 'Partager mon lien';

  @override
  String get affLinkCopied => 'Lien copié.';

  @override
  String get affShareSubject => 'WinPlus : prépare tes examens';

  @override
  String get affClicks => 'Visites du lien';

  @override
  String get affConversions => 'Achats amenés';

  @override
  String get affEarned => 'Commissions gagnées';

  @override
  String get affPending => 'En attente';

  @override
  String get affCommissions => 'Commissions';

  @override
  String get affEmpty =>
      'Aucune commission pour l’instant. Partagez votre lien à vos élèves et à leurs parents : chaque achat fait après un clic sur votre lien vous rapporte une commission.';

  @override
  String affOrder(String number, String amount) {
    return 'Commande $number ($amount)';
  }

  @override
  String get affStatusPending => 'En attente';

  @override
  String get affStatusConfirmed => 'Confirmée';

  @override
  String get affStatusPaid => 'Payée';

  @override
  String get affStatusReversed => 'Annulée';

  @override
  String get winaiSheetEmpty => 'Cette fiche n\'a pas de texte à afficher';

  @override
  String get winaiCreationsTitle => 'Mes créations';

  @override
  String get winaiCreationsEmpty => 'Aucune création pour le moment';

  @override
  String get winaiCreationsEmptyHint =>
      'Génère un quiz ou une fiche depuis l\'atelier : tu les retrouveras ici.';

  @override
  String get winaiCreationsQuizzes => 'Mes quiz';

  @override
  String get winaiCreationsSheets => 'Mes fiches';

  @override
  String get winaiStudioBusy => 'WinAI prépare le travail…';

  @override
  String get winaiStudioSeePlans => 'Voir les offres';

  @override
  String get winaiStudioRetrieve => 'Retrouver';

  @override
  String get winaiListen => 'Écouter';

  @override
  String get winaiListenPause => 'Lecture en cours';

  @override
  String get winaiListenResume => 'En pause';

  @override
  String get winaiListenStop => 'Arrêter la lecture';

  @override
  String get winaiListenUnavailable =>
      'La voix du téléphone n\'est pas disponible. Vérifier la synthèse vocale dans les réglages de l\'appareil.';

  @override
  String get regCmpTitle => 'Comparaison régionale';

  @override
  String regCmpIntro(String scope, int count) {
    return 'Votre établissement face aux $count établissements comparables ($scope), sur les 90 derniers jours. Aucun autre établissement n’est nommé.';
  }

  @override
  String regCmpRank(int rank, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      rank,
      locale: localeName,
      other: '${rank}e sur $count',
      one: '1er sur $count',
    );
    return '$_temp0';
  }

  @override
  String regCmpBetter(int pct) {
    return 'Devant $pct % des établissements comparables';
  }

  @override
  String get regCmpYours => 'Votre établissement';

  @override
  String regCmpAverage(String scope) {
    return 'Moyenne ($scope)';
  }

  @override
  String get regCmpBest => 'Meilleur établissement';

  @override
  String regCmpStudents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count élèves actifs pris en compte',
      one: '1 élève actif pris en compte',
    );
    return '$_temp0';
  }

  @override
  String get regCmpSubjects => 'Par matière';

  @override
  String regCmpSubjectLine(String mine, String region) {
    return 'Vous $mine · moyenne $region';
  }

  @override
  String get regCmpNoneTitle => 'Comparaison pas encore disponible';

  @override
  String get regCmpNoneText =>
      'Il faut au moins 3 établissements comparables avec 5 élèves actifs sur 90 jours.';

  @override
  String get winaiStudioRevise => 'Réviser';

  @override
  String get winaiStudioTrain => 'S\'entraîner';

  @override
  String get winaiStudioCoach => 'Être guidé';

  @override
  String get winaiStudioPrepare => 'Préparer';

  @override
  String get winaiStudioAssess => 'Évaluer';

  @override
  String get winaiStudioHelp => 'Aider mon enfant';

  @override
  String get winaiToolCards => 'Fiches recto verso';

  @override
  String get winaiToolAudio => 'Résumé à écouter';

  @override
  String get winaiToolExercises => 'Exercices corrigés';

  @override
  String get winaiToolPlan => 'Plan de révision sur 7 jours';

  @override
  String get winaiToolLesson => 'Plan de cours';

  @override
  String get winaiToolRubric => 'Barème de correction';

  @override
  String get winaiToolHelpChild => 'Comprendre un chapitre pour l\'aider';

  @override
  String get winaiToolAskChild => 'Questions pour le faire réviser';

  @override
  String get winaiToolRemediation => 'Plan de remédiation';

  @override
  String get winaiToolSupport => 'Séance de soutien';

  @override
  String get winaiToolParentsNote => 'Note aux parents';

  @override
  String get winaiSettingsLength => 'Durée';

  @override
  String get winaiLengthShort => 'Courte, 1 min';

  @override
  String get winaiLengthLong => 'Longue, 3 min';

  @override
  String get winaiCardsQuestion => 'Question';

  @override
  String get winaiCardsAnswer => 'Réponse';

  @override
  String get winaiCardsFlip => 'Appuyer pour retourner la fiche';

  @override
  String get winaiCardsPrevious => 'Précédente';

  @override
  String get winaiCardsNext => 'Suivante';

  @override
  String get winaiCardsEmpty => 'Aucune fiche à afficher';

  @override
  String winaiCardsCount(int index, int total) {
    return '$index sur $total';
  }

  @override
  String winaiPromptCards(String subject, String level, String topic) {
    return 'Prépare 10 fiches recto verso pour réviser en $subject, niveau $level. Chapitre ou notion : $topic. Écris chaque fiche sur deux lignes, sans rien d\'autre : une ligne qui commence par « Q: » avec la question, puis une ligne qui commence par « R: » avec la réponse, courte.';
  }

  @override
  String winaiPromptAudio(
    String subject,
    String level,
    String topic,
    int words,
  ) {
    return 'Rédige un résumé à écouter en $subject, niveau $level. Chapitre ou notion : $topic. Longueur : environ $words mots. Le texte sera lu à voix haute : phrases courtes, pas de titres, pas de listes, pas de symboles, et les formules dites en mots.';
  }

  @override
  String winaiPromptExercises(String subject, String level, String topic) {
    return 'Propose 3 exercices corrigés en $subject, niveau $level. Chapitre ou notion : $topic. Pour chacun : l\'énoncé, puis la correction détaillée, étape par étape.';
  }

  @override
  String winaiPromptPlan(String subject, String level, String topic) {
    return 'Prépare un plan de révision sur 7 jours en $subject, niveau $level. Chapitre ou notion : $topic. Pour chaque jour : ce qu\'il faut revoir, un exercice à faire et la durée conseillée.';
  }

  @override
  String winaiPromptLesson(String subject, String level, String topic) {
    return 'Prépare le plan d\'une séance de cours en $subject, niveau $level. Chapitre ou notion : $topic. Donne les objectifs, le déroulé minuté, les activités, les erreurs fréquentes des élèves et un exercice de fin de séance.';
  }

  @override
  String winaiPromptRubric(String subject, String level, String topic) {
    return 'Prépare un barème de correction pour un devoir en $subject, niveau $level. Chapitre ou notion : $topic. Donne les critères, les points de chacun et ce qui est attendu pour les obtenir.';
  }

  @override
  String winaiPromptHelpChild(String subject, String level, String topic) {
    return 'Je suis parent. Explique-moi simplement ce chapitre de $subject (niveau $level) pour que je puisse aider mon enfant. Chapitre ou notion : $topic. Donne l\'idée à retenir, un exemple de tous les jours, trois questions à lui poser et les erreurs à surveiller.';
  }

  @override
  String winaiPromptRemediation(String subject, String level, String topic) {
    return 'Prépare un plan de remédiation pour une classe en difficulté en $subject, niveau $level. Chapitre ou notion : $topic. Donne ce qu\'il faut vérifier d\'abord, quatre séances de soutien avec leur objectif, et la façon de mesurer les progrès.';
  }

  @override
  String winaiPromptParentsNote(String subject, String level, String topic) {
    return 'Rédige une note aux parents sur le travail à faire à la maison en $subject, niveau $level. Chapitre ou notion : $topic. Ton clair et bienveillant, dix lignes au plus.';
  }

  @override
  String get libTitle => 'Ma bibliothèque';

  @override
  String get libSearch => 'Rechercher un contenu';

  @override
  String get libAll => 'Tout';

  @override
  String get libAnnotated => 'Annotés';

  @override
  String get libNewFolder => 'Nouveau dossier';

  @override
  String get libFolderName => 'Nom du dossier';

  @override
  String get libFolderCreated => 'Dossier créé.';

  @override
  String get libRenameFolder => 'Renommer le dossier';

  @override
  String get libDeleteFolder => 'Supprimer le dossier';

  @override
  String libDeleteFolderConfirm(String name) {
    return 'Supprimer « $name » ? Les contenus restent dans la bibliothèque, sans dossier.';
  }

  @override
  String get libPurchased => 'Acheté';

  @override
  String get libOrganized => 'Rangé';

  @override
  String get libOrganize => 'Ranger';

  @override
  String get libOrganizeHint => 'Dossier, tags et note privée';

  @override
  String get libAssignClass => 'Assigner à une classe';

  @override
  String get libAssignHint =>
      'Les élèves de la classe y auront accès. Un contenu payant que vous ne possédez pas est débité de votre portefeuille.';

  @override
  String libAssigned(String name) {
    return 'Contenu assigné à $name.';
  }

  @override
  String libAssignedCharged(String name, String amount) {
    return 'Contenu assigné à $name ($amount débités du portefeuille).';
  }

  @override
  String libAssignNoBalance(String required, String balance) {
    return 'Solde insuffisant : il faut $required, votre portefeuille a $balance.';
  }

  @override
  String get libNoClass =>
      'Vous n’avez pas encore de classe. Créez-en une dans Mes classes.';

  @override
  String get libSaved => 'Rangement enregistré.';

  @override
  String get libFolder => 'Dossier';

  @override
  String get libNoFolder => 'Sans dossier';

  @override
  String get libTags => 'Tags';

  @override
  String get libAddTag => 'Ajouter un tag';

  @override
  String get libNotes => 'Note privée';

  @override
  String get libNotesHint => 'Visible par vous seul (300 caractères au plus)';

  @override
  String get libSave => 'Enregistrer';

  @override
  String get libTagReview => 'À réviser';

  @override
  String get libTagHard => 'Difficile';

  @override
  String get libTagMastered => 'Maîtrisé';

  @override
  String get libTagToBuy => 'À acheter';

  @override
  String get libEmptyTitle => 'Bibliothèque vide';

  @override
  String get libEmptyText =>
      'Les contenus que vous achetez ou ajoutez aux favoris arrivent ici. Rangez-les en dossiers et assignez-les à vos classes.';

  @override
  String get libNoMatch => 'Aucun contenu ne correspond.';

  @override
  String get coachTitle => 'Coaching WinAI';

  @override
  String get coachIntro =>
      'Chaque mois, WinAI relit vos séances et les avis de vos élèves pour vous proposer des pistes de progression.';

  @override
  String get coachEmptyTitle => 'Pas encore de rapport';

  @override
  String get coachEmptyText =>
      'Le rapport arrive le 1er de chaque mois. Vous pouvez aussi le demander maintenant (consomme du crédit WinAI).';

  @override
  String get coachGenerateNow => 'Générer le rapport maintenant';

  @override
  String get coachRegenerate => 'Régénérer';

  @override
  String get coachGenerated => 'Rapport de coaching généré.';

  @override
  String coachGeneratedOn(String date) {
    return 'Généré le $date';
  }

  @override
  String get coachStrengths => 'Points forts';

  @override
  String get coachImproving => 'Matières en progrès';

  @override
  String get coachStagnation => 'Points de stagnation';

  @override
  String get coachRecommendations => 'Recommandations';

  @override
  String get coachSheetsTitle => 'Fiches de révision par élève';

  @override
  String get coachSheetsIntro =>
      'WinAI rédige une fiche à partir des comptes-rendus de vos séances ; vous la relisez avant de l’envoyer.';

  @override
  String get coachNoStudents =>
      'Aucun élève avec une séance effectuée pour l’instant.';

  @override
  String coachSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séances',
      one: '1 séance',
    );
    return '$_temp0';
  }

  @override
  String get coachSheetIntro =>
      'Relisez et modifiez la fiche, puis enregistrez-la ou envoyez-la à l’élève dans la messagerie.';

  @override
  String get coachSheetGenerate => 'Générer la fiche avec WinAI';

  @override
  String get coachSheetSave => 'Enregistrer';

  @override
  String get coachSheetSaved => 'Fiche enregistrée.';

  @override
  String get coachSheetSend => 'Envoyer dans la messagerie';

  @override
  String get coachSheetMessage =>
      'Voici ta fiche de révision préparée après nos séances :';

  @override
  String coachSheetSent(String name) {
    return 'Fiche envoyée à $name.';
  }

  @override
  String get coachSheetSendError =>
      'La fiche n’a pas pu être envoyée. Vérifiez que l’élève fait partie de vos contacts.';

  @override
  String get coachSheetCopy => 'Copier';

  @override
  String get coachSheetCopied => 'Fiche copiée.';

  @override
  String get concTitle => 'Concours et examens';

  @override
  String get concIntro =>
      'Calendrier officiel, épreuves des années passées et conseils pour chaque concours et examen.';

  @override
  String concExams(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count épreuves',
      one: '1 épreuve',
      zero: 'Aucune épreuve',
    );
    return '$_temp0';
  }

  @override
  String concNextDate(String date) {
    return 'prochaine date : $date';
  }

  @override
  String get concRegOpen => 'Inscriptions ouvertes';

  @override
  String get concRegUpcoming => 'Inscriptions à venir';

  @override
  String get concRegClosed => 'Inscriptions closes';

  @override
  String concCalendar(int year) {
    return 'Calendrier $year';
  }

  @override
  String get concRegistration => 'Inscriptions';

  @override
  String get concExamDate => 'Épreuves';

  @override
  String get concResults => 'Résultats';

  @override
  String get concLocation => 'Lieu';

  @override
  String get concFee => 'Frais d’inscription';

  @override
  String get concOfficialSite => 'Site officiel d’inscription';

  @override
  String concChecked(String date) {
    return 'Informations vérifiées le $date';
  }

  @override
  String get concNoCalendar =>
      'Le calendrier officiel n’est pas encore publié.';

  @override
  String get concExamsTitle => 'Épreuves des années passées';

  @override
  String concStats(int total, int corrected, int free) {
    return '$total épreuves, $corrected avec corrigé, $free gratuites';
  }

  @override
  String get concAllSubjects => 'Toutes les matières';

  @override
  String get concAllYears => 'Toutes les années';

  @override
  String get concNoExam => 'Aucune épreuve publiée pour l’instant.';

  @override
  String get concWithCorrection => 'avec corrigé';

  @override
  String get concFree => 'Gratuit';

  @override
  String get concTips => 'Conseils de réussite';

  @override
  String get concConditions => 'Conditions d’admission';

  @override
  String get concTracks => 'Filières';

  @override
  String get concCoefficients => 'Épreuves et coefficients';

  @override
  String get concProgramme => 'Programme';

  @override
  String get concFaq => 'Questions fréquentes';

  @override
  String get peersScopePlatform => 'Tous les élèves';

  @override
  String get peersScopeLevel => 'Mon niveau';

  @override
  String get peersScopeClass => 'Ma classe';

  @override
  String peersScopeGroup(int count) {
    return 'Comparaison anonyme avec $count élèves actifs ces 30 derniers jours (moyenne des quiz, sur 20).';
  }

  @override
  String peersGroupAverage(String group) {
    return 'Moyenne : $group';
  }

  @override
  String peersYourAverage(String avg) {
    return 'Ta moyenne : $avg';
  }

  @override
  String get peersSubjects => 'Par matière';

  @override
  String peersSubjectLine(String you, String group) {
    return 'Toi $you · groupe $group';
  }

  @override
  String peersSubjectYou(String you) {
    return 'Toi $you';
  }

  @override
  String get peersNoClass =>
      'Aucune classe n’est rattachée à ton compte. Ton établissement ou ton professeur peut t’ajouter à ta classe.';

  @override
  String get peersNoLevel =>
      'Ton niveau n’est pas renseigné : ajoute-le dans ton profil pour te comparer aux élèves de ton niveau.';

  @override
  String get peersTooSmall =>
      'Trop peu d’élèves ont fait des quiz ces 30 derniers jours pour comparer (il en faut au moins 5).';

  @override
  String get mockTitle => 'Examens blancs';

  @override
  String get mockPublished => 'Publié';

  @override
  String get mockUpcoming => 'Programmé';

  @override
  String get mockToPublish => 'À publier';

  @override
  String get mockOpen => 'En cours';

  @override
  String get mockEmptyTitle => 'Aucun examen blanc';

  @override
  String get mockEmptyText =>
      'Programmez un examen blanc chronométré pour une ou plusieurs classes, à partir d’une épreuve ou d’un quiz. Les élèves sont prévenus et le retrouvent dans Mes devoirs.';

  @override
  String get mockCreate => 'Programmer un examen';

  @override
  String mockDuration(int minutes) {
    return '$minutes min';
  }

  @override
  String mockWindow(String opens, String closes) {
    return 'Du $opens au $closes';
  }

  @override
  String mockSubmitted(int submitted, int expected) {
    return '$submitted copies sur $expected';
  }

  @override
  String mockAverage(String avg) {
    return 'moyenne $avg';
  }

  @override
  String get mockSubject => 'Sujet';

  @override
  String get mockKindExam => 'Épreuve';

  @override
  String get mockKindQuiz => 'Quiz';

  @override
  String get mockSearchExam => 'Rechercher une épreuve (au moins 2 lettres)';

  @override
  String get mockSearchQuiz => 'Rechercher un quiz (au moins 2 lettres)';

  @override
  String get mockChangeSubject => 'Changer de sujet';

  @override
  String get mockClasses => 'Classes';

  @override
  String get mockNoClass => 'Créez d’abord une classe dans l’onglet Classes.';

  @override
  String get mockWindowTitle => 'Ouverture';

  @override
  String get mockOpens => 'Ouvre le';

  @override
  String get mockCloses => 'Ferme le';

  @override
  String get mockDurationLabel => 'Durée de l’épreuve';

  @override
  String get mockTitleLabel => 'Titre (facultatif)';

  @override
  String get mockTitleHint => 'Par défaut : Examen blanc · nom du sujet';

  @override
  String get mockSchedule => 'Programmer';

  @override
  String get mockNeedSubject => 'Choisissez une épreuve ou un quiz.';

  @override
  String get mockNeedClass => 'Choisissez au moins une classe.';

  @override
  String get mockCloseAfterOpen => 'La fermeture doit suivre l’ouverture.';

  @override
  String get mockDurationRange => 'Durée entre 5 minutes et 8 heures.';

  @override
  String mockCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Examen programmé : $count élèves prévenus.',
      one: 'Examen programmé : 1 élève prévenu.',
      zero: 'Examen programmé.',
    );
    return '$_temp0';
  }

  @override
  String get mockCopies => 'Copies rendues';

  @override
  String get mockAverageLabel => 'Moyenne';

  @override
  String get mockPublish => 'Publier les résultats';

  @override
  String get mockPublishConfirm =>
      'Les élèves verront leur note et leur rang, et seront prévenus. Les copies rendues après la publication ne compteront pas.';

  @override
  String get mockPublishedDone => 'Résultats publiés, élèves prévenus.';

  @override
  String mockPublishedOn(String date) {
    return 'Résultats publiés le $date.';
  }

  @override
  String get mockDistribution => 'Répartition des notes';

  @override
  String get mockByClass => 'Par classe';

  @override
  String get mockRanking => 'Classement';

  @override
  String get mockNoCopy => 'Aucune copie rendue pour l’instant.';

  @override
  String mockMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String mockAbsent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count absents',
      one: '1 absent',
    );
    return '$_temp0';
  }

  @override
  String get mockDelete => 'Supprimer l’examen';

  @override
  String get mockDeleteConfirm =>
      'L’examen blanc disparaît pour l’établissement et pour les élèves. Les tentatives déjà faites restent dans leur historique.';

  @override
  String get bullTitle => 'Bulletins';

  @override
  String bullPeriod(String from, String to) {
    return 'du $from au $to';
  }

  @override
  String get bullAverage => 'Moyenne générale';

  @override
  String get bullRank => 'Rang dans la classe';

  @override
  String bullClassAverage(String avg) {
    return 'Moyenne de la classe : $avg';
  }

  @override
  String get bullSubjects => 'Par matière';

  @override
  String get bullNoQuiz => 'Aucun quiz terminé pendant la période.';

  @override
  String bullQuizzes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count quiz',
      one: '1 quiz',
    );
    return '$_temp0';
  }

  @override
  String bullClass(String avg) {
    return 'classe $avg';
  }

  @override
  String get bullHomework => 'Devoirs rendus';

  @override
  String get bullHomeworkAverage => 'Moyenne des devoirs';

  @override
  String get bullActiveDays => 'Jours de travail';

  @override
  String get bullStudyTime => 'Temps d’étude';

  @override
  String get bullQuizCount => 'Quiz terminés';

  @override
  String get bullAppreciation => 'Appréciation';

  @override
  String get bullUnreadable => 'Ce bulletin ne peut pas être affiché.';

  @override
  String get bullMineTitle => 'Mes bulletins';

  @override
  String get bullMineEmptyTitle => 'Aucun bulletin';

  @override
  String get bullMineEmptyText =>
      'Les bulletins partagés par l\'établissement arrivent ici, avec une notification.';

  @override
  String bullSharedOn(String date) {
    return 'partagé le $date';
  }

  @override
  String get bullDelete => 'Retirer le bulletin';

  @override
  String get bullDeleteConfirm =>
      'Le bulletin ne sera plus visible par l’élève ni par ses parents.';

  @override
  String get bullEmptyTitle => 'Aucun bulletin partagé';

  @override
  String get bullEmptyText =>
      'Préparez le bulletin d’un élève : moyenne, rang, matières, devoirs et régularité sont calculés à partir de son travail sur WinPlus. Vous le relisez, ajoutez une appréciation, puis le partagez à l’élève et à ses parents.';

  @override
  String get bullPrepare => 'Préparer un bulletin';

  @override
  String get bullStudent => 'Élève';

  @override
  String get bullChangeStudent => 'Changer d’élève';

  @override
  String get bullSearchStudent => 'Rechercher un élève (au moins 2 lettres)';

  @override
  String get bullPeriodTitle => 'Période';

  @override
  String get bullFrom => 'Du';

  @override
  String get bullTo => 'Au';

  @override
  String get bullLabelHint => 'Nom de la période (ex. 1er trimestre)';

  @override
  String get bullPreview => 'Calculer le bulletin';

  @override
  String get bullAppreciationHint => 'Appréciation (facultative)';

  @override
  String get bullWriteWithWinai => 'Proposer une appréciation avec WinAI';

  @override
  String get bullShare => 'Partager à l’élève et à ses parents';

  @override
  String get bullNeedLabel => 'Donnez un nom à la période (ex. 1er trimestre).';

  @override
  String bullShared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bulletin partagé à l’élève et à $count parents.',
      one: 'Bulletin partagé à l’élève et à 1 parent.',
      zero: 'Bulletin partagé à l’élève.',
    );
    return '$_temp0';
  }

  @override
  String get tcourseLevelBase => 'Débutant';

  @override
  String get tcourseLevelMid => 'Intermédiaire';

  @override
  String get tcourseLevelHigh => 'Avancé';

  @override
  String get tcourseTypeVideo => 'Vidéo';

  @override
  String get tcourseTypeArticle => 'Article';

  @override
  String get tcourseTypeFile => 'Fichier';

  @override
  String get tcourseTypeQuiz => 'Quiz';

  @override
  String get tcourseCreate => 'Créer une formation';

  @override
  String get tcourseEditInfo => 'Informations de la formation';

  @override
  String get tcourseCreateIntro =>
      'Commencez par l’essentiel : la formation est créée en brouillon, vous ajoutez ensuite ses chapitres et ses leçons, puis vous la soumettez à la validation.';

  @override
  String get tcourseTitleLabel => 'Titre';

  @override
  String get tcourseTitleHint => 'Ex. Réussir l’épreuve de maths du BAC C';

  @override
  String get tcourseShortLabel => 'Résumé';

  @override
  String get tcourseShortHint =>
      'Une ou deux phrases affichées dans le catalogue';

  @override
  String get tcourseDescriptionLabel => 'Description';

  @override
  String get tcourseLevel => 'Niveau';

  @override
  String get tcourseCategory => 'Catégorie';

  @override
  String get tcourseLanguage => 'Langue';

  @override
  String get tcourseLangFr => 'Français';

  @override
  String get tcourseLangEn => 'Anglais';

  @override
  String get tcourseFree => 'Gratuite';

  @override
  String get tcoursePrice => 'Prix payé par l’élève';

  @override
  String get tcoursePriceHelp =>
      'TVA comprise ; la part de la plateforme est fixée à la validation.';

  @override
  String get tcourseObjectives => 'Objectifs';

  @override
  String get tcourseRequirements => 'Prérequis';

  @override
  String get tcourseOnePerLine => 'Un par ligne';

  @override
  String get tcourseThumbnail => 'Image de couverture (adresse)';

  @override
  String get tcoursePreviewVideo => 'Vidéo de présentation (adresse)';

  @override
  String get tcourseCertificate => 'Certificat à la fin de la formation';

  @override
  String get tcourseNeedTitle => 'Donnez un titre d’au moins 3 caractères.';

  @override
  String get tcourseNeedPrice =>
      'Indiquez un prix, ou rendez la formation gratuite.';

  @override
  String get tcourseCreateAction => 'Créer le brouillon';

  @override
  String get tcourseSave => 'Enregistrer';

  @override
  String get tcourseEditor => 'Modifier la formation';

  @override
  String get tcoursePending =>
      'Formation en cours de validation : elle ne peut pas être modifiée pour l’instant.';

  @override
  String tcourseRejected(String reason) {
    return 'Formation refusée : $reason';
  }

  @override
  String tcourseCounts(int sections, int lessons) {
    String _temp0 = intl.Intl.pluralLogic(
      sections,
      locale: localeName,
      other: '$sections chapitres',
      one: '1 chapitre',
      zero: 'Aucun chapitre',
    );
    String _temp1 = intl.Intl.pluralLogic(
      lessons,
      locale: localeName,
      other: '$lessons leçons',
      one: '1 leçon',
      zero: 'aucune leçon',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get tcourseProgramme => 'Programme';

  @override
  String get tcourseAddSection => 'Ajouter un chapitre';

  @override
  String get tcourseEditSection => 'Modifier le chapitre';

  @override
  String get tcourseDeleteSection => 'Supprimer le chapitre';

  @override
  String tcourseDeleteSectionConfirm(String title) {
    return 'Supprimer « $title » et toutes ses leçons ?';
  }

  @override
  String get tcourseSectionActions => 'Actions du chapitre';

  @override
  String get tcourseMoveUp => 'Monter';

  @override
  String get tcourseMoveDown => 'Descendre';

  @override
  String get tcourseNoSection =>
      'Pas encore de chapitre. Ajoutez-en un, ou laissez WinAI proposer un programme semaine par semaine.';

  @override
  String tcourseUnlockAfter(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ouvert $days jours après l’inscription',
      one: 'Ouvert 1 jour après l’inscription',
    );
    return '$_temp0';
  }

  @override
  String tcourseUnlockScore(int score) {
    return 'Ouvert après $score % au chapitre précédent';
  }

  @override
  String get tcourseAddLesson => 'Ajouter une leçon';

  @override
  String get tcourseEditLesson => 'Modifier la leçon';

  @override
  String get tcourseDeleteLesson => 'Supprimer la leçon';

  @override
  String tcourseDeleteLessonConfirm(String title) {
    return 'Supprimer « $title » ?';
  }

  @override
  String get tcourseFromLibrary => 'Depuis ma bibliothèque';

  @override
  String get tcourseFromLibraryHint =>
      'Un contenu du catalogue que vous possédez';

  @override
  String get tcourseLibraryEmpty =>
      'Votre bibliothèque est vide : achetez ou ajoutez des contenus aux favoris d’abord.';

  @override
  String get tcourseLessonAdded => 'Leçon ajoutée.';

  @override
  String get tcourseDraftLesson => 'brouillon';

  @override
  String get tcoursePreviewLesson => 'aperçu gratuit';

  @override
  String get tcourseNeedLesson =>
      'Publiez au moins une leçon pour pouvoir soumettre la formation.';

  @override
  String get tcourseSubmit => 'Soumettre à la validation';

  @override
  String get tcourseSubmitConfirm =>
      'L’équipe WinPlus vérifie la formation avant sa mise en ligne ; vous ne pourrez plus la modifier pendant la validation.';

  @override
  String get tcourseSubmitted => 'Formation soumise à la validation.';

  @override
  String get tcourseSectionTitle => 'Titre du chapitre';

  @override
  String get tcourseSectionDescription => 'Description (facultative)';

  @override
  String get tcourseUnlock => 'Ouverture du chapitre';

  @override
  String get tcourseUnlockNow => 'Tout de suite';

  @override
  String get tcourseUnlockDelay => 'Après un délai';

  @override
  String get tcourseUnlockMinScore => 'Après un score';

  @override
  String get tcourseDays => 'Jours après l’inscription';

  @override
  String get tcourseMinScore => 'Score minimal au chapitre précédent';

  @override
  String get tcourseLessonTitle => 'Titre de la leçon';

  @override
  String get tcourseLessonDescription => 'Description (facultative)';

  @override
  String get tcourseVideoUrl => 'Adresse de la vidéo';

  @override
  String get tcourseVideoUrlHelp =>
      'YouTube, Vimeo ou lien direct vers la vidéo';

  @override
  String get tcourseVideoMinutes => 'Durée';

  @override
  String get tcourseFileUrl => 'Adresse du fichier';

  @override
  String get tcourseFileName => 'Nom affiché du fichier';

  @override
  String get tcourseArticle => 'Texte de la leçon';

  @override
  String get tcoursePublishedLesson => 'Leçon publiée';

  @override
  String get tcoursePublishedLessonHelp =>
      'Une leçon non publiée reste invisible pour les élèves.';

  @override
  String get tcourseFreePreview => 'Aperçu gratuit';

  @override
  String get tcourseFreePreviewHelp =>
      'Visible avant l’achat, pour donner envie.';

  @override
  String get tcourseNeedLessonTitle => 'Donnez un titre à la leçon.';

  @override
  String get tcourseNeedUrl => 'Indiquez une adresse complète (https://…).';

  @override
  String get tcourseNeedArticle => 'Écrivez le texte de la leçon.';

  @override
  String get tcourseSyllabus => 'Proposer un programme avec WinAI';

  @override
  String get tcourseSyllabusIntro =>
      'WinAI propose un programme semaine par semaine (notions, activités, ressources). Vous le relisez, puis il devient vos chapitres, avec une leçon brouillon par semaine à compléter.';

  @override
  String get tcourseSubject => 'Matière ou thème';

  @override
  String tcourseWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semaines',
      one: '1 semaine',
    );
    return '$_temp0';
  }

  @override
  String get tcourseFewerWeeks => 'Une semaine de moins';

  @override
  String get tcourseMoreWeeks => 'Une semaine de plus';

  @override
  String get tcourseTargetExams => 'Examens visés';

  @override
  String get tcourseGenerate => 'Générer le programme';

  @override
  String get tcourseRegenerate => 'Générer à nouveau';

  @override
  String get tcourseNeedSubject => 'Indiquez la matière ou le thème.';

  @override
  String tcourseWeekTitle(int week, String title) {
    return 'Semaine $week · $title';
  }

  @override
  String tcourseActivities(String list) {
    return 'Activités : $list';
  }

  @override
  String tcourseImport(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Créer $count chapitres',
      one: 'Créer 1 chapitre',
    );
    return '$_temp0';
  }

  @override
  String tcourseSyllabusImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chapitres ajoutés.',
      one: '1 chapitre ajouté.',
    );
    return '$_temp0';
  }

  @override
  String get tcourseEditCourse => 'Modifier la formation';

  @override
  String get winaiStudioReport => 'Faire le point';

  @override
  String get winaiToolWeekReport => 'Bilan de la semaine';

  @override
  String get winaiToolClassSummary => 'Synthèse d\'une classe';

  @override
  String get winaiPickChild => 'Pour quel enfant ?';

  @override
  String get winaiPickGroup => 'Pour quelle classe ?';

  @override
  String get winaiNoChild => 'Aucun enfant n\'est rattaché à votre compte';

  @override
  String get winaiNoGroup => 'Aucune classe pour le moment';

  @override
  String get winaiToolUnavailable =>
      'Cet outil n\'est pas encore disponible. Réessayez un peu plus tard.';

  @override
  String get winaiCreationsDecks => 'Mes fiches recto verso';

  @override
  String get winaiCreationsAudio => 'Mes résumés à écouter';

  @override
  String get followTab => 'Suivi';

  @override
  String get followEmptyTitle => 'Rien à suivre pour l’instant';

  @override
  String followEmptyText(String name) {
    return 'Les quiz que $name n’a pas encore faits, ses fiches de révision et les achats faits pour lui apparaîtront ici.';
  }

  @override
  String get followToWork => 'À travailler';

  @override
  String followToWorkSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contenus disponibles',
      one: '1 contenu disponible',
    );
    return '$_temp0';
  }

  @override
  String followQuestions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions',
      one: '1 question',
    );
    return '$_temp0';
  }

  @override
  String get followQuizNotDone => 'Pas encore fait';

  @override
  String get followSheet => 'Fiche';

  @override
  String get followPurchases => 'Achats récents';

  @override
  String followPurchasesSub(int consulted, int total) {
    return '$consulted sur $total déjà ouverts';
  }

  @override
  String get followContent => 'Contenu';

  @override
  String followOpenedOn(String date) {
    return 'Ouvert pour la première fois le $date';
  }

  @override
  String followBoughtOn(String date) {
    return 'Acheté le $date';
  }

  @override
  String get followConsulted => 'Ouvert';

  @override
  String get followNotOpened => 'Pas encore ouvert';

  @override
  String get cmpChildrenTitle => 'Mes enfants côte à côte';

  @override
  String get cmpChildrenSub => 'Chiffres du mois, et ce que WinAI en retient.';

  @override
  String get cmpChildrenHide => 'Masquer la comparaison';

  @override
  String get cmpChildrenEnableText =>
      'Comparer l’activité de vos enfants ce mois-ci.';

  @override
  String get cmpChildrenEnable => 'Afficher';

  @override
  String get cmpChildrenEmpty =>
      'Pas encore assez d’activité ce mois-ci pour comparer.';

  @override
  String cmpChildrenMeta(int quiz, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      quiz,
      locale: localeName,
      other: '$quiz quiz',
      one: '1 quiz',
      zero: 'aucun quiz',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours actifs',
      one: '1 jour actif',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get cmpChildrenWinai => 'Ce que WinAI remarque';

  @override
  String get teachTitle => 'Enseignants';

  @override
  String get teachEmptyTitle => 'Aucun enseignant affilié';

  @override
  String get teachEmptyText =>
      'Invitez les enseignants de votre établissement : une fois affiliés, vous les affectez à vos classes et suivez leurs contenus.';

  @override
  String get teachInvite => 'Inviter un enseignant';

  @override
  String get teachSearch => 'Nom ou e-mail (au moins 2 lettres)';

  @override
  String get teachNoResult => 'Aucun enseignant trouvé.';

  @override
  String teachInvited(String name) {
    return 'Invitation envoyée à $name.';
  }

  @override
  String teachReceived(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count demandes reçues',
      one: '1 demande reçue',
    );
    return '$_temp0';
  }

  @override
  String teachSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invitations envoyées',
      one: '1 invitation envoyée',
    );
    return '$_temp0';
  }

  @override
  String teachAffiliated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count enseignants affiliés',
      one: '1 enseignant affilié',
      zero: 'Enseignants affiliés',
    );
    return '$_temp0';
  }

  @override
  String get teachNoneYet => 'Aucun enseignant affilié pour l’instant.';

  @override
  String get teachAccept => 'Accepter';

  @override
  String get teachDecline => 'Refuser';

  @override
  String teachAccepted(String name) {
    return '$name fait maintenant partie de vos enseignants.';
  }

  @override
  String get teachDeclined => 'Demande refusée.';

  @override
  String get teachCancelInvite => 'Annuler l’invitation';

  @override
  String get teachInviteCancelled => 'Invitation annulée.';

  @override
  String teachStats(int contents, int published, int quizzes) {
    return '$contents contenus ($published publiés) · $quizzes quiz';
  }

  @override
  String get teachAssign => 'Affecter à une classe';

  @override
  String teachAssignTo(String name) {
    return 'Affecter $name';
  }

  @override
  String teachAssigned(String name, String group) {
    return '$name affecté à $group.';
  }

  @override
  String get teachNoClassLeft =>
      'Cet enseignant est déjà dans toutes vos classes (ou vous n’avez pas encore de classe).';

  @override
  String get teachUnassign => 'Retirer de la classe';

  @override
  String teachUnassignConfirm(String name, String group) {
    return 'Retirer $name de $group ?';
  }

  @override
  String get teachUnassigned => 'Enseignant retiré de la classe.';

  @override
  String get teachRevoke => 'Mettre fin à l’affiliation';

  @override
  String teachRevokeConfirm(String name) {
    return '$name ne fera plus partie de vos enseignants et sera retiré de vos classes.';
  }

  @override
  String get teachRevoked => 'Affiliation terminée.';

  @override
  String get ihwTitle => 'Devoirs';

  @override
  String get ihwEmptyTitle => 'Aucun devoir donné';

  @override
  String get ihwEmptyText =>
      'Donnez un quiz ou une épreuve à une classe, avec des consignes et une date limite : les élèves le retrouvent dans Mes devoirs et vous suivez qui l’a fait.';

  @override
  String get ihwCreate => 'Donner un devoir';

  @override
  String ihwDue(String date) {
    return 'à rendre le $date';
  }

  @override
  String ihwDone(int done, int total) {
    return '$done sur $total faits';
  }

  @override
  String get ihwClass => 'Classe';

  @override
  String get ihwInstructions => 'Consignes (facultatives)';

  @override
  String get ihwDueLabel => 'Date limite';

  @override
  String get ihwNoDue => 'Sans date limite (toucher pour en choisir une)';

  @override
  String get ihwRemoveDue => 'Retirer la date limite';

  @override
  String get ihwNeedClass => 'Choisissez une classe.';

  @override
  String get ihwDueFuture => 'La date limite doit être dans le futur.';

  @override
  String get ihwGive => 'Donner le devoir';

  @override
  String get ihwCreated => 'Devoir donné, élèves prévenus.';

  @override
  String get ihwDelete => 'Supprimer le devoir';

  @override
  String get ihwDeleteConfirm =>
      'Le devoir disparaît pour la classe. Les quiz déjà faits restent dans l’historique des élèves.';

  @override
  String get ihwNoStudent => 'Aucun élève dans cette classe.';

  @override
  String get ihwStatusDone => 'Fait';

  @override
  String get ihwStatusLate => 'En retard';

  @override
  String get ihwStatusTodo => 'À faire';

  @override
  String get canTitle => 'Analyse de classe';

  @override
  String get canIntro =>
      'Choisissez un contenu publié : WinAI analyse ses élèves (niveau, difficultés, actions conseillées). L’analyse consomme du crédit WinAI.';

  @override
  String get canNoContentTitle => 'Aucun contenu publié';

  @override
  String get canNoContentText =>
      'L’analyse porte sur les élèves d’un contenu publié. Publiez un contenu pour l’utiliser.';

  @override
  String get canAverage => 'Moyenne des élèves';

  @override
  String get canStudents => 'Élèves';

  @override
  String get canMastery => 'Niveau de maîtrise';

  @override
  String get canExcellent => 'Excellent';

  @override
  String get canGood => 'Bon';

  @override
  String get canStruggling => 'En difficulté';

  @override
  String get canAtRisk => 'À risque';

  @override
  String get canHardest => 'Questions les plus ratées';

  @override
  String canWrongRate(String topic, int rate) {
    return '$topic : $rate % d’erreurs';
  }

  @override
  String get canMistakes => 'Erreurs fréquentes';

  @override
  String get canActions => 'Actions conseillées';

  @override
  String get predTitle => 'Prévision de réussite';

  @override
  String get predIntro =>
      'WinAI estime le taux de réussite de vos élèves à partir de leur travail sur WinPlus, et propose des actions. La prévision consomme du crédit WinAI.';

  @override
  String get predRun => 'Lancer la prévision';

  @override
  String get predRerun => 'Relancer';

  @override
  String get predPassRate => 'Taux de réussite prévu';

  @override
  String get predConfHigh => 'Confiance élevée';

  @override
  String get predConfMedium => 'Confiance moyenne';

  @override
  String get predConfLow => 'Confiance faible';

  @override
  String predVsLastYear(String value) {
    return '$value points par rapport à l’an dernier';
  }

  @override
  String get predExcel => 'En avance';

  @override
  String get predMiddle => 'Dans la moyenne';

  @override
  String get predAtRisk => 'En difficulté';

  @override
  String get predRiskFactors => 'Facteurs de risque';

  @override
  String get predActions => 'Actions conseillées';

  @override
  String predImpact(String value) {
    return 'impact $value';
  }

  @override
  String predEffort(String value) {
    return 'effort $value';
  }

  @override
  String reviewsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Avis des élèves ($count)',
      one: 'Avis d’élève',
    );
    return '$_temp0';
  }

  @override
  String get reviewsStudent => 'Élève';

  @override
  String get reviewsTutorReply => 'Réponse du tuteur';

  @override
  String reviewsSeeAll(int count) {
    return 'Voir les $count avis';
  }

  @override
  String notifSummaryTitle(int count) {
    return 'WinAI résume les $count notifications non lues';
  }

  @override
  String get notifSummaryHide => 'Masquer le résumé';

  @override
  String get cstatOpen => 'Suivi et ludification';

  @override
  String get cstatLessons => 'Suivi des leçons';

  @override
  String get cstatNoLesson => 'Pas encore de leçon à suivre.';

  @override
  String cstatCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'terminée par $count élèves',
      one: 'terminée par 1 élève',
      zero: 'aucun élève ne l’a terminée',
    );
    return '$_temp0';
  }

  @override
  String cstatWatch(String minutes) {
    return '$minutes de visionnage en moyenne';
  }

  @override
  String cstatQuiz(String score) {
    return 'quiz $score';
  }

  @override
  String get cstatGamification => 'Ludification';

  @override
  String get cstatGamificationHint =>
      'Des points pour chaque leçon et chaque quiz, et un classement pour motiver les élèves.';

  @override
  String get cstatEnabled => 'Points et classement';

  @override
  String get cstatPerLesson => 'Points par leçon terminée';

  @override
  String get cstatPerQuiz => 'Points par quiz réussi';

  @override
  String get cstatBonus => 'Bonus pour un sans-faute';

  @override
  String get cstatBoardVisible => 'Classement visible par les élèves';

  @override
  String get cstatBoardVisibleHint =>
      'Les élèves voient leur rang ; les noms des autres restent masqués.';

  @override
  String get cstatSaved => 'Réglages enregistrés.';

  @override
  String get cstatBoard => 'Classement';

  @override
  String get cstatNoPoints => 'Aucun élève n’a encore gagné de points.';

  @override
  String cstatPoints(int count) {
    return '$count pts';
  }

  @override
  String get benchTitle => 'Face à la moyenne nationale';

  @override
  String benchSub(int pct) {
    return 'Votre établissement fait mieux que $pct % des établissements, de façon anonyme.';
  }

  @override
  String get benchAverage => 'Moyenne des élèves';

  @override
  String get benchPassRate => 'Taux de réussite';

  @override
  String get benchEngagement => 'Élèves actifs';

  @override
  String benchNational(String value) {
    return 'Moyenne nationale : $value';
  }

  @override
  String benchStrongest(String subject) {
    return 'Matière la plus forte : $subject';
  }

  @override
  String benchWeakest(String subject) {
    return 'À renforcer face aux autres : $subject';
  }

  @override
  String get winaiUsedSources => 'Sources utilisées';

  @override
  String get winaiCreationsDeleteTitle => 'Supprimer cette création ?';

  @override
  String winaiCreationsDeleteBody(String title) {
    return '« $title » sera supprimé définitivement.';
  }

  @override
  String get authErrTooManyAttempts =>
      'Trop d\'essais de connexion. Attendre quelques minutes avant de réessayer.';

  @override
  String get authErrEmailNotVerified =>
      'L\'adresse e-mail n\'est pas encore vérifiée. Ouvrir le lien reçu par e-mail.';

  @override
  String get authErrAccountInactive =>
      'Ce compte est désactivé. Contacter le support WinPlus.';

  @override
  String get integrationRibbon => 'INTÉGRATION';

  @override
  String get authWelcomeSlide4Title => 'Un catalogue qui s\'enrichit';

  @override
  String get authWelcomeSlide4Subtitle =>
      'BEPC, Probatoire, Baccalauréat et concours d\'entrée : chaque épreuve se lit en ligne, avec son corrigé quand il existe.';

  @override
  String get authWelcomeSlide5Title =>
      'Suivez sa progression, sans être derrière lui';

  @override
  String get authWelcomeSlide5Subtitle =>
      'Résultats, régularité, alertes et bulletin de votre enfant au même endroit. Le suivi d\'un enfant est gratuit.';

  @override
  String get authWelcomeSlide6Title =>
      'Tout votre établissement, au même endroit';

  @override
  String get authWelcomeSlide6Subtitle =>
      'Classes, devoirs, bulletins, emplois du temps et examens blancs : repérez tôt les élèves en difficulté.';

  @override
  String get winaiStudioExam => 'Composer une épreuve';

  @override
  String get winaiToolExam => 'Épreuve complète avec corrigé';

  @override
  String get winaiExamsTitle => 'Mes épreuves';

  @override
  String get winaiExamsEmpty => 'Aucune épreuve pour le moment';

  @override
  String get winaiExamsEmptyHint =>
      'Composez une épreuve depuis l\'atelier : vous la retrouverez ici.';

  @override
  String get winaiExamEmpty => 'Cette épreuve n\'a pas de contenu à afficher';

  @override
  String get winaiExamSubjectHint => 'Ex. : Mathématiques';

  @override
  String get winaiExamSubjectRequired => 'Indiquez la matière.';

  @override
  String get winaiExamClass => 'Classe';

  @override
  String get winaiExamClassHint => 'Ex. : 3e, Tle C';

  @override
  String get winaiExamType => 'Type d\'épreuve';

  @override
  String get winaiExamTypeTest => 'Interrogation';

  @override
  String get winaiExamTypeAssignment => 'Devoir';

  @override
  String get winaiExamTypeTerm => 'Composition';

  @override
  String get winaiExamTypeMock => 'Examen blanc';

  @override
  String get winaiExamDuration => 'Durée';

  @override
  String get winaiExamTotal => 'Barème (points)';

  @override
  String get winaiExamExercises => 'Nombre d\'exercices';

  @override
  String get winaiExamWait =>
      'La génération prend 30 à 50 secondes et compte dans votre budget WinAI.';

  @override
  String get winaiExamBusy =>
      'WinAI compose l\'épreuve : comptez 30 à 50 secondes, gardez cet écran ouvert…';

  @override
  String winaiExamMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String winaiExamOutOf(String points) {
    return 'sur $points';
  }

  @override
  String winaiExamPointsShort(String points) {
    return '$points pt';
  }

  @override
  String winaiExamExercise(int number) {
    return 'Exercice $number';
  }

  @override
  String get winaiExamShowAnswers => 'Afficher le corrigé et le barème';

  @override
  String get winaiExamHideAnswers => 'Masquer le corrigé';

  @override
  String get winaiExamAnswer => 'Corrigé';

  @override
  String get winaiExamScoring => 'Barème';

  @override
  String get studentQuizPendingTitle => 'Résultat en attente';

  @override
  String get studentQuizPendingText =>
      'Tes réponses sont gardées et partiront dès le retour du réseau. Ton score s\'affichera alors dans ton suivi.';

  @override
  String get studentQuizPendingReview =>
      'Certaines réponses seront corrigées par ton professeur : ce score est provisoire.';

  @override
  String get teacherStudentsTabStudents => 'Mes élèves';

  @override
  String get teacherStudentsTabClasses => 'Mes classes';

  @override
  String get teacherStudentsSearch => 'Rechercher un élève ou une classe';

  @override
  String teacherStudentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count élèves',
      one: '1 élève',
      zero: 'Aucun élève',
    );
    return '$_temp0';
  }

  @override
  String get teacherStudentsEmpty => 'Aucun élève pour l\'instant';

  @override
  String get teacherStudentsEmptyHint =>
      'Ajoutez des élèves à une classe, ou invitez-les par une liaison directe.';

  @override
  String get teacherStudentsDirect => 'Lien direct';

  @override
  String get teacherStudentsAddToClass => 'Ajouter à une classe';

  @override
  String teacherStudentsAdded(String name, String klass) {
    return '$name ajouté à $klass';
  }

  @override
  String get teacherStudentsNoOtherClass =>
      'Cet élève est déjà dans toutes vos classes actives.';

  @override
  String get cstatTabLessons => 'Leçons';

  @override
  String get cstatTabStudents => 'Élèves';

  @override
  String get cstatTabPoints => 'Points';

  @override
  String get cstatEnrolled => 'Inscrits';

  @override
  String get cstatAvgCompletion => 'Complétion moyenne';

  @override
  String get cstatAvgQuiz => 'Score moyen des quiz';

  @override
  String get cstatToReview => 'Leçons à revoir';

  @override
  String get cstatDropTitle => 'Là où les élèves décrochent';

  @override
  String cstatDropText(int count, String from, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count élèves de moins',
      one: '1 élève de moins',
    );
    return '$_temp0 entre « $from » et « $to ».';
  }

  @override
  String get cstatPath => 'Parcours leçon par leçon';

  @override
  String cstatLessonOf(int done, int total) {
    return '$done / $total élèves';
  }

  @override
  String get cstatReviewBadge => 'À revoir';

  @override
  String get cstatInactiveTitle => 'Élèves inactifs';

  @override
  String get cstatInactiveHint =>
      'Inscrits qui n\'ont rien fait dans la formation depuis le seuil choisi. WinAI peut leur écrire un message d\'encouragement.';

  @override
  String get cstatThreshold => 'Inactif depuis';

  @override
  String cstatDays(int n) {
    return '$n j';
  }

  @override
  String cstatInactiveDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Inactif depuis $n jours',
      one: 'Inactif depuis 1 jour',
    );
    return '$_temp0';
  }

  @override
  String cstatNoInactive(int n) {
    return 'Aucun élève inactif depuis $n jours.';
  }

  @override
  String get cstatSelectAll => 'Tout sélectionner';

  @override
  String cstatRelaunch(int count) {
    return 'Relancer avec WinAI ($count)';
  }

  @override
  String get cstatRelaunchConfirmTitle => 'Relancer ces élèves ?';

  @override
  String get cstatRelaunchConfirm =>
      'WinAI rédige un message d\'encouragement, envoyé dans la messagerie de chaque élève sélectionné.';

  @override
  String cstatRelaunched(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count élèves relancés',
      one: '1 élève relancé',
      zero: 'Aucun élève relancé',
    );
    return '$_temp0';
  }

  @override
  String get cstatRelaunchMessage => 'Message envoyé';

  @override
  String cstatRelaunchStats(int sent, String rate) {
    String _temp0 = intl.Intl.pluralLogic(
      sent,
      locale: localeName,
      other: '$sent relances envoyées',
      one: '1 relance envoyée',
    );
    return '$_temp0 · $rate % ont repris la formation';
  }

  @override
  String cstatLastActivity(String date) {
    return 'Dernière activité : $date';
  }

  @override
  String get mobileHomeForYouFormal => 'Pour vous';

  @override
  String get tutorStateDraft => 'Brouillon';

  @override
  String get tutorStateOnline => 'En ligne';

  @override
  String get tutorStateVacation => 'En vacances';

  @override
  String get tutorPhotoTitle => 'Photo de profil';

  @override
  String get tutorPhotoHint =>
      'Obligatoire pour publier votre profil : les familles choisissent plus volontiers un répétiteur dont elles voient le visage.';

  @override
  String get tutorPhotoPick => 'Choisir une photo';

  @override
  String get tutorPhotoChange => 'Changer la photo';

  @override
  String get tutorVideoHint =>
      'Une vidéo d\'une minute environ : MP4, WEBM ou MOV, 25 Mo au plus. Vous pouvez aussi coller un lien.';

  @override
  String get tutorVideoUpload => 'Envoyer une vidéo';

  @override
  String get tutorVideoLinkHint => 'Lien vers votre vidéo';

  @override
  String get tutorVideoSent => 'Vidéo envoyée. Enregistrez pour la publier.';

  @override
  String get tutorDiplomaHint =>
      'PDF, JPG, PNG ou WEBP, 10 Mo au plus. L\'équipe WinPlus le vérifie avant d\'afficher le badge « Diplôme vérifié ».';

  @override
  String get tutorDiplomaAttach => 'Joindre mon diplôme';

  @override
  String tutorFileTooBig(int size) {
    return 'Ce fichier dépasse $size Mo.';
  }

  @override
  String get tutorUploadFailed =>
      'L\'envoi a échoué. Vérifiez la connexion, puis réessayez.';

  @override
  String get instAccountGroupSchool => 'Votre établissement';

  @override
  String get instAccountGroupTutoring => 'Tutorat';

  @override
  String get instProfileTitle => 'Fiche de l\'établissement';

  @override
  String get instProfileUnavailable => 'Fiche pas encore disponible';

  @override
  String get instProfileUnavailableHint =>
      'La modification de la fiche arrive avec la prochaine mise à jour de WinPlus.';

  @override
  String get instProfileNotLinked => 'Compte non rattaché à un établissement';

  @override
  String instProfileCode(String code) {
    return 'Code $code';
  }

  @override
  String get instProfileLogoPick => 'Ajouter un logo';

  @override
  String get instProfileLogoChange => 'Changer le logo';

  @override
  String get instProfileIdentity => 'Identité';

  @override
  String get instProfileName => 'Nom de l\'établissement';

  @override
  String get instProfileNameHint =>
      'Un changement de nom est vérifié par l\'équipe WinPlus avant d\'être appliqué.';

  @override
  String get instProfileType => 'Type d\'établissement';

  @override
  String get instProfileContact => 'Coordonnées';

  @override
  String get instProfileCity => 'Ville';

  @override
  String get instProfileRegion => 'Région';

  @override
  String get instProfileAddress => 'Adresse';

  @override
  String get instProfilePhone => 'Téléphone';

  @override
  String get instProfileEmail => 'E-mail de contact';

  @override
  String get instProfileTeaching => 'Enseignement';

  @override
  String get instProfileCycles => 'Cycles';

  @override
  String get instProfileSubsystem => 'Sous-système';

  @override
  String get instProfileTeachingKind => 'Type d\'enseignement';

  @override
  String get instProfileStudents => 'Nombre d\'élèves (estimation)';

  @override
  String get instProfileGoals => 'Vos objectifs avec WinPlus';

  @override
  String get instProfileCityRequired =>
      'Indiquez la ville de l\'établissement.';

  @override
  String get instProfileCycleRequired => 'Choisissez au moins un cycle.';

  @override
  String get instProfileNoChange => 'Aucune modification à enregistrer.';

  @override
  String get instProfileSaved => 'Fiche enregistrée.';

  @override
  String get instProfileNameRequested =>
      'Votre demande de changement de nom a été envoyée à l\'équipe WinPlus.';

  @override
  String get instTypePrimary => 'École primaire';

  @override
  String get instTypeCollege => 'Collège';

  @override
  String get instTypeLycee => 'Lycée';

  @override
  String get instTypeTechnical => 'Lycée technique';

  @override
  String get instTypeUniversity => 'Université';

  @override
  String get instTypeGrandeEcole => 'Grande école';

  @override
  String get instTypeTraining => 'Centre de formation';

  @override
  String get instTypeExamPrep => 'Centre de préparation aux concours';

  @override
  String get instCyclePrimary => 'Primaire';

  @override
  String get instCycleSecondary => 'Secondaire';

  @override
  String get instCycleHigher => 'Supérieur';

  @override
  String get instCycleExams => 'Concours';

  @override
  String get instSubsystemFr => 'Francophone';

  @override
  String get instSubsystemEn => 'Anglophone';

  @override
  String get instSubsystemBilingual => 'Bilingue';

  @override
  String get instTeachingGeneral => 'Général';

  @override
  String get instTeachingTechnical => 'Technique';

  @override
  String get instTeachingBoth => 'Général et technique';

  @override
  String get instGoalTracking => 'Suivre les élèves';

  @override
  String get instGoalExams => 'Préparer les examens';

  @override
  String get instGoalHomework => 'Gérer les devoirs';

  @override
  String get instGoalParents => 'Informer les parents';

  @override
  String get instGoalTeachers => 'Outiller les enseignants';

  @override
  String get instGoalGuidance => 'Orienter les élèves';

  @override
  String get tutorMissingSubjects => 'Matières';

  @override
  String get tutorMissingLevels => 'Niveaux';

  @override
  String get tutorMissingMode => 'Mode d\'intervention';

  @override
  String get tutorMissingRate => 'Tarif';

  @override
  String get tutorMissingAvailability => 'Disponibilités';

  @override
  String get tutorNotListed =>
      'Votre profil n\'apparaît plus dans la recherche : complétez les éléments obligatoires ci-dessous pour y revenir.';

  @override
  String get tutorDeactivate => 'Retirer mon profil de la recherche';

  @override
  String get tutorDeactivateTitle => 'Retirer votre profil ?';

  @override
  String get tutorDeactivateBody =>
      'Vous ne serez plus proposé aux familles. Les séances déjà réservées sont maintenues. Vous pourrez republier votre profil à tout moment.';

  @override
  String get tutorDeactivateConfirm => 'Retirer';

  @override
  String get tutorDeactivated => 'Profil retiré de la recherche.';

  @override
  String studentCourseCurriculumSummaryNoDuration(
    Object lessons,
    Object sections,
  ) {
    return '$sections sections · $lessons leçons';
  }

  @override
  String studentSessionHistoryLineNoDuration(Object date, Object score) {
    return '$score · $date';
  }

  @override
  String studentQuizMetaNoDuration(Object count) {
    return '$count questions';
  }

  @override
  String studentGroupsRankLineNoDuration(Object quizzes) {
    return '$quizzes quiz réussis';
  }

  @override
  String get tutoringPickSubjectTitle => 'Choisir une matière';

  @override
  String get tutoringPickLevelTitle => 'Choisir un niveau';

  @override
  String get tutoringRefSearch => 'Rechercher dans la liste';

  @override
  String get tutoringRefEmpty => 'Aucun élément ne correspond.';

  @override
  String get tutoringMoreSubjects => 'Autres matières';

  @override
  String get tutoringMoreLevels => 'Autres niveaux';

  @override
  String get tutoringSortFilter => 'Trier et filtrer';

  @override
  String get tutoringSortBy => 'Trier par';

  @override
  String get tutoringSortRelevance => 'Pertinence';

  @override
  String get tutoringSortPriceAsc => 'Tarif croissant';

  @override
  String get tutoringSortPriceDesc => 'Tarif décroissant';

  @override
  String get tutoringSortNextSlot => 'Disponibilité la plus proche';

  @override
  String get tutoringMaxRate => 'Tarif maximum par heure';

  @override
  String get tutoringAnyRate => 'Tous les tarifs';

  @override
  String tutoringMaxRateValue(String amount) {
    return 'Jusqu\'à $amount XAF';
  }

  @override
  String get tutoringMinRating => 'Note minimale';

  @override
  String get tutoringAnyRating => 'Toutes les notes';

  @override
  String tutoringMinRatingValue(String rating) {
    return '$rating et plus';
  }

  @override
  String get tutoringShowResults => 'Voir les résultats';

  @override
  String tutoringRatingShort(String rating, int count) {
    return '$rating ($count avis)';
  }

  @override
  String get tutoringNewTutor => 'Nouveau sur WinPlus';

  @override
  String tutoringNextSlot(String when) {
    return 'Prochain créneau : $when';
  }

  @override
  String get tutoringExperienced => 'Expérimenté';

  @override
  String get tutoringHighlyResponsive => 'Très réactif';

  @override
  String get tutoringZonesTitle => 'Zones d\'intervention';

  @override
  String get tutoringWatchVideo => 'Regarder la vidéo de présentation';

  @override
  String get tutoringVideoOpenError => 'Impossible d\'ouvrir la vidéo.';

  @override
  String get instLicenseTeacherSeats => 'Places enseignants';

  @override
  String instLicenseUsedOf(String used, String total) {
    return '$used sur $total';
  }

  @override
  String get instLicenseAiBudgetLabel => 'Budget WinAI utilisé';

  @override
  String instLicenseDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Il reste $n jours',
      one: 'Il reste 1 jour',
      zero: 'Dernier jour de la licence',
    );
    return '$_temp0';
  }

  @override
  String get instLicenseAutoRenewTitle => 'Renouvellement automatique';

  @override
  String instLicenseRenewOn(String date, String amount) {
    return 'Le $date, $amount XAF seront prélevés sur le portefeuille de l\'établissement.';
  }

  @override
  String instLicenseRenewOnNoAmount(String date) {
    return 'Le $date, la licence sera renouvelée par le portefeuille de l\'établissement.';
  }

  @override
  String instLicenseRenewOff(String date) {
    return 'Sans renouvellement, la licence s\'arrête le $date.';
  }

  @override
  String instLicenseWalletBalance(String amount) {
    return 'Solde du portefeuille : $amount XAF';
  }

  @override
  String instLicenseWalletShort(String amount) {
    return 'Solde insuffisant pour le renouvellement : il manque $amount XAF. Rechargez le portefeuille avant l\'échéance.';
  }

  @override
  String get liveStartNow => 'Démarrer un cours maintenant';

  @override
  String get livePlan => 'Planifier un cours';

  @override
  String get liveStartDialogTitle => 'Démarrer un cours';

  @override
  String get liveStartFieldLabel => 'Titre du cours';

  @override
  String get liveStartFieldHint => 'Ex. : Révision des suites';

  @override
  String get liveStartGo => 'Démarrer';

  @override
  String get liveStartDefaultTitle => 'Cours en direct';

  @override
  String get liveStartError => 'Le cours n\'a pas pu être créé. Réessayez.';

  @override
  String get liveEmptyHintHost =>
      'Démarrez un cours maintenant ou planifiez-le : vos élèves le rejoindront depuis cette page.';

  @override
  String get liveEmptyHintFormal =>
      'Les séances en direct et les tutorats en ligne apparaîtront ici.';

  @override
  String get reviewsReply => 'Répondre';

  @override
  String get reviewsEditReply => 'Modifier ma réponse';

  @override
  String get reviewsReplyTitle => 'Répondre à l\'avis';

  @override
  String get reviewsReplyHint => 'Votre réponse';

  @override
  String get reviewsReplyPublic =>
      'Votre réponse s\'affiche sous l\'avis, sur votre fiche publique.';

  @override
  String get reviewsReplySend => 'Publier la réponse';

  @override
  String get reviewsReplySent => 'Réponse publiée.';

  @override
  String get instRiskNoQuiz => 'Pas encore de quiz';

  @override
  String get studentProfileCurrentPassword => 'Mot de passe actuel';

  @override
  String get studentProfileDeleted => 'Ton compte a été supprimé.';

  @override
  String get liveChildrenTitle => 'Séances de mes enfants';

  @override
  String get liveEmptyHintParent =>
      'Les cours en direct et les tutorats en ligne de vos enfants apparaîtront ici, en consultation.';

  @override
  String get studentCoachTitle => 'Coach d\'examen';

  @override
  String get anaFilterClass => 'Filtrer par classe';

  @override
  String get anaAllClasses => 'Toutes les classes';

  @override
  String get anaPeriodWeek => '7 jours';

  @override
  String get anaPeriodMonth => '30 jours';

  @override
  String get anaPeriodTerm => 'Trimestre';

  @override
  String get anaPeriodYear => 'Année';

  @override
  String get anaPartial =>
      'Seuls les chiffres du mois sont disponibles pour le moment. Les analyses détaillées arrivent avec la prochaine mise à jour du serveur.';

  @override
  String get anaEnrolled => 'Élèves inscrits';

  @override
  String anaEnrolledNever(int count) {
    return 'Inscrits, dont $count jamais connectés';
  }

  @override
  String get anaActive => 'Élèves actifs sur la période';

  @override
  String anaActiveOf(int active, int total) {
    return '$active sur $total';
  }

  @override
  String get anaAvgScore => 'Moyenne aux quiz';

  @override
  String get anaQuizzes => 'Quiz faits';

  @override
  String get anaNoActivityTitle => 'Pas encore d\'activité';

  @override
  String get anaNoActivityHint =>
      'Attribuez des ressources à vos classes : les résultats de vos élèves apparaîtront ici.';

  @override
  String get anaNoActivityPeriod => 'Aucun élève actif sur la période.';

  @override
  String anaActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count élèves actifs',
      one: '1 élève actif',
      zero: 'aucun élève actif',
    );
    return '$_temp0';
  }

  @override
  String get anaRiskTitle => 'Élèves à risque';

  @override
  String get anaRiskNone => 'Aucun élève à risque sur la période.';

  @override
  String anaRiskCritical(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count critiques',
      one: '1 critique',
    );
    return '$_temp0';
  }

  @override
  String anaRiskModerate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modérés',
      one: '1 modéré',
    );
    return '$_temp0';
  }

  @override
  String get anaWeeklyTitle => 'Élèves actifs par semaine';

  @override
  String get anaByClass => 'Résultats par classe';

  @override
  String anaClassMeta(int active, int students) {
    return '$active actifs sur $students élèves';
  }

  @override
  String get anaBySubject => 'Résultats par matière';

  @override
  String anaSubjectMeta(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count quiz',
      one: '1 quiz',
    );
    return '$_temp0';
  }

  @override
  String get anaContentTitle => 'Activité des contenus';

  @override
  String get anaDownloads => 'Téléchargements';

  @override
  String get anaHomework => 'Devoirs rendus';

  @override
  String anaHomeworkValue(int submitted, int given) {
    return '$submitted rendus · $given donnés';
  }

  @override
  String get anaMockExams => 'Examens blancs passés';

  @override
  String get anaPlanHint =>
      'WinAI propose des actions prioritaires à partir de ces résultats.';

  @override
  String get anaMore => 'Pour aller plus loin';

  @override
  String get anaReports => 'Rapports';

  @override
  String get studentSessionTopic => 'Sujet de la séance';

  @override
  String teacherCorrectionSubmittedOn(Object date) {
    return 'Rendue le $date';
  }

  @override
  String teacherCorrectionWaitingDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'en attente depuis $count jours',
      one: 'en attente depuis 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get teacherCorrectionUrgent => 'Urgent';

  @override
  String get teacherCorrectionOpenFile => 'Ouvrir le fichier rendu';

  @override
  String get teacherCorrectionOpenFileError =>
      'Impossible d\'ouvrir le fichier.';

  @override
  String get teacherCorrectionStudentWork => 'Copie de l\'élève';

  @override
  String get teacherCorrectionNoWork =>
      'La copie ne contient ni texte ni fichier.';

  @override
  String teacherCorrectionScale(Object max) {
    return 'Note sur $max';
  }

  @override
  String studentHubBadgesCount(Object total, Object unlocked) {
    return '$unlocked sur $total débloqués';
  }

  @override
  String studentHubCertificatesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count certificats',
      one: '1 certificat',
      zero: 'Aucun certificat pour l\'instant',
    );
    return '$_temp0';
  }

  @override
  String studentHubGroupsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groupes',
      one: '1 groupe',
      zero: 'Aucun groupe pour l\'instant',
    );
    return '$_temp0';
  }

  @override
  String parentPortfolioPeriod(Object period) {
    return 'Période couverte : $period';
  }

  @override
  String get settingsDeleteBody =>
      'Cette action est irréversible. Toutes les données du compte seront perdues.';

  @override
  String get settingsDeleted => 'Compte supprimé.';

  @override
  String get tutoringTrialTitle => 'Séance d\'essai';

  @override
  String get tutoringTrialFreeHint =>
      'Première rencontre avec ce répétiteur : gratuite, 60 minutes au plus.';

  @override
  String tutoringTrialPriceHint(String amount) {
    return 'Première rencontre avec ce répétiteur : $amount XAF, 60 minutes au plus.';
  }

  @override
  String get tutoringTrialLimits =>
      'L\'essai dure 60 minutes au plus et concerne un seul élève.';

  @override
  String tutoringTrialInsteadOf(String amount) {
    return 'Au lieu de $amount XAF pour cette séance.';
  }

  @override
  String get tutoringTrialSend => 'Envoyer la demande d\'essai';

  @override
  String get tutoringTrialSent => 'Demande envoyée : en attente du répétiteur';

  @override
  String get tutoringTrialMustAccept =>
      'Le répétiteur doit accepter la demande. Une notification arrive dès sa réponse. Aucun paiement n\'a été fait.';

  @override
  String get tutoringLocationLabel => 'Lieu de la séance';

  @override
  String get tutoringLocationHint => 'Quartier, rue et un repère';

  @override
  String get tutoringLocationNoteLabel => 'Précision (facultatif)';

  @override
  String get tutoringLocationNoteHint => 'Étage, portail, personne à demander';

  @override
  String get tutoringLocationRequired =>
      'Le lieu de la séance est à indiquer : quartier, rue et un repère.';

  @override
  String get tutoringLocationTutorHome =>
      'La séance a lieu chez le répétiteur, dans le quartier indiqué sur son profil.';

  @override
  String get signOutBodyFormal =>
      'Vous serez redirigé vers l\'écran de connexion.';

  @override
  String get authTwoFactorTitle => 'Vérification en deux étapes';

  @override
  String get authTwoFactorSubtitle =>
      'Saisir le code à 6 chiffres affiché par l\'application d\'authentification, ou un code de secours.';

  @override
  String get authTwoFactorCode => 'Code';

  @override
  String get authTwoFactorVerify => 'Vérifier';

  @override
  String get authTwoFactorInvalid => 'Code incorrect.';

  @override
  String authTwoFactorAttemptsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count essais.',
      one: 'Encore 1 essai.',
    );
    return '$_temp0';
  }

  @override
  String get authTwoFactorBackupHint =>
      'Plus d\'accès à l\'application ? Un code de secours (8 caractères) fonctionne une seule fois.';

  @override
  String get twoFaTitle => 'Double authentification';

  @override
  String get twoFaIntro =>
      'À chaque connexion, un code de l\'application d\'authentification (Google Authenticator, Microsoft Authenticator…) est demandé en plus du mot de passe.';

  @override
  String get twoFaEnabled => 'Activée';

  @override
  String twoFaEnabledSince(Object date) {
    return 'Activée depuis le $date';
  }

  @override
  String get twoFaDisabled => 'Désactivée';

  @override
  String twoFaBackupLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count codes de secours restants',
      one: '1 code de secours restant',
      zero: 'Plus aucun code de secours',
    );
    return '$_temp0';
  }

  @override
  String get twoFaEnable => 'Activer';

  @override
  String get twoFaStep1 =>
      '1. Ajouter WinPlus dans l\'application d\'authentification';

  @override
  String get twoFaOpenApp => 'Ouvrir l\'application d\'authentification';

  @override
  String get twoFaKeyLabel => 'Ou saisir cette clé à la main :';

  @override
  String get twoFaCopyKey => 'Copier la clé';

  @override
  String get twoFaKeyCopied => 'Clé copiée.';

  @override
  String get twoFaQrHint => 'Depuis un autre appareil, scanner ce QR code.';

  @override
  String get twoFaStep2 => '2. Saisir le code à 6 chiffres affiché';

  @override
  String get twoFaConfirm => 'Confirmer l\'activation';

  @override
  String get twoFaBackupTitle => 'Codes de secours';

  @override
  String get twoFaBackupHint =>
      'Chaque code sert une seule fois, si l\'application n\'est plus accessible. Ils ne seront plus affichés : à copier et garder en lieu sûr.';

  @override
  String get twoFaCopyCodes => 'Copier les codes';

  @override
  String get twoFaCopied => 'Codes copiés.';

  @override
  String get twoFaDone => 'C\'est noté';

  @override
  String get twoFaNewCodes => 'Nouveaux codes de secours';

  @override
  String get twoFaDisable => 'Désactiver';

  @override
  String get twoFaPasswordLabel => 'Mot de passe (sauf compte Google)';

  @override
  String get twoFaCodeLabel => 'Code de l\'application ou de secours';

  @override
  String get twoFaAppCodeLabel => 'Code de l\'application';

  @override
  String get twoFaError =>
      'Opération impossible pour le moment. Merci de réessayer.';

  @override
  String get twoFaReminderTitle => 'Protéger le compte';

  @override
  String get twoFaReminderText =>
      'La double authentification ajoute un code de l\'application d\'authentification au mot de passe. Elle reste facultative.';

  @override
  String get twoFaReminderLater => 'Plus tard';

  @override
  String get meetingsTitle => 'Rendez-vous';

  @override
  String get meetingsTeacherEntry => 'Rendez-vous avec les parents';

  @override
  String get meetingsParentIntro =>
      'Rencontrez les enseignants de vos enfants : choisissez un créneau libre, sur place, par téléphone ou dans la visio WinPlus.';

  @override
  String get meetingsTeacherIntro =>
      'Publiez vos créneaux de rencontre : les parents de vos élèves réservent eux-mêmes et vous êtes prévenu.';

  @override
  String get meetingsUpcoming => 'Rendez-vous à venir';

  @override
  String get meetingsNone => 'Aucun rendez-vous à venir.';

  @override
  String meetingsParentOf(String parent, String child) {
    return '$parent, parent de $child';
  }

  @override
  String meetingsTeacherFor(String teacher, String child) {
    return '$teacher, pour $child';
  }

  @override
  String get meetingsModePresentiel => 'Sur place';

  @override
  String get meetingsModeVisio => 'Visio';

  @override
  String get meetingsModeTelephone => 'Téléphone';

  @override
  String get meetingsJoin => 'Rejoindre la visio';

  @override
  String get meetingsJoinHint =>
      'La salle WinPlus ouvre 15 minutes avant le rendez-vous.';

  @override
  String get meetingsCancel => 'Annuler le rendez-vous';

  @override
  String get meetingsCancelTitle => 'Annuler ce rendez-vous ?';

  @override
  String meetingsCancelBody(String when) {
    return 'Le rendez-vous du $when sera annulé et l\'autre personne prévenue.';
  }

  @override
  String get meetingsCancelled => 'Rendez-vous annulé.';

  @override
  String get meetingsKeep => 'Garder';

  @override
  String get meetingsError => 'L\'opération n\'a pas abouti. Réessayez.';

  @override
  String get meetingsPublishTitle => 'Publier des créneaux';

  @override
  String get meetingsDuration => 'Durée';

  @override
  String get meetingsCount => 'Nombre de créneaux';

  @override
  String get meetingsPlace => 'Lieu';

  @override
  String get meetingsPlaceHint => 'Salle 12, bâtiment B';

  @override
  String get meetingsPhone => 'Numéro à appeler';

  @override
  String get meetingsVisioNote =>
      'La rencontre se tient dans la visio WinPlus : aucun lien à fournir.';

  @override
  String meetingsRange(int count, int duration, String from, String to) {
    return '$count × $duration min, de $from à $to';
  }

  @override
  String get meetingsPublish => 'Publier';

  @override
  String get meetingsPublished => 'Créneaux publiés.';

  @override
  String get meetingsMySlots => 'Mes créneaux';

  @override
  String get meetingsNoSlot => 'Aucun créneau publié.';

  @override
  String get meetingsFree => 'Libre';

  @override
  String get meetingsRemove => 'Retirer';

  @override
  String get meetingsRemoveTitle => 'Retirer ce créneau ?';

  @override
  String meetingsRemoveBooked(String parent) {
    return '$parent a réservé ce créneau : le rendez-vous sera annulé et le parent prévenu.';
  }

  @override
  String get meetingsChildTeachers => 'Enseignants de mes enfants';

  @override
  String get meetingsNoTeacher => 'Aucun enseignant trouvé';

  @override
  String get meetingsNoTeacherText =>
      'Les enseignants apparaissent quand votre enfant est inscrit dans une classe de son établissement sur WinPlus.';

  @override
  String meetingsFreeSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count créneaux libres',
      one: '1 créneau libre',
      zero: 'Aucun créneau libre',
    );
    return '$_temp0';
  }

  @override
  String meetingsFrom(String day) {
    return ', dès le $day';
  }

  @override
  String meetingsWith(String name) {
    return 'Rendez-vous avec $name';
  }

  @override
  String get meetingsChooseSlot => 'Choisissez un créneau.';

  @override
  String get meetingsNoFree => 'Aucun créneau libre pour l\'instant';

  @override
  String get meetingsNoFreeText =>
      'Revenez plus tard ou écrivez à l\'enseignant.';

  @override
  String get meetingsFor => 'Pour';

  @override
  String get meetingsTopic => 'Sujet (facultatif)';

  @override
  String get meetingsTopicHint => 'Résultats du trimestre, comportement…';

  @override
  String get meetingsBook => 'Réserver';

  @override
  String meetingsBooked(String when) {
    return 'Rendez-vous réservé le $when.';
  }

  @override
  String get instTypeTutoringGroup => 'Groupe de tutorat';

  @override
  String get instModeTitle => 'Quel établissement dirigez-vous ?';

  @override
  String get instModeHint =>
      'Votre espace s\'adapte à votre façon de travailler : vocabulaire, menus et premiers pas.';

  @override
  String get instModeSchool => 'Établissement scolaire';

  @override
  String get instModeSchoolHint => 'Classes, année scolaire, bulletins';

  @override
  String get instModePrepa => 'Cours de prépa';

  @override
  String get instModePrepaHint => 'Sessions vers un examen ou un concours';

  @override
  String get instModeTutoring => 'Groupe de tutorat';

  @override
  String get instModeTutoringHint => 'Petits groupes suivis par un tuteur';

  @override
  String get instOnbTypeLabel => 'Précisez';

  @override
  String get instOnbStepSchool => 'Établissement';

  @override
  String get instOnbStepTeaching => 'Enseignement';

  @override
  String get instOnbCyclesTitle => 'Quels cycles accueillez-vous ?';

  @override
  String get instOnbCyclesHint =>
      'Plusieurs choix possibles. Le sous-système règle les examens (BEPC, BAC ou GCE).';

  @override
  String get instOnbCreated =>
      'Votre espace est créé. L\'équipe WinPlus vérifie votre établissement, en général sous 24 h : en attendant, tout fonctionne, mais il n\'apparaît pas encore dans le réseau WinPlus.';

  @override
  String get instOnbExists =>
      'Un établissement de ce nom existe déjà dans cette ville : l\'équipe WinPlus vérifie qu\'il s\'agit bien du vôtre et rattache votre compte, en général sous 24 h.';

  @override
  String get instUnverifiedTitle => 'Établissement en cours de vérification';

  @override
  String get instUnverifiedText =>
      'L\'équipe WinPlus vérifie votre établissement, en général sous 24 h. Tout fonctionne déjà ; il apparaîtra dans le réseau WinPlus une fois vérifié.';

  @override
  String get instCodeTitle => 'J\'ai un code d\'établissement';

  @override
  String get instCodeHint =>
      'Saisissez le code personnel remis par votre école, votre prépa ou votre groupe de tutorat.';

  @override
  String get instCodeLabel => 'Code d\'établissement';

  @override
  String get instCodeSubmit => 'Valider le code';

  @override
  String get instCodeError =>
      'Code non reconnu. Vérifiez-le auprès de votre établissement.';

  @override
  String instCodeStudentDone(String institution, String group) {
    return 'Bienvenue chez $institution ! Vous êtes inscrit(e) dans $group.';
  }

  @override
  String instCodeParentDone(String student, String institution) {
    return 'Vous êtes relié(e) à $student ($institution).';
  }

  @override
  String get instStartTitleSchool => 'Démarrer avec votre école';

  @override
  String get instStartTitlePrepa => 'Démarrer avec votre prépa';

  @override
  String get instStartTitleTutoring => 'Démarrer avec votre groupe de tutorat';

  @override
  String get instStartProfile => 'Compléter la fiche de l\'établissement';

  @override
  String get instStartGroupsSchool => 'Créer vos classes';

  @override
  String get instStartGroupsPrepa =>
      'Créer vos sessions (une par examen ou concours)';

  @override
  String get instStartGroupsTutoring => 'Créer vos groupes';

  @override
  String get instStartStudents => 'Inscrire vos élèves';

  @override
  String get instStartStudentsPrepa => 'Inscrire vos candidats';

  @override
  String get instStartTeachers => 'Inviter vos enseignants';

  @override
  String get instStartTeachersPrepa => 'Inviter vos formateurs';

  @override
  String get instStartTimetable => 'Faire l\'emploi du temps';

  @override
  String get instStartTimetableTutoring => 'Planifier les séances';

  @override
  String get instStartHomework => 'Donner un premier devoir';

  @override
  String get instStartMockExams => 'Programmer un examen blanc';

  @override
  String get instStartLicense => 'Démarrer l\'essai ou la licence';

  @override
  String instStartProgress(int done, int total) {
    return '$done étape(s) sur $total';
  }

  @override
  String get parentSchoolWorkDone => 'Fait';

  @override
  String get parentSchoolWorkMissing => 'Non rendu';

  @override
  String get parentSchoolWorkPending => 'À faire';

  @override
  String get parentSchoolWorkExamUpcoming => 'À venir';

  @override
  String get parentSchoolWorkExamOpen => 'En cours';

  @override
  String get parentSchoolWorkExamSubmitted => 'Rendu';

  @override
  String get parentSchoolWorkExamMissed => 'Manqué';

  @override
  String parentSchoolWorkTitle(String name) {
    return 'Séances, devoirs et examens blancs de $name';
  }

  @override
  String parentSchoolWorkDue(String date) {
    return 'à rendre le $date';
  }

  @override
  String parentSchoolWorkDoneScore(int pct) {
    return 'Fait · $pct %';
  }

  @override
  String parentSchoolWorkExamOn(String date) {
    return 'le $date';
  }

  @override
  String parentSchoolWorkExamResult(int pct, String rank, String total) {
    return '$pct % · ${rank}e sur $total';
  }

  @override
  String get clsTitle => 'Séances et appel';

  @override
  String get clsCreate => 'Planifier une séance';

  @override
  String get clsSchedule => 'Planifier';

  @override
  String get clsEmptyTitle => 'Aucune séance planifiée';

  @override
  String get clsEmptyText =>
      'Planifiez la première séance de vos groupes : une seule fois ou chaque semaine à la même heure.';

  @override
  String get clsUpcoming => 'Séances à venir';

  @override
  String get clsNoUpcoming => 'Aucune séance à venir.';

  @override
  String get clsPast => 'Séances passées';

  @override
  String clsMinutes(int count) {
    return '$count min';
  }

  @override
  String clsCounts(int present, int absent) {
    return '$present présent(s), $absent absent(s)';
  }

  @override
  String get clsNotTaken => 'Appel à faire';

  @override
  String get clsReportSent => 'compte rendu envoyé';

  @override
  String get clsGroup => 'Groupe';

  @override
  String get clsWhen => 'Date et heure';

  @override
  String get clsChooseDate => 'Choisir la date et l\'heure';

  @override
  String get clsDuration => 'Durée';

  @override
  String get clsTopic => 'Thème (facultatif)';

  @override
  String get clsRepeat => 'Répétition';

  @override
  String get clsOnce => 'Une seule fois';

  @override
  String clsWeeks(int count) {
    return '$count semaines';
  }

  @override
  String get clsNeedGroup => 'Choisissez le groupe.';

  @override
  String get clsNeedDate => 'Choisissez la date et l\'heure.';

  @override
  String clsCreated(int count) {
    return '$count séance(s) planifiée(s).';
  }

  @override
  String get clsSheetTitle => 'Séance';

  @override
  String get clsAttendance => 'Appel';

  @override
  String get clsPresent => 'Présent';

  @override
  String get clsLate => 'En retard';

  @override
  String get clsAbsent => 'Absent';

  @override
  String get clsExcused => 'Excusé';

  @override
  String get clsNotePlaceholder =>
      'Observation (facultative, transmise aux parents)';

  @override
  String get clsNoStudents => 'Aucun élève dans ce groupe';

  @override
  String get clsNoStudentsText =>
      'Les élèves y entrent quand ils confirment leur rattachement ou saisissent leur code.';

  @override
  String get clsSaveAttendance => 'Enregistrer l\'appel';

  @override
  String get clsAttendanceSaved => 'Appel enregistré.';

  @override
  String clsAttendanceSavedNotified(int count) {
    return 'Appel enregistré ; parents prévenus de $count absence(s).';
  }

  @override
  String get clsReportTitle => 'Compte rendu';

  @override
  String get clsReportSub =>
      'Ce qui a été vu et le travail donné, envoyés aux parents des élèves du groupe.';

  @override
  String clsReportSentOn(String date) {
    return 'Envoyé aux parents le $date';
  }

  @override
  String get clsReportLabel => 'Ce qui a été vu';

  @override
  String get clsHomeworkLabel => 'Travail pour la prochaine séance';

  @override
  String get clsSaveReport => 'Enregistrer le compte rendu';

  @override
  String get clsSend => 'Envoyer aux parents';

  @override
  String get clsSendTitle => 'Envoyer le compte rendu ?';

  @override
  String get clsSendText =>
      'Les parents des élèves du groupe sont prévenus et lisent le compte rendu, avec la présence et l\'observation de leur enfant. Il ne pourra être envoyé qu\'une fois.';

  @override
  String get clsReportSaved => 'Compte rendu enregistré.';

  @override
  String get clsReportSentToast => 'Compte rendu envoyé aux parents.';

  @override
  String get clsRemove => 'Retirer la séance';

  @override
  String get clsRemoveText =>
      'La séance, son appel et son compte rendu sont retirés.';

  @override
  String get parentSessionNext => 'Prochaine séance';

  @override
  String parentSessionNote(String note) {
    return 'Observation : $note';
  }

  @override
  String parentSessionReport(String text) {
    return 'Vu en séance : $text';
  }

  @override
  String parentSessionHomework(String text) {
    return 'À faire : $text';
  }

  @override
  String get ttbTitle => 'Emploi du temps';

  @override
  String get ttbMyTitle => 'Mon emploi du temps';

  @override
  String get ttbChildTitle => 'Emploi du temps des enfants';

  @override
  String get ttbTeacherTitle => 'Mes cours de la semaine';

  @override
  String get ttbNoClassTitle => 'Aucune classe';

  @override
  String get ttbNoClassText =>
      'Créez d\'abord une classe : son emploi du temps se remplit ici.';

  @override
  String get ttbEmptyTitle => 'Emploi du temps vide';

  @override
  String get ttbEmptyText =>
      'Ajoutez les cours de la semaine : les élèves et l\'enseignant reçoivent un rappel avant chaque cours.';

  @override
  String get ttbMineEmptyTitle => 'Aucun cours prévu';

  @override
  String get ttbMineEmptyText =>
      'L\'emploi du temps apparaît ici quand votre établissement l\'a rempli.';

  @override
  String get ttbAdd => 'Ajouter un cours';

  @override
  String get ttbEditTitle => 'Modifier le cours';

  @override
  String get ttbDay => 'Jour';

  @override
  String get ttbStart => 'Début';

  @override
  String get ttbEnd => 'Fin';

  @override
  String get ttbSubject => 'Matière';

  @override
  String get ttbTeacher => 'Enseignant';

  @override
  String get ttbNoTeacher => 'Non précisé';

  @override
  String get ttbRoom => 'Salle (facultatif)';

  @override
  String ttbRoomOf(String room) {
    return 'salle $room';
  }

  @override
  String get ttbNeedSubject => 'Choisissez la matière.';

  @override
  String get ttbBadTimes => 'L\'heure de fin doit suivre l\'heure de début.';

  @override
  String get ttbSaved => 'Cours enregistré.';

  @override
  String get ttbSaveError => 'Enregistrement impossible.';

  @override
  String get ttbDeleteTitle => 'Retirer ce cours ?';

  @override
  String ttbDeleteText(String subject, String day, String start, String end) {
    return '$subject, $day de $start à $end.';
  }

  @override
  String get ttbToday => 'Aujourd\'hui';

  @override
  String get ttbLive => 'En cours';

  @override
  String get lbkTitle => 'Cahier de textes';

  @override
  String get lbkNoClassTitle => 'Aucune classe';

  @override
  String get lbkTeacherNoClass =>
      'Vous n\'êtes affecté à aucune classe d\'établissement. L\'établissement vous ajoute à ses classes depuis son espace.';

  @override
  String get lbkInstitutionNoClass =>
      'Créez d\'abord une classe et affectez-y un enseignant.';

  @override
  String get lbkEmptyTitle => 'Cahier de textes vide';

  @override
  String get lbkEmptyWrite =>
      'Notez ce qui a été fait en cours et le travail à faire : élèves et parents le voient tout de suite.';

  @override
  String get lbkEmptyRead =>
      'Les enseignants de cette classe n\'ont encore rien noté.';

  @override
  String get lbkMineEmptyText =>
      'Les cours et le travail à faire notés par les enseignants apparaissent ici.';

  @override
  String get lbkAdd => 'Nouvelle séance';

  @override
  String get lbkEditTitle => 'Modifier la séance';

  @override
  String get lbkLessonDate => 'Date du cours';

  @override
  String get lbkContent => 'Ce qui a été fait';

  @override
  String get lbkHomework => 'Travail à faire (facultatif)';

  @override
  String get lbkDue => 'Pour le';

  @override
  String get lbkNoDue => 'Sans date';

  @override
  String get lbkNeedContent => 'Décrivez ce qui a été fait en cours.';

  @override
  String get lbkSaved => 'Séance enregistrée.';

  @override
  String get lbkTodo => 'À faire';

  @override
  String get lbkRecent => 'Derniers cours';

  @override
  String lbkForDay(String day) {
    return 'pour le $day';
  }

  @override
  String get lbkDeleteTitle => 'Supprimer cette séance ?';

  @override
  String get lbkDeleteText =>
      'Elle disparaît du cahier de textes des élèves et des parents.';

  @override
  String get prepExamTarget => 'Examen visé';

  @override
  String get prepExamNone => 'Aucun examen';

  @override
  String get prepConcours => 'Concours du calendrier';

  @override
  String get prepConcoursEmpty =>
      'Aucun concours à venir dans le calendrier : indiquez la date.';

  @override
  String get prepExamDate => 'Date de l\'examen';

  @override
  String get prepChooseDate => 'Choisir la date';

  @override
  String get prepNeedDate => 'Indiquez la date de l\'examen.';

  @override
  String get prepSave => 'Enregistrer';

  @override
  String get prepSaved => 'Examen visé enregistré.';

  @override
  String get prepNoExam => 'Examen à préciser';

  @override
  String prepDaysLeft(int count) {
    return 'J-$count';
  }

  @override
  String get prepExamToday => 'Jour de l\'examen';

  @override
  String get prepExamPast => 'Examen passé';

  @override
  String prepCandidates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count candidats',
      one: '1 candidat',
    );
    return '$_temp0';
  }

  @override
  String get prepCoach => 'Préparer avec le Coach d\'examen';

  @override
  String get pcTitle => 'Concours blancs';

  @override
  String get pcNew => 'Nouveau concours blanc';

  @override
  String get pcEmptyTitle => 'Aucun concours blanc';

  @override
  String get pcEmptyText =>
      'Plusieurs épreuves à coefficient, une moyenne sur 20, un classement et l\'admissibilité simulée.';

  @override
  String get pcPublished => 'Résultats publiés';

  @override
  String get pcNotPublished => 'Non publiés';

  @override
  String pcPapers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count épreuves',
      one: '1 épreuve',
    );
    return '$_temp0';
  }

  @override
  String pcCandidates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count candidats',
      one: '1 candidat',
    );
    return '$_temp0';
  }

  @override
  String pcPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places',
      one: '1 place',
    );
    return '$_temp0';
  }

  @override
  String get pcTitleLabel => 'Titre';

  @override
  String get pcTitleHint => 'Ex. Concours blanc ENSP n°1';

  @override
  String get pcSessions => 'Sessions';

  @override
  String pcPaperN(int n) {
    return 'Épreuve $n';
  }

  @override
  String get pcCoefficient => 'Coefficient';

  @override
  String get pcHow => 'Passée';

  @override
  String pcOnPaper(String max) {
    return 'Copie sur $max';
  }

  @override
  String pcOnline(String title) {
    return 'En ligne : $title';
  }

  @override
  String get pcRemovePaper => 'Retirer l\'épreuve';

  @override
  String get pcAddPaper => 'Ajouter une épreuve';

  @override
  String get pcRules => 'Admissibilité (facultatif)';

  @override
  String get pcPlacesLabel => 'Nombre de places';

  @override
  String get pcPassMark => 'Seuil d\'admissibilité (sur 20)';

  @override
  String get pcEliminatory => 'Note éliminatoire (sur 20)';

  @override
  String get pcNeedTitle => 'Donnez un titre au concours blanc.';

  @override
  String get pcNeedSession => 'Choisissez au moins une session.';

  @override
  String get pcNeedSubject => 'Choisissez la matière de chaque épreuve.';

  @override
  String get pcCreate => 'Créer le concours blanc';

  @override
  String get pcCreated => 'Concours blanc créé.';

  @override
  String pcPassMeta(String mark) {
    return 'seuil $mark/20';
  }

  @override
  String pcElimMeta(String mark) {
    return 'éliminatoire sous $mark/20';
  }

  @override
  String get pcNoRules => 'Sans limite de places ni seuil';

  @override
  String pcKpiRanked(int ranked, int total) {
    return '$ranked classés sur $total';
  }

  @override
  String pcKpiAdmissible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count admissibles',
      one: '1 admissible',
      zero: 'Aucun admissible',
    );
    return '$_temp0';
  }

  @override
  String pcKpiBar(String mark) {
    return 'Barre d\'admissibilité : $mark/20';
  }

  @override
  String get pcPapersTitle => 'Épreuves';

  @override
  String pcCoef(String coef) {
    return 'coef. $coef';
  }

  @override
  String pcAverage(String mark) {
    return 'moyenne $mark/20';
  }

  @override
  String get pcEnterMarks => 'Notes';

  @override
  String get pcRanking => 'Classement';

  @override
  String get pcNoCandidate =>
      'Aucun candidat dans les sessions du concours blanc.';

  @override
  String pcPartial(String mark) {
    return '$mark (partielle)';
  }

  @override
  String get pcAbs => 'abs.';

  @override
  String get pcAdmissible => 'Admissible';

  @override
  String get pcNotAdmissible => 'Non admissible';

  @override
  String get pcEliminated => 'Éliminé';

  @override
  String get pcStatusAbsent => 'Absent (éliminé)';

  @override
  String get pcStatusPending => 'Copie attendue';

  @override
  String get pcPublish => 'Publier les résultats';

  @override
  String get pcPublishConfirm =>
      'Les candidats et leurs parents voient les notes, la moyenne, le rang et l\'admissibilité. Ils en sont prévenus.';

  @override
  String get pcPublishedDone => 'Résultats publiés.';

  @override
  String get pcDelete => 'Supprimer le concours blanc';

  @override
  String get pcDeleteConfirm =>
      'Les épreuves et les notes saisies disparaissent ; les examens blancs en ligne restent.';

  @override
  String pcMarksTitle(String subject) {
    return 'Notes · $subject';
  }

  @override
  String pcMarksHint(String max) {
    return 'Note de chaque copie sur $max ; vide = effacée.';
  }

  @override
  String get pcMarksOnlineHint =>
      'Épreuve en ligne : une note saisie remplace la copie en ligne ; vide = la copie en ligne compte.';

  @override
  String get pcAbsent => 'Absent';

  @override
  String get pcSaveMarks => 'Enregistrer les notes';

  @override
  String get pcMarksSaved => 'Notes enregistrées.';

  @override
  String get pcWaiting => 'Résultats à venir';

  @override
  String get pcNoResult => 'Pas de résultat';

  @override
  String pcMyAverage(String mark) {
    return 'Moyenne $mark/20';
  }

  @override
  String pcMyRank(int rank, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      rank,
      locale: localeName,
      other: '${rank}e sur $total',
      one: '1er sur $total',
    );
    return '$_temp0';
  }

  @override
  String pcMyBar(String mark) {
    return 'barre $mark/20';
  }

  @override
  String get grpAddLabel => 'Ajouter un élève de votre annuaire';

  @override
  String get grpAddHint => 'E-mail de l\'élève';

  @override
  String get grpAddButton => 'Ajouter';

  @override
  String get grpAdded => 'Élève ajouté à la classe.';

  @override
  String get grpAddNotFound =>
      'Aucun élève de votre établissement avec cette adresse. Importez-le d\'abord dans l\'annuaire ; il doit aussi avoir accepté son rattachement.';

  @override
  String get grpAddAlready => 'Cet élève est déjà dans la classe.';

  @override
  String get grpAddFailed => 'L\'ajout n\'a pas abouti. Réessayez.';

  @override
  String get grpFootNote =>
      'Seuls les élèves déjà rattachés à votre établissement peuvent être ajoutés.';

  @override
  String get grpNoMembersText => 'Ajoutez-les par leur e-mail ci-dessus.';

  @override
  String get grpRemove => 'Retirer';

  @override
  String grpRemoveTitle(String name) {
    return 'Retirer $name ?';
  }

  @override
  String grpRemoveText(String group) {
    return 'Il ou elle quitte la classe « $group » mais reste dans votre annuaire.';
  }

  @override
  String get grpRemoveFailed => 'Le retrait n\'a pas abouti. Réessayez.';

  @override
  String get grpDeleteAction => 'Supprimer la classe';

  @override
  String grpDeleteTitle(String group) {
    return 'Supprimer « $group » ?';
  }

  @override
  String get grpDeleteText =>
      'Les élèves restent dans votre annuaire ; seule la classe disparaît.';

  @override
  String get grpDeleted => 'Classe supprimée.';

  @override
  String get grpDeleteFailed => 'La suppression n\'a pas abouti. Réessayez.';

  @override
  String grpQuizWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count quiz cette semaine',
      one: '1 quiz cette semaine',
      zero: 'aucun quiz cette semaine',
    );
    return '$_temp0';
  }

  @override
  String get grpNoScore => '—';

  @override
  String get instGradesTitle => 'Notes';

  @override
  String get instGradesYearSection => 'Année scolaire';

  @override
  String get instGradesNoYear => 'Aucune année scolaire.';

  @override
  String get instGradesNewYear => 'Nouvelle année';

  @override
  String get instGradesYearLabel => 'Libellé (ex. 2026-2027)';

  @override
  String get instGradesYearFormat =>
      'Format attendu : AAAA-AAAA (ex. 2026-2027).';

  @override
  String get instGradesCreateActivate => 'Créer et activer';

  @override
  String get instGradesCreateOnly => 'Créer seulement';

  @override
  String get instGradesActivate => 'Activer';

  @override
  String get instGradesStatusUpcoming => 'à venir';

  @override
  String get instGradesStatusActive => 'active';

  @override
  String get instGradesStatusArchived => 'archivée';

  @override
  String get instGradesClassSection => 'Classe et périodes';

  @override
  String get instGradesNoClasses => 'Aucune classe.';

  @override
  String get instGradesNoActiveYear =>
      'Créez et activez une année scolaire avant de saisir des notes.';

  @override
  String get instGradesProvision => 'Créer les 6 séquences / 3 trimestres';

  @override
  String get instGradesProvisionConfirm =>
      'Créer 6 séquences regroupées en 3 trimestres pour cette classe ?';

  @override
  String get instGradesProvisioned => 'Périodes créées.';

  @override
  String get instGradesNoPeriods => 'Aucune séquence pour cette année.';

  @override
  String get instGradesCoefficients => 'Coefficients';

  @override
  String get instGradesEnter => 'Saisir';

  @override
  String get instGradesScopeClass => 'propre à la classe';

  @override
  String get instGradesScopeInstitution => 'établissement';

  @override
  String get instGradesCoeffTitle => 'Coefficients de la classe';

  @override
  String get instGradesCoeffHint =>
      'Modèle par défaut : ajustez puis enregistrez pour cette classe.';

  @override
  String get instGradesSubject => 'Matière';

  @override
  String get instGradesCoefficient => 'Coefficient';

  @override
  String get instGradesAddSubject => 'Ajouter une matière';

  @override
  String get instGradesCoeffEmpty => 'Ajoutez au moins une matière.';

  @override
  String get instGradesCoeffRange => 'Coefficient entre 0 (exclu) et 20.';

  @override
  String get instGradesCoeffSaved => 'Coefficients enregistrés.';

  @override
  String get instGradesSheetTitle => 'Saisie des notes';

  @override
  String get instGradesNoSubjects =>
      'Définissez d\'abord les matières et coefficients de la classe (bouton Coefficients).';

  @override
  String get instGradesScoreRange => 'Note entre 0 et 20.';

  @override
  String get instGradesSaved => 'Notes enregistrées.';

  @override
  String instGradesCoefShort(String n) {
    return 'coef. $n';
  }

  @override
  String get studGradesTitle => 'Mes notes';

  @override
  String get studGradesEmptyTitle => 'Aucune note';

  @override
  String get studGradesEmptyText => 'Aucune note publiée pour le moment.';

  @override
  String get studGradesNoScore => '—';

  @override
  String get pdfShare => 'Partager';

  @override
  String get rcSection => 'Moyennes, rang et bulletins';

  @override
  String get rcSectionHint =>
      'Calculés à partir des notes et des coefficients de la classe.';

  @override
  String get rcAnnual => 'Bilan annuel';

  @override
  String get rcTermMeta => 'Trimestre : moyenne de ses séquences';

  @override
  String get rcSequenceMeta => 'Séquence';

  @override
  String get rcOpen => 'Résultats';

  @override
  String get rcNotPublished =>
      'Non publiés : les élèves et les parents voient seulement leurs notes.';

  @override
  String rcPublishedOn(String date) {
    return 'Publiés le $date : visibles par les élèves et leurs parents.';
  }

  @override
  String rcClassAverage(String avg) {
    return 'Moyenne de la classe : $avg';
  }

  @override
  String rcHighLow(String high, String low) {
    return 'Plus forte $high · plus faible $low';
  }

  @override
  String rcPassRate(String rate) {
    return 'Taux de réussite : $rate %';
  }

  @override
  String rcRanked(String ranked, String students) {
    return '$ranked classés sur $students';
  }

  @override
  String get rcPdfClass => 'Bulletins de la classe (PDF)';

  @override
  String get rcPdfStudent => 'Bulletin PDF';

  @override
  String get rcPublish => 'Publier';

  @override
  String get rcUnpublish => 'Retirer la publication';

  @override
  String get rcPublishTitle => 'Publier les résultats ?';

  @override
  String rcPublishText(String count) {
    return 'Les $count élèves de la classe et leurs parents verront la moyenne générale, le rang et le bulletin, et seront prévenus.';
  }

  @override
  String get rcUnpublishTitle => 'Retirer la publication ?';

  @override
  String get rcUnpublishText =>
      'Les élèves et leurs parents ne verront plus la moyenne générale, le rang ni le bulletin de cette période.';

  @override
  String get rcPublished => 'Résultats publiés, élèves et parents prévenus.';

  @override
  String get rcUnpublished => 'Publication retirée.';

  @override
  String get rcUnranked => 'Non classé';

  @override
  String rcRankOf(String rank, String ranked) {
    return 'Rang $rank sur $ranked';
  }

  @override
  String rcRankTieOf(String rank, String ranked) {
    return 'Rang $rank ex æquo sur $ranked';
  }

  @override
  String rcAverage(String avg) {
    return 'Moyenne $avg/20';
  }

  @override
  String rcAbsences(String total, String unjustified) {
    return '$total absences ($unjustified non justifiées)';
  }

  @override
  String get rcNoStudents => 'Aucun élève dans cette classe.';

  @override
  String get rcRanking => 'Classement';

  @override
  String get rcMyTitle => 'Bulletins';

  @override
  String get rcPdfError => 'Le bulletin n\'a pas pu être chargé.';

  @override
  String get rcApprExcellent => 'Excellent';

  @override
  String get rcApprVeryGood => 'Très bien';

  @override
  String get rcApprGood => 'Bien';

  @override
  String get rcApprFairlyGood => 'Assez bien';

  @override
  String get rcApprFair => 'Passable';

  @override
  String get rcApprInsufficient => 'Insuffisant';

  @override
  String get rcApprWeak => 'Faible';

  @override
  String get rcApprVeryWeak => 'Très faible';

  @override
  String get rcDistCongratulations => 'Félicitations';

  @override
  String get rcDistEncouragements => 'Encouragements';

  @override
  String get rcDistHonourRoll => 'Tableau d\'honneur';

  @override
  String get rcDistWarning => 'Avertissement';

  @override
  String get ihwEdit => 'Modifier le devoir';

  @override
  String get ihwEditNote =>
      'Le quiz et la classe ne changent pas ; l\'avancement des élèves est gardé.';

  @override
  String get ihwNeedTitle => 'Le titre ne peut pas être vide.';

  @override
  String get ihwSaved => 'Devoir modifié.';

  @override
  String get annEdit => 'Modifier';

  @override
  String get annEditTitle => 'Modifier l\'annonce';

  @override
  String get annEditNote =>
      'Le public et la classe ne changent pas : les destinataires ont déjà été prévenus et ne le seront pas une seconde fois.';

  @override
  String get annUpdated => 'Annonce modifiée.';

  @override
  String get annSaveError => 'La modification n\'a pas abouti. Réessayez.';

  @override
  String get cpfSysPrimary => 'Primaire';

  @override
  String get cpfSysPrimaryHint => 'CM1, CM2, Class 5 et Class 6';

  @override
  String get cpfSysGeneral => 'Enseignement général';

  @override
  String get cpfSysGeneralHint => 'De la 6ème à la Terminale';

  @override
  String get cpfSysTechnical => 'Enseignement technique';

  @override
  String get cpfSysTechnicalHint => 'CAP, séries F, G et industrielles';

  @override
  String get cpfSysAnglo => 'Sous-système anglophone';

  @override
  String get cpfSysAngloHint => 'Form 1 à Upper Sixth, GCE';

  @override
  String get cpfSysHigher => 'Enseignement supérieur';

  @override
  String get cpfSysHigherHint => 'Université, écoles, BTS, HND';

  @override
  String get cpfSysConcours => 'Objectif concours';

  @override
  String get cpfSysConcoursHint => 'Je prépare un concours, sans classe';

  @override
  String get cpfTrackUniversityHint => 'Licence, Master, Doctorat (LMD)';

  @override
  String get cpfTrackEngineerHint => '2 ans de prépa, puis 3 ans de spécialité';

  @override
  String get cpfTrackShortHint => 'Deux ans, diplôme professionnel';

  @override
  String get cpfTrackHealthHint => 'Médecine, pharmacie, soins';

  @override
  String get cpfSeriesA => 'Lettres';

  @override
  String get cpfSeriesC => 'Maths et sciences physiques';

  @override
  String get cpfSeriesD => 'Maths et sciences naturelles';

  @override
  String get cpfSeriesE => 'Maths et technique';

  @override
  String get cpfSeriesTI => 'Technologies de l’information';

  @override
  String get cpfTitleSystem => 'Quel enseignement suis-tu ?';

  @override
  String get cpfTitleTrack => 'Quel est ton parcours ?';

  @override
  String get cpfTitleYear => 'En quelle année es-tu ?';

  @override
  String get cpfTitleClass => 'En quelle classe es-tu ?';

  @override
  String get cpfTitleSeries => 'Quelle est ta série ?';

  @override
  String get cpfTitlePrepa => 'Quel cycle préparatoire suis-tu ?';

  @override
  String get cpfTitleFiliere => 'Quelle est ta filière ?';

  @override
  String get cpfSubSystem =>
      'Du primaire au supérieur : on commence par ton enseignement, puis ta classe.';

  @override
  String get cpfSubTrack => 'Chaque parcours a ses années et ses filières.';

  @override
  String get cpfSubLevel =>
      'Le programme, les annales et WinAI s’adaptent à ta classe.';

  @override
  String get cpfSubSeries =>
      'Ta série règle les matières, les épreuves et les coefficients.';

  @override
  String get cpfSubPrepa =>
      'Les deux années de prépa forment un tronc commun. La spécialité se choisit à l’entrée en cycle ingénieur.';

  @override
  String get cpfSubEngineer =>
      'Le cycle ingénieur dure trois ans : choisis ta spécialité.';

  @override
  String get cpfSubFiliere =>
      'Choisis ton domaine, puis ta filière. Tu peux aussi la rechercher.';

  @override
  String get cpfPrevStep => 'Étape précédente';

  @override
  String get cpfNoFiliere =>
      'Aucune filière trouvée. Saisis la tienne ci-dessous.';

  @override
  String cpfFiliereCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filières',
      one: '1 filière',
    );
    return '$_temp0';
  }

  @override
  String get cpfSearchFiliere =>
      'Rechercher une filière (ex. génie civil, droit…)';

  @override
  String get cpfOtherFiliere => 'Autre filière (à préciser)';

  @override
  String get cpfOtherFiliereHint => 'Ex. Génie pétrolier';

  @override
  String get cpfUse => 'Utiliser';

  @override
  String get cpfOtherGoalHint => 'Ex. Concours des douanes, MINFI, ENIEG…';

  @override
  String get rrTitle => 'Résultats réels et taux de réussite';

  @override
  String get rrShort => 'Résultats';

  @override
  String get rrSub =>
      'Le taux est calculé à partir des résultats saisis : admis sur présents, par examen et par année. Les absents sont comptés à part.';

  @override
  String get rrNoRateTitle => 'Aucun résultat saisi';

  @override
  String rrNoRateText(int count) {
    return 'Saisissez le résultat de chaque candidat après l\'examen. Un taux devient publiable à partir de $count candidats présents.';
  }

  @override
  String rrAdmittedOf(int admitted, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count présents',
      one: '1 présent',
    );
    return '$admitted admis sur $_temp0';
  }

  @override
  String rrAbsents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count absents',
      one: '1 absent',
    );
    return '$_temp0';
  }

  @override
  String rrNotPublishable(int count) {
    return 'Moins de $count présents';
  }

  @override
  String get rrPublic => 'Affiché en public';

  @override
  String get rrPrivate => 'Non affiché';

  @override
  String get rrPublishLabel =>
      'Afficher notre taux de réussite sur les pages publiques des concours';

  @override
  String rrPublishHint(int count) {
    return 'Seulement à partir de $count candidats présents, toujours avec le nombre d\'admis, de présents et l\'année. Vous pouvez le retirer à tout moment.';
  }

  @override
  String get rrPublishOn =>
      'Taux de réussite affiché sur les pages publiques des concours.';

  @override
  String get rrPublishOff => 'Taux de réussite retiré des pages publiques.';

  @override
  String get rrSessionsTitle => 'Progression des candidats';

  @override
  String get rrNoSessionTitle => 'Aucune session ne vise un examen';

  @override
  String get rrNoSessionText =>
      'Choisissez l\'examen visé par chaque session pour suivre la progression et saisir les résultats.';

  @override
  String rrEntered(int done, int total) {
    return '$done résultats saisis sur $total';
  }

  @override
  String get rrNoCandidate => 'Aucun candidat dans cette session.';

  @override
  String get rrNoContest => 'Aucun concours blanc publié';

  @override
  String get rrNotRanked => 'Non classé au dernier concours blanc';

  @override
  String rrLast(String mark) {
    return 'Dernière moyenne $mark/20';
  }

  @override
  String rrTrend(String delta) {
    return '$delta pt';
  }

  @override
  String rrTarget(String mark) {
    return 'objectif $mark/20';
  }

  @override
  String rrAboveTarget(String delta) {
    return 'Au-dessus de l\'objectif ($delta)';
  }

  @override
  String rrBelowTarget(String delta) {
    return 'Sous l\'objectif ($delta)';
  }

  @override
  String get rrOutcomeNone => 'Non saisi';

  @override
  String get rrAdmitted => 'Admis';

  @override
  String get rrFailed => 'Échoué';

  @override
  String get rrNotAdmitted => 'Non admis';

  @override
  String get rrAbsent => 'Absent';

  @override
  String get rrMention => 'Mention ou rang';

  @override
  String get rrMentionHint => 'Ex. Mention Bien, 12e';

  @override
  String get rrSave => 'Enregistrer les résultats';

  @override
  String get rrSaved => 'Résultats enregistrés.';

  @override
  String get rrMyTitle => 'Ma progression vers l\'examen';

  @override
  String get rrNoContestYet => 'Pas encore de concours blanc publié';

  @override
  String get rrOnTarget => 'Objectif atteint';

  @override
  String rrToGo(String delta) {
    return 'Encore $delta pt';
  }

  @override
  String rrPublicTitle(String name) {
    return 'Prépas qui préparent au $name';
  }

  @override
  String get rrPublicSub =>
      'Taux de réussite publiés par les établissements eux-mêmes, à partir des résultats de leurs candidats.';

  @override
  String rrPublicDetail(int admitted, int count, String exam, String year) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count présents',
      one: '1 présent',
    );
    return '$admitted admis sur $_temp0 · $exam $year';
  }

  @override
  String get rrPublicNote =>
      'Seuls les établissements vérifiés par WinPlus et les taux d\'au moins 5 candidats présents apparaissent.';

  @override
  String get invTitle => 'Codes d\'accès des élèves';

  @override
  String invSummary(int total, int joined) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total codes',
      one: '1 code',
    );
    String _temp1 = intl.Intl.pluralLogic(
      joined,
      locale: localeName,
      other: '$joined utilisés',
      one: '1 utilisé',
      zero: 'aucun utilisé',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get invAllGroups => 'Toutes les classes';

  @override
  String get invJoined => 'Inscrit';

  @override
  String get invWaiting => 'En attente';

  @override
  String get invParentJoined => 'Parent relié';

  @override
  String get invCopy => 'Copier le code';

  @override
  String invCopied(String name) {
    return 'Code de $name copié.';
  }

  @override
  String get invShare => 'Partager la liste';

  @override
  String get invShareHeader => 'Codes d\'accès WinPlus';

  @override
  String get invRevoke => 'Retirer';

  @override
  String get invRevokeTitle => 'Retirer ce code ?';

  @override
  String invRevokeText(String name) {
    return 'Le code de $name ne fonctionnera plus. Vous pourrez réimporter l\'élève pour en créer un nouveau.';
  }

  @override
  String get invRevokeUsed =>
      'L\'élève a déjà utilisé ce code : retirez-le plutôt de l\'annuaire.';

  @override
  String get invRevokeError => 'Le retrait n\'a pas abouti. Réessayez.';

  @override
  String get invEmptyTitle => 'Aucun code d\'accès';

  @override
  String get invEmptyText =>
      'Importez des élèves sans compte (sur le site) pour leur créer un code.';

  @override
  String get invHowTo =>
      'Remettez à chaque élève son code : il crée son compte WinPlus puis le saisit dans « Mon réseau ». Son parent peut saisir le même code pour être relié à lui.';

  @override
  String get tinTitle => 'Mes établissements';

  @override
  String get tinInvitations => 'Invitations reçues';

  @override
  String get tinInviteText => 'vous invite à rejoindre son équipe enseignante';

  @override
  String get tinAccept => 'Accepter';

  @override
  String get tinReject => 'Refuser';

  @override
  String get tinAccepted =>
      'Invitation acceptée : l\'établissement peut vous affecter à ses classes.';

  @override
  String get tinRejected => 'Invitation refusée.';

  @override
  String get tinMine => 'Où j\'enseigne';

  @override
  String get tinNoClass =>
      'Pas encore de classe : l\'établissement vous y affecte.';

  @override
  String get tinLeave => 'Quitter';

  @override
  String tinLeaveTitle(String name) {
    return 'Quitter $name ?';
  }

  @override
  String get tinLeaveText =>
      'Vous ne verrez plus ses classes ni son cahier de textes. L\'établissement pourra vous inviter de nouveau.';

  @override
  String get tinLeft => 'Vous avez quitté l\'établissement.';

  @override
  String get tinActionError => 'L\'action n\'a pas abouti. Réessayez.';

  @override
  String get tinEmptyTitle => 'Aucun établissement';

  @override
  String get tinEmptyText =>
      'Quand une école, une prépa ou un groupe de tutorat vous invite, l\'invitation apparaît ici.';

  @override
  String get ccTitle => 'Conseil de classe';

  @override
  String get ccIntro =>
      'Les bulletins de toute la classe sur la période, classés : relisez-les, ajoutez les appréciations, puis partagez-les aux élèves et à leurs parents.';

  @override
  String get ccPrepare => 'Préparer le conseil';

  @override
  String get ccNoStudentText => 'Ajoutez d\'abord des élèves à cette classe.';

  @override
  String ccStudents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count élèves',
      one: '1 élève',
    );
    return '$_temp0';
  }

  @override
  String ccRowMeta(int quiz, String homework, int days) {
    return '$quiz quiz · devoirs $homework · $days jours actifs';
  }

  @override
  String get ccPreview => 'Aperçu';

  @override
  String get ccSuggestAll => 'Appréciations avec WinAI';

  @override
  String get ccWriting => 'Rédaction';

  @override
  String get ccShareAll => 'Partager tout';

  @override
  String get ccSharing => 'Partage';

  @override
  String get ccShare => 'Partager';

  @override
  String ccShareTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Partager $count bulletins ?',
      one: 'Partager 1 bulletin ?',
    );
    return '$_temp0';
  }

  @override
  String get ccShareText =>
      'Chaque élève reçoit son bulletin, et ses parents reliés sont prévenus.';

  @override
  String ccShared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bulletins partagés.',
      one: '1 bulletin partagé.',
    );
    return '$_temp0';
  }

  @override
  String ccSharePartial(int done, int failed) {
    return '$done bulletin(s) partagé(s), $failed en échec : réessayez pour ceux-là.';
  }

  @override
  String get irpTitle => 'Rapports à exporter';

  @override
  String get irpSub =>
      'Calculés sur les données réelles, partagés en fichier CSV';

  @override
  String get irpPeriod => 'Période du rapport';

  @override
  String irpDays(int n) {
    return '$n j';
  }

  @override
  String get irpOneYear => '1 an';

  @override
  String get irpGlobal => 'Performance globale';

  @override
  String get irpGlobalSub =>
      'Vue d\'ensemble de tous les élèves, toutes matières';

  @override
  String get irpGroup => 'Par classe ou groupe';

  @override
  String get irpGroupSub => 'Comparaison des groupes, effectifs et moyennes';

  @override
  String get irpAtRisk => 'Élèves à risque';

  @override
  String get irpAtRiskSub => 'Élèves sous 55 % de moyenne sur la période';

  @override
  String get irpIndividual => 'Rapport individuel';

  @override
  String get irpIndividualSub => 'Progression détaillée d\'un élève';

  @override
  String get irpGenerate => 'Générer';

  @override
  String get irpNeedStudent => 'Choisissez l\'élève du rapport individuel.';

  @override
  String get irpError => 'Le rapport n\'a pas pu être généré.';

  @override
  String get irpNoData => 'Aucune donnée sur cette période.';

  @override
  String irpReady(String title, int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rapport « $title » prêt : $count lignes, généré le $date.',
      one: 'Rapport « $title » prêt : 1 ligne, généré le $date.',
    );
    return '$_temp0';
  }

  @override
  String get irpShareCsv => 'Partager le CSV';

  @override
  String get ilxAddTitle => 'Ajouter des sièges';

  @override
  String ilxAddText(String date, String perTeacher) {
    return 'Les sièges ajoutés courent jusqu\'à la fin de la licence ($date), au prix de votre licence, au prorata des jours restants. Un siège enseignant suit tous les $perTeacher élèves.';
  }

  @override
  String get ilxAddCount => 'Sièges élèves à ajouter';

  @override
  String ilxAddQuote(
    String days,
    String total,
    String amount,
    String students,
    String teachers,
  ) {
    return '$days jours restants sur $total : $amount. La licence passera à $students sièges élèves et $teachers sièges enseignants.';
  }

  @override
  String get ilxAddButton => 'Ajouter et payer';

  @override
  String get ilxAddConfirmTitle => 'Ajouter des sièges ?';

  @override
  String ilxAddConfirm(String seats, String amount) {
    return 'Ajouter $seats sièges élèves pour $amount, débités du portefeuille de l\'établissement ?';
  }

  @override
  String get ilxAddError => 'Les sièges n\'ont pas pu être ajoutés.';

  @override
  String get ilxCancelButton => 'Résilier en fin de période';

  @override
  String get ilxCancelTitle => 'Résilier la licence ?';

  @override
  String ilxCancelConfirm(String date) {
    return 'La licence et ses sièges restent jusqu\'au $date, puis elle prend fin sans renouvellement ni débit. Vous pourrez reprendre d\'ici là.';
  }

  @override
  String ilxCancelled(String date) {
    return 'Résiliée : la licence prend fin le $date, sans renouvellement.';
  }

  @override
  String get ilxResumeButton => 'Reprendre la licence';

  @override
  String get ilxCancelError => 'La résiliation n\'a pas pu être enregistrée.';

  @override
  String get ilxReceiptsTitle => 'Reçus';

  @override
  String get ilxReceiptsEmpty => 'Aucun paiement de licence pour l\'instant.';

  @override
  String get ilxKindPurchase => 'Souscription';

  @override
  String get ilxKindRenewal => 'Renouvellement';

  @override
  String get ilxKindSeats => 'Sièges ajoutés';

  @override
  String ilxReceiptPeriod(String start, String end) {
    return 'du $start au $end';
  }

  @override
  String get ilxReceiptShare => 'Partager le reçu';

  @override
  String ilxReceiptText(
    String number,
    String payer,
    String date,
    String kind,
    String period,
    String amount,
  ) {
    return 'WinPlus : reçu de paiement $number\nPayé par : $payer\nDate : $date\nNature : $kind\nPériode : $period\nMontant TTC : $amount\nMontant débité du portefeuille WinPlus de l\'établissement.';
  }

  @override
  String get instAbsTitle => 'Absences';

  @override
  String get instAbsClassSection => 'Classe';

  @override
  String get instAbsNoClasses => 'Aucune classe pour l\'instant.';

  @override
  String get instAbsPeriod => 'Période';

  @override
  String get instAbsWholeYear => 'Toute l\'année';

  @override
  String instAbsYear(String year) {
    return 'Année $year';
  }

  @override
  String instAbsSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séances avec appel',
      one: '1 séance avec appel',
      zero: 'Aucune séance avec appel',
    );
    return '$_temp0';
  }

  @override
  String get instAbsNoSessionsTitle => 'Aucun appel sur cette période';

  @override
  String get instAbsNoSessionsText =>
      'Les absences apparaissent ici dès que l\'appel est fait dans les séances.';

  @override
  String get instAbsTotalsSection => 'Par élève';

  @override
  String get instAbsAllPresent =>
      'Aucune absence ni aucun retard sur cette période.';

  @override
  String instAbsTotalsLine(int absences, int justified, int late) {
    return '$absences absence(s) dont $justified justifiée(s) · $late retard(s)';
  }

  @override
  String instAbsUnjustifiedCount(int count) {
    return '$count non justifiée(s)';
  }

  @override
  String get instAbsDetailSection => 'Absences';

  @override
  String get instAbsOnlyUnjustified => 'Non justifiées seulement';

  @override
  String get instAbsAllJustified =>
      'Aucune absence non justifiée sur cette période.';

  @override
  String instAbsReason(String reason) {
    return 'Motif : $reason';
  }

  @override
  String get instAbsJustified => 'Justifiée';

  @override
  String get instAbsUnjustified => 'Non justifiée';

  @override
  String get instAbsExcused => 'Excusée à l\'appel';

  @override
  String get instAbsJustify => 'Justifier';

  @override
  String get instAbsUnjustify => 'Retirer la justification';

  @override
  String instAbsJustifyTitle(String name) {
    return 'Justifier l\'absence de $name';
  }

  @override
  String get instAbsReasonLabel => 'Motif (facultatif)';

  @override
  String get instAbsReasonHint => 'Certificat médical, convocation…';

  @override
  String get instAbsUnjustifyTitle => 'Retirer la justification ?';

  @override
  String instAbsUnjustifyText(String name) {
    return 'L\'absence de $name redeviendra non justifiée.';
  }

  @override
  String get instAbsJustifiedDone => 'Absence justifiée.';

  @override
  String get instAbsUnjustifiedDone => 'Justification retirée.';

  @override
  String get studAbsTitle => 'Mes absences';

  @override
  String get studAbsTitleChild => 'Absences';

  @override
  String get studAbsEmptyTitle => 'Aucun appel pour l\'instant';

  @override
  String get studAbsEmptyText =>
      'Les présences et absences relevées par l\'établissement apparaîtront ici.';

  @override
  String get studAbsClass => 'Classe';

  @override
  String studAbsSummary(int absences, int late, int present) {
    return '$present présence(s) · $late retard(s) · $absences absence(s)';
  }

  @override
  String studAbsSplit(int justified, int unjustified) {
    return '$justified justifiée(s), $unjustified non justifiée(s)';
  }

  @override
  String get pfTitle => 'Frais de session';

  @override
  String get pfShort => 'Frais';

  @override
  String get pfSub =>
      'Les candidats et leurs parents paient en Mobile Money dans WinPlus : l\'argent arrive sur votre portefeuille, sans commission. Vous notez aussi les paiements reçus hors ligne.';

  @override
  String get pfWithdrawable => 'Frais encaissés retirables';

  @override
  String pfWalletHint(String amount) {
    return 'Seuls les frais payés en ligne peuvent sortir du portefeuille (disponible sur le portefeuille : $amount).';
  }

  @override
  String pfWithdrawableHint(String amount) {
    return 'Retirable : $amount';
  }

  @override
  String get pfPayoutTitle => 'Retirer des frais encaissés';

  @override
  String get pfOperator => 'Opérateur';

  @override
  String get pfPhone => 'Numéro Mobile Money';

  @override
  String get pfAmount => 'Montant (XAF)';

  @override
  String get pfPayout => 'Retirer';

  @override
  String pfPayoutMin(String amount) {
    return 'Le retrait est d\'au moins $amount.';
  }

  @override
  String pfPayoutOver(String amount) {
    return 'Vous pouvez retirer au plus $amount de frais encaissés.';
  }

  @override
  String get pfPhoneInvalid =>
      'Numéro Mobile Money invalide : 9 chiffres commençant par 6.';

  @override
  String get pfPayoutSent => 'Retrait demandé : le transfert est en cours.';

  @override
  String get pfKindPayout => 'Retrait';

  @override
  String get pfKindRefund => 'Remboursement';

  @override
  String get pfTransferDone => 'Effectué';

  @override
  String get pfTransferFailed => 'Échoué';

  @override
  String get pfTransferCancelled => 'Annulé';

  @override
  String get pfTransferInProgress => 'En cours';

  @override
  String get pfNoSession => 'Aucune session';

  @override
  String get pfNoSessionText =>
      'Créez une session de prépa pour y fixer des frais.';

  @override
  String get pfNoSchedule => 'Aucun frais fixé';

  @override
  String pfPerCandidate(String amount) {
    return '$amount par candidat';
  }

  @override
  String pfCollected(String paid, String expected) {
    return '$paid reçus sur $expected';
  }

  @override
  String pfLateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count en retard',
      one: '1 en retard',
    );
    return '$_temp0';
  }

  @override
  String get pfScheduleTitle => 'Échéancier';

  @override
  String get pfSetSchedule => 'Fixer les frais';

  @override
  String get pfEditSchedule => 'Modifier les tranches';

  @override
  String pfDueOn(String date) {
    return 'avant le $date';
  }

  @override
  String get pfPickDue => 'Choisir la date limite';

  @override
  String get pfNoCandidate => 'Aucun candidat';

  @override
  String get pfNoCandidateText =>
      'Les candidats inscrits à la session apparaîtront ici avec leurs paiements.';

  @override
  String get pfAllPaid => 'Tout est payé';

  @override
  String get pfLate => 'En retard';

  @override
  String pfPaidOf(String paid, String total) {
    return '$paid payés sur $total';
  }

  @override
  String pfPaidOfMine(String paid, String total) {
    return '$paid payés sur $total';
  }

  @override
  String pfLateTranche(String label, String amount, String date) {
    return 'En retard : $label, $amount depuis le $date';
  }

  @override
  String pfNextTranche(String label, String amount, String date) {
    return '$label : $amount avant le $date';
  }

  @override
  String pfPending(String amount) {
    return '$amount en attente de confirmation';
  }

  @override
  String get pfPendingShort => 'en attente';

  @override
  String get pfMethodOnline => 'Mobile Money WinPlus';

  @override
  String get pfMethodCash => 'Espèces';

  @override
  String get pfMethodMomoDirect => 'Mobile Money direct';

  @override
  String get pfMethodOther => 'Autre';

  @override
  String get pfMethodLabel => 'Mode de paiement';

  @override
  String get pfByParent => 'par le parent';

  @override
  String get pfRefunded => 'remboursé';

  @override
  String get pfRefundFailed => 'remboursement échoué, à relancer';

  @override
  String get pfRecord => 'Noter un paiement';

  @override
  String pfRecordTitle(String name) {
    return 'Paiement de $name';
  }

  @override
  String pfUpTo(String amount) {
    return 'Jusqu\'à $amount';
  }

  @override
  String get pfNote => 'Note (ex. reçu n° 12)';

  @override
  String get pfRecordSave => 'Noter';

  @override
  String pfRecordInvalid(String amount) {
    return 'Montant entier, au plus $amount.';
  }

  @override
  String get pfRecorded => 'Paiement noté.';

  @override
  String get pfRemoveTitle => 'Retirer ce paiement ?';

  @override
  String pfRemoveText(String amount, String name) {
    return 'Le paiement de $amount noté pour $name sera retiré.';
  }

  @override
  String get pfRemove => 'Retirer';

  @override
  String pfRemoveLabel(String amount, String name) {
    return 'Retirer le paiement de $amount de $name';
  }

  @override
  String get pfRefund => 'Rembourser';

  @override
  String pfRefundTitle(String amount, String name) {
    return 'Rembourser $amount à $name ?';
  }

  @override
  String get pfRefundText =>
      'L\'argent est renvoyé depuis votre portefeuille au numéro qui a payé. Le parent ou le candidat est prévenu.';

  @override
  String get pfRefundReason => 'Motif du remboursement';

  @override
  String get pfRefundReasonRequired => 'Indiquez le motif du remboursement.';

  @override
  String get pfRefundSent => 'Remboursement envoyé.';

  @override
  String pfTrancheLabel(int n) {
    return 'Libellé de la tranche $n';
  }

  @override
  String pfTrancheAmount(int n) {
    return 'Montant de la tranche $n (XAF)';
  }

  @override
  String pfRemoveTranche(int n) {
    return 'Retirer la tranche $n';
  }

  @override
  String get pfDefaultFirst => 'Inscription';

  @override
  String pfDefaultNext(int n) {
    return 'Tranche $n';
  }

  @override
  String get pfAddTranche => 'Ajouter une tranche';

  @override
  String pfTotal(String amount) {
    return 'Total par candidat : $amount';
  }

  @override
  String get pfSaveSchedule => 'Enregistrer les frais';

  @override
  String get pfTrancheInvalid =>
      'Chaque tranche a un libellé, un montant entier et une date limite.';

  @override
  String get pfScheduleSaved => 'Frais enregistrés.';

  @override
  String get pfMyTitle => 'Frais de prépa';

  @override
  String get pfMySub =>
      'Payez en Mobile Money : l\'argent va directement à l\'établissement.';

  @override
  String get pfPay => 'Payer';

  @override
  String pfPayTitle(String name) {
    return 'Payer les frais de $name';
  }

  @override
  String get pfPayNow => 'Payer en Mobile Money';

  @override
  String get pfPayHint =>
      'Vous confirmez ensuite le paiement sur votre téléphone (code MTN MoMo ou Orange Money).';

  @override
  String pfAmountRange(String min, String max) {
    return 'Montant entier entre $min et $max.';
  }

  @override
  String get pfConfirmOnPhone => 'Confirmez le paiement sur votre téléphone.';
}
