// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get welcomeTitle => 'Welcome!';

  @override
  String get welcomeSubtitle => 'Sign in to continue';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get login => 'Login';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get or => 'OR';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get noAccount => 'Don\'t have an account?';

  @override
  String get register => 'Sign up';

  @override
  String get createAccount => 'Create Account';

  @override
  String get registerSubtitle => 'Fill in your information';

  @override
  String get firstName => 'First Name';

  @override
  String get lastName => 'Last Name';

  @override
  String get phone => 'Phone';

  @override
  String get age => 'Age';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get errorEmailRequired => 'Please enter your email';

  @override
  String get errorInvalidEmail => 'Invalid email';

  @override
  String get errorPasswordRequired => 'Please enter your password';

  @override
  String get errorPasswordLength => 'Password must be at least 6 characters';

  @override
  String get errorPasswordMatch => 'Passwords do not match';

  @override
  String get errorFirstNameRequired => 'Please enter your first name';

  @override
  String get errorLastNameRequired => 'Please enter your last name';

  @override
  String get errorPhoneRequired => 'Please enter your phone number';

  @override
  String get errorInvalidPhone => 'Invalid phone number';

  @override
  String get errorAgeRequired => 'Please enter your age';

  @override
  String get errorInvalidAge => 'Age must be between 13 and 120';

  @override
  String get errorUserNotFound => 'User not found';

  @override
  String get errorWrongPassword => 'Wrong password';

  @override
  String get errorUserDisabled => 'This account has been disabled';

  @override
  String get errorEmailInUse => 'This email is already in use';

  @override
  String get errorWeakPassword => 'Password is too weak';

  @override
  String get errorGeneric => 'An error occurred. Please try again.';

  @override
  String get errorGoogleSignIn => 'Error signing in with Google';

  @override
  String get resetPasswordTitle => 'Reset Password';

  @override
  String get resetPasswordEmailSent => 'Reset email sent';

  @override
  String get registrationSuccess => 'Registration successful!';

  @override
  String get send => 'Send';

  @override
  String get cancel => 'Cancel';

  @override
  String get logout => 'Logout';

  @override
  String get logoutConfirmation => 'Do you really want to log out?';

  @override
  String get startQuiz => 'Start Quiz';

  @override
  String get profile => 'Profile';

  @override
  String get years => 'years';
}
