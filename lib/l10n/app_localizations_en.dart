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
  String get createAccount => 'Create an account';

  @override
  String get registerSubtitle => 'Fill in your information';

  @override
  String get firstName => 'First name';

  @override
  String get lastName => 'Last name';

  @override
  String get phone => 'Phone';

  @override
  String get age => 'Age';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get errorEmailRequired => 'Please enter your email';

  @override
  String get errorInvalidEmail => 'Invalid email';

  @override
  String get errorPasswordRequired => 'Please enter your password';

  @override
  String get errorPasswordLength =>
      'Password must be at least 6 characters long';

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
  String get errorWrongPassword => 'Incorrect password';

  @override
  String get errorUserDisabled => 'This account has been disabled';

  @override
  String get errorEmailInUse => 'This email is already in use';

  @override
  String get errorWeakPassword => 'The password is too weak';

  @override
  String get errorGeneric => 'An error occurred. Please try again.';

  @override
  String get errorGoogleSignIn => 'Error signing in with Google';

  @override
  String get resetPasswordTitle => 'Reset password';

  @override
  String get resetPasswordEmailSent => 'Password reset email sent';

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
  String get profile => 'Profile';

  @override
  String get years => 'years';

  @override
  String get chooseTheme => 'Choose a theme';

  @override
  String get configureShootMode => 'Configure SHOOT mode';

  @override
  String get createTheme => 'Create a theme';

  @override
  String get noThemesAvailable => 'No themes available';

  @override
  String get questions => 'questions';

  @override
  String get delete => 'Delete';

  @override
  String get deleteThemeTitle => 'Delete theme';

  @override
  String deleteThemeMessage(String themeName, int count) {
    return 'Do you really want to delete \"$themeName\" and all its $count questions?';
  }

  @override
  String get themeDeleted => 'Theme deleted';

  @override
  String get deletionError => 'Error while deleting';

  @override
  String get shootMode => 'SHOOT MODE';

  @override
  String get instantQuiz => 'Instant quiz!';

  @override
  String get tapToStartImmediately => 'Tap to start immediately';

  @override
  String get orChooseTheme => 'OR CHOOSE A THEME';

  @override
  String get noQuestionsAvailable => 'No questions available';

  @override
  String noQuestionsForTheme(String themeName) {
    return 'No questions available for $themeName';
  }

  @override
  String get addQuestion => 'Add a question';

  @override
  String get shootSettings => 'SHOOT Mode Settings';

  @override
  String get shootExplanation => 'Launches the quiz IMMEDIATELY';

  @override
  String get noQuestionsAsked => 'NO questions asked';

  @override
  String get usesPreferences => 'Uses your preferences below';

  @override
  String get favoriteTheme => 'Favorite theme';

  @override
  String get usedAutomaticallyShoot =>
      'Will be used automatically in SHOOT mode';

  @override
  String get numberOfQuestions => 'Number of questions';

  @override
  String approximateTime(int minutes) {
    return '≈ $minutes min';
  }

  @override
  String get difficulty => 'Difficulty';

  @override
  String get easy => 'Easy';

  @override
  String get medium => 'Medium';

  @override
  String get hard => 'Hard';

  @override
  String get savePreferences => 'Save preferences';

  @override
  String get saving => 'Saving...';

  @override
  String get shootPreferencesSaved => 'SHOOT preferences saved!';

  @override
  String get selectTheme => 'Please select a theme';

  @override
  String get shootPreferencesUpdated => 'SHOOT preferences updated!';

  @override
  String questionNumber(int current, int total) {
    return 'Question $current / $total';
  }

  @override
  String score(int score, int total) {
    return 'Score: $score / $total';
  }

  @override
  String get congratulations => 'Congratulations!';

  @override
  String get quizCompleted => 'Quiz Completed';

  @override
  String get restart => 'Restart';

  @override
  String get trueButton => 'TRUE';

  @override
  String get falseButton => 'FALSE';

  @override
  String get addQuestionTitle => 'Add a Question';

  @override
  String get questionText => 'Question';

  @override
  String get questionHint => 'e.g. France is in Europe';

  @override
  String get questionRequired => 'Question is required';

  @override
  String get questionTooShort => 'Question must be at least 10 characters long';

  @override
  String get theme => 'Theme';

  @override
  String get selectThemeHint => 'Please select a theme';

  @override
  String get themeLocked => 'Theme locked';

  @override
  String get difficultyLevel => 'Difficulty level';

  @override
  String get correctAnswer => 'Correct answer';

  @override
  String get imageOptional => 'Image (optional)';

  @override
  String get selectImage => 'Select an image';

  @override
  String get change => 'Change';

  @override
  String get remove => 'Remove';

  @override
  String get displayOrder => 'Display order';

  @override
  String get orderHint => 'e.g. 1, 2, 3...';

  @override
  String get orderHelper => 'Leave empty to add at the end';

  @override
  String get orderMustBePositive => 'Order must be a positive number';

  @override
  String get addQuestionButton => 'Add Question';

  @override
  String get adding => 'Adding...';

  @override
  String get questionAddedSuccess => 'Question added successfully!';

  @override
  String linkedToTheme(String themeName) {
    return 'This question will automatically be linked to \"$themeName\"';
  }

  @override
  String lockedTo(String themeName) {
    return 'Question linked to \"$themeName\"';
  }

  @override
  String get enrichQuiz => 'Create a new question to enrich the quiz';

  @override
  String limitedQuestions(int current, int max) {
    return 'Only $current/$max questions available';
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
  String get createThemeTitle => 'Create a Theme';

  @override
  String get themeName => 'Theme name';

  @override
  String get themeNameHint => 'e.g. Geography, History, Science';

  @override
  String get nameRequired => 'Name is required';

  @override
  String get nameTooShort => 'Name must be at least 3 characters long';

  @override
  String get description => 'Description';

  @override
  String get descriptionHint => 'Describe the content of this theme';

  @override
  String get descriptionRequired => 'Description is required';

  @override
  String get descriptionTooShort =>
      'Description must be at least 10 characters long';

  @override
  String get iconPath => 'Icon path (optional)';

  @override
  String get iconHint => 'e.g. assets/icons/geography.png';

  @override
  String get iconHelper => 'The icon must be inside the assets folder';

  @override
  String get createThemeButton => 'Create Theme';

  @override
  String get creating => 'Creating...';

  @override
  String get themeCreatedSuccess => 'Theme created successfully!';

  @override
  String get addQuestionsLater =>
      'You will be able to add questions to this theme later';

  @override
  String get organizeQuestions =>
      'Create a new theme to organize your questions';

  @override
  String get manageSounds => 'Sound Management';

  @override
  String get uploadSoundsInfo =>
      'Upload victory and defeat sounds for the quiz';

  @override
  String get victorySound => 'Victory Sound 🏆';

  @override
  String get victorySoundDesc => 'Played when the score is ≥ 50%';

  @override
  String get defeatSound => 'Defeat Sound 😢';

  @override
  String get defeatSoundDesc => 'Played when the score is < 50%';

  @override
  String get soundActive => 'Sound active and available';

  @override
  String get uploadSound => 'Upload sound';

  @override
  String get replaceSound => 'Replace sound';

  @override
  String get uploading => 'Uploading...';

  @override
  String get supportedFormats => 'Supported formats: MP3, WAV, M4A, OGG';

  @override
  String get victorySoundUploaded => 'Victory sound uploaded successfully!';

  @override
  String get defeatSoundUploaded => 'Defeat sound uploaded successfully!';

  @override
  String uploadError(String error) {
    return 'Error during upload: $error';
  }

  @override
  String get myProfile => 'My Profile';

  @override
  String get refresh => 'Refresh';

  @override
  String get profileRefreshed => 'Profile refreshed';

  @override
  String get personalInformation => 'Personal information';

  @override
  String get memberSince => 'Member since';

  @override
  String get avatarUpdated => 'Avatar updated successfully!';

  @override
  String get imageNotAvailable => 'Image not available';
}
