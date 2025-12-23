// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get welcomeTitle => 'Bienvenue !';

  @override
  String get welcomeSubtitle => 'Connectez-vous pour continuer';

  @override
  String get email => 'Email';

  @override
  String get password => 'Mot de passe';

  @override
  String get login => 'Connexion';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get or => 'OU';

  @override
  String get continueWithGoogle => 'Continuer avec Google';

  @override
  String get noAccount => 'Vous n\'avez pas de compte ?';

  @override
  String get register => 'S\'inscrire';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get registerSubtitle => 'Renseignez vos informations';

  @override
  String get firstName => 'Prénom';

  @override
  String get lastName => 'Nom';

  @override
  String get phone => 'Téléphone';

  @override
  String get age => 'Âge';

  @override
  String get confirmPassword => 'Confirmer le mot de passe';

  @override
  String get alreadyHaveAccount => 'Vous avez déjà un compte ?';

  @override
  String get errorEmailRequired => 'Veuillez saisir votre email';

  @override
  String get errorInvalidEmail => 'Email invalide';

  @override
  String get errorPasswordRequired => 'Veuillez saisir votre mot de passe';

  @override
  String get errorPasswordLength =>
      'Le mot de passe doit contenir au moins 6 caractères';

  @override
  String get errorPasswordMatch => 'Les mots de passe ne correspondent pas';

  @override
  String get errorFirstNameRequired => 'Veuillez saisir votre prénom';

  @override
  String get errorLastNameRequired => 'Veuillez saisir votre nom';

  @override
  String get errorPhoneRequired => 'Veuillez saisir votre numéro de téléphone';

  @override
  String get errorInvalidPhone => 'Numéro de téléphone invalide';

  @override
  String get errorAgeRequired => 'Veuillez saisir votre âge';

  @override
  String get errorInvalidAge => 'L\'âge doit être compris entre 13 et 120 ans';

  @override
  String get errorUserNotFound => 'Utilisateur introuvable';

  @override
  String get errorWrongPassword => 'Mot de passe incorrect';

  @override
  String get errorUserDisabled => 'Ce compte a été désactivé';

  @override
  String get errorEmailInUse => 'Cet email est déjà utilisé';

  @override
  String get errorWeakPassword => 'Le mot de passe est trop faible';

  @override
  String get errorGeneric => 'Une erreur est survenue. Veuillez réessayer.';

  @override
  String get errorGoogleSignIn => 'Erreur lors de la connexion avec Google';

  @override
  String get resetPasswordTitle => 'Réinitialiser le mot de passe';

  @override
  String get resetPasswordEmailSent => 'Email de réinitialisation envoyé';

  @override
  String get registrationSuccess => 'Inscription réussie !';

  @override
  String get send => 'Envoyer';

  @override
  String get cancel => 'Annuler';

  @override
  String get logout => 'Déconnexion';

  @override
  String get logoutConfirmation => 'Voulez-vous vraiment vous déconnecter ?';

  @override
  String get profile => 'Profil';

  @override
  String get years => 'ans';

  @override
  String get chooseTheme => 'Choisir un thème';

  @override
  String get configureShootMode => 'Configurer le mode SHOOT';

  @override
  String get createTheme => 'Créer un thème';

  @override
  String get noThemesAvailable => 'Aucun thème disponible';

  @override
  String get questions => 'questions';

  @override
  String get delete => 'Supprimer';

  @override
  String get deleteThemeTitle => 'Supprimer le thème';

  @override
  String deleteThemeMessage(String themeName, int count) {
    return 'Voulez-vous vraiment supprimer « $themeName » et ses $count questions ?';
  }

  @override
  String get themeDeleted => 'Thème supprimé';

  @override
  String get deletionError => 'Erreur lors de la suppression';

  @override
  String get shootMode => 'MODE SHOOT';

  @override
  String get instantQuiz => 'Quiz instantané !';

  @override
  String get tapToStartImmediately => 'Appuyez pour démarrer immédiatement';

  @override
  String get orChooseTheme => 'OU CHOISIR UN THÈME';

  @override
  String get noQuestionsAvailable => 'Aucune question disponible';

  @override
  String noQuestionsForTheme(String themeName) {
    return 'Aucune question disponible pour $themeName';
  }

  @override
  String get addQuestion => 'Ajouter une question';

  @override
  String get shootSettings => 'Paramètres du mode SHOOT';

  @override
  String get shootExplanation => 'Lance le quiz IMMÉDIATEMENT';

  @override
  String get noQuestionsAsked => 'Aucune question posée';

  @override
  String get usesPreferences => 'Utilise vos préférences ci-dessous';

  @override
  String get favoriteTheme => 'Thème favori';

  @override
  String get usedAutomaticallyShoot => 'Utilisé automatiquement en mode SHOOT';

  @override
  String get numberOfQuestions => 'Nombre de questions';

  @override
  String approximateTime(int minutes) {
    return '≈ $minutes min';
  }

  @override
  String get difficulty => 'Difficulté';

  @override
  String get easy => 'Facile';

  @override
  String get medium => 'Moyen';

  @override
  String get hard => 'Difficile';

  @override
  String get savePreferences => 'Enregistrer les préférences';

  @override
  String get saving => 'Enregistrement...';

  @override
  String get shootPreferencesSaved => 'Préférences SHOOT enregistrées !';

  @override
  String get selectTheme => 'Veuillez sélectionner un thème';

  @override
  String get shootPreferencesUpdated => 'Préférences SHOOT mises à jour !';

  @override
  String questionNumber(int current, int total) {
    return 'Question $current / $total';
  }

  @override
  String score(int score, int total) {
    return 'Score : $score / $total';
  }

  @override
  String get congratulations => 'Félicitations !';

  @override
  String get quizCompleted => 'Quiz terminé';

  @override
  String get restart => 'Recommencer';

  @override
  String get trueButton => 'VRAI';

  @override
  String get falseButton => 'FAUX';

  @override
  String get addQuestionTitle => 'Ajouter une question';

  @override
  String get questionText => 'Question';

  @override
  String get questionHint => 'ex. La France est en Europe';

  @override
  String get questionRequired => 'La question est obligatoire';

  @override
  String get questionTooShort =>
      'La question doit contenir au moins 10 caractères';

  @override
  String get theme => 'Thème';

  @override
  String get selectThemeHint => 'Veuillez sélectionner un thème';

  @override
  String get themeLocked => 'Thème verrouillé';

  @override
  String get difficultyLevel => 'Niveau de difficulté';

  @override
  String get correctAnswer => 'Bonne réponse';

  @override
  String get imageOptional => 'Image (optionnelle)';

  @override
  String get selectImage => 'Sélectionner une image';

  @override
  String get change => 'Modifier';

  @override
  String get remove => 'Supprimer';

  @override
  String get displayOrder => 'Ordre d\'affichage';

  @override
  String get orderHint => 'ex. 1, 2, 3...';

  @override
  String get orderHelper => 'Laisser vide pour ajouter à la fin';

  @override
  String get orderMustBePositive => 'L\'ordre doit être un nombre positif';

  @override
  String get addQuestionButton => 'Ajouter la question';

  @override
  String get adding => 'Ajout...';

  @override
  String get questionAddedSuccess => 'Question ajoutée avec succès !';

  @override
  String linkedToTheme(String themeName) {
    return 'Cette question sera automatiquement liée à « $themeName »';
  }

  @override
  String lockedTo(String themeName) {
    return 'Question liée à « $themeName »';
  }

  @override
  String get enrichQuiz => 'Créez une nouvelle question pour enrichir le quiz';

  @override
  String limitedQuestions(int current, int max) {
    return 'Seulement $current/$max questions disponibles';
  }

  @override
  String shootTitle(String themeName) {
    return 'SHOOT - $themeName';
  }

  @override
  String shootSummary(String theme, int count, String difficulty) {
    return '$theme • $count Q • $difficulty';
  }

  @override
  String questionsCount(int count) {
    return '$count questions';
  }

  @override
  String get createThemeTitle => 'Créer un thème';

  @override
  String get themeName => 'Nom du thème';

  @override
  String get themeNameHint => 'ex. Géographie, Histoire, Science';

  @override
  String get nameRequired => 'Le nom est obligatoire';

  @override
  String get nameTooShort => 'Le nom doit contenir au moins 3 caractères';

  @override
  String get description => 'Description';

  @override
  String get descriptionHint => 'Décrivez le contenu de ce thème';

  @override
  String get descriptionRequired => 'La description est obligatoire';

  @override
  String get descriptionTooShort =>
      'La description doit contenir au moins 10 caractères';

  @override
  String get iconPath => 'Chemin de l\'icône (optionnel)';

  @override
  String get iconHint => 'ex. assets/icons/geography.png';

  @override
  String get iconHelper => 'L\'icône doit être dans le dossier assets';

  @override
  String get createThemeButton => 'Créer le thème';

  @override
  String get creating => 'Création...';

  @override
  String get themeCreatedSuccess => 'Thème créé avec succès !';

  @override
  String get addQuestionsLater =>
      'Vous pourrez ajouter des questions à ce thème plus tard';

  @override
  String get organizeQuestions =>
      'Créez un nouveau thème pour organiser vos questions';

  @override
  String get manageSounds => 'Gestion des sons';

  @override
  String get uploadSoundsInfo =>
      'Téléchargez les sons de victoire et de défaite pour le quiz';

  @override
  String get victorySound => 'Son de victoire 🏆';

  @override
  String get victorySoundDesc => 'Joué lorsque le score est ≥ 50 %';

  @override
  String get defeatSound => 'Son de défaite 😢';

  @override
  String get defeatSoundDesc => 'Joué lorsque le score est < 50 %';

  @override
  String get soundActive => 'Son actif et disponible';

  @override
  String get uploadSound => 'Télécharger un son';

  @override
  String get replaceSound => 'Remplacer le son';

  @override
  String get uploading => 'Téléchargement...';

  @override
  String get supportedFormats => 'Formats pris en charge : MP3, WAV, M4A, OGG';

  @override
  String get victorySoundUploaded => 'Son de victoire téléchargé avec succès !';

  @override
  String get defeatSoundUploaded => 'Son de défaite téléchargé avec succès !';

  @override
  String uploadError(String error) {
    return 'Erreur lors du téléchargement : $error';
  }

  @override
  String get myProfile => 'Mon profil';

  @override
  String get refresh => 'Actualiser';

  @override
  String get profileRefreshed => 'Profil actualisé';

  @override
  String get personalInformation => 'Informations personnelles';

  @override
  String get memberSince => 'Membre depuis';

  @override
  String get avatarUpdated => 'Avatar mis à jour avec succès !';

  @override
  String get imageNotAvailable => 'Image non disponible';
}
