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
  String get noAccount => 'Pas encore de compte ?';

  @override
  String get register => 'S\'inscrire';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get registerSubtitle => 'Remplissez vos informations';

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
  String get errorEmailRequired => 'Veuillez entrer votre email';

  @override
  String get errorInvalidEmail => 'Email invalide';

  @override
  String get errorPasswordRequired => 'Veuillez entrer votre mot de passe';

  @override
  String get errorPasswordLength =>
      'Le mot de passe doit contenir au moins 6 caractères';

  @override
  String get errorPasswordMatch => 'Les mots de passe ne correspondent pas';

  @override
  String get errorFirstNameRequired => 'Veuillez entrer votre prénom';

  @override
  String get errorLastNameRequired => 'Veuillez entrer votre nom';

  @override
  String get errorPhoneRequired => 'Veuillez entrer votre numéro de téléphone';

  @override
  String get errorInvalidPhone => 'Numéro de téléphone invalide';

  @override
  String get errorAgeRequired => 'Veuillez entrer votre âge';

  @override
  String get errorInvalidAge => 'L\'âge doit être entre 13 et 120 ans';

  @override
  String get errorUserNotFound => 'Utilisateur non trouvé';

  @override
  String get errorWrongPassword => 'Mot de passe incorrect';

  @override
  String get errorUserDisabled => 'Ce compte a été désactivé';

  @override
  String get errorEmailInUse => 'Cet email est déjà utilisé';

  @override
  String get errorWeakPassword => 'Le mot de passe est trop faible';

  @override
  String get errorGeneric => 'Une erreur s\'est produite. Veuillez réessayer.';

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
  String get startQuiz => 'Commencer le Quiz';

  @override
  String get profile => 'Profil';

  @override
  String get years => 'ans';
}
