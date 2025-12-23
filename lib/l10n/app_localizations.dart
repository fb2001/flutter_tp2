import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome!'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get welcomeSubtitle;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get or;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get noAccount;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get register;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get createAccount;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fill in your information'**
  String get registerSubtitle;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get lastName;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// No description provided for @errorEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get errorEmailRequired;

  /// No description provided for @errorInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email'**
  String get errorInvalidEmail;

  /// No description provided for @errorPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get errorPasswordRequired;

  /// No description provided for @errorPasswordLength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters long'**
  String get errorPasswordLength;

  /// No description provided for @errorPasswordMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get errorPasswordMatch;

  /// No description provided for @errorFirstNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your first name'**
  String get errorFirstNameRequired;

  /// No description provided for @errorLastNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your last name'**
  String get errorLastNameRequired;

  /// No description provided for @errorPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number'**
  String get errorPhoneRequired;

  /// No description provided for @errorInvalidPhone.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone number'**
  String get errorInvalidPhone;

  /// No description provided for @errorAgeRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your age'**
  String get errorAgeRequired;

  /// No description provided for @errorInvalidAge.
  ///
  /// In en, this message translates to:
  /// **'Age must be between 13 and 120'**
  String get errorInvalidAge;

  /// No description provided for @errorUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'User not found'**
  String get errorUserNotFound;

  /// No description provided for @errorWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password'**
  String get errorWrongPassword;

  /// No description provided for @errorUserDisabled.
  ///
  /// In en, this message translates to:
  /// **'This account has been disabled'**
  String get errorUserDisabled;

  /// No description provided for @errorEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'This email is already in use'**
  String get errorEmailInUse;

  /// No description provided for @errorWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'The password is too weak'**
  String get errorWeakPassword;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'An error occurred. Please try again.'**
  String get errorGeneric;

  /// No description provided for @errorGoogleSignIn.
  ///
  /// In en, this message translates to:
  /// **'Error signing in with Google'**
  String get errorGoogleSignIn;

  /// No description provided for @resetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPasswordTitle;

  /// No description provided for @resetPasswordEmailSent.
  ///
  /// In en, this message translates to:
  /// **'Password reset email sent'**
  String get resetPasswordEmailSent;

  /// No description provided for @registrationSuccess.
  ///
  /// In en, this message translates to:
  /// **'Registration successful!'**
  String get registrationSuccess;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @logoutConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Do you really want to log out?'**
  String get logoutConfirmation;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @years.
  ///
  /// In en, this message translates to:
  /// **'years'**
  String get years;

  /// No description provided for @chooseTheme.
  ///
  /// In en, this message translates to:
  /// **'Choose a theme'**
  String get chooseTheme;

  /// No description provided for @configureShootMode.
  ///
  /// In en, this message translates to:
  /// **'Configure SHOOT mode'**
  String get configureShootMode;

  /// No description provided for @createTheme.
  ///
  /// In en, this message translates to:
  /// **'Create a theme'**
  String get createTheme;

  /// No description provided for @noThemesAvailable.
  ///
  /// In en, this message translates to:
  /// **'No themes available'**
  String get noThemesAvailable;

  /// No description provided for @questions.
  ///
  /// In en, this message translates to:
  /// **'questions'**
  String get questions;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteThemeTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete theme'**
  String get deleteThemeTitle;

  /// No description provided for @deleteThemeMessage.
  ///
  /// In en, this message translates to:
  /// **'Do you really want to delete \"{themeName}\" and all its {count} questions?'**
  String deleteThemeMessage(String themeName, int count);

  /// No description provided for @themeDeleted.
  ///
  /// In en, this message translates to:
  /// **'Theme deleted'**
  String get themeDeleted;

  /// No description provided for @deletionError.
  ///
  /// In en, this message translates to:
  /// **'Error while deleting'**
  String get deletionError;

  /// No description provided for @shootMode.
  ///
  /// In en, this message translates to:
  /// **'SHOOT MODE'**
  String get shootMode;

  /// No description provided for @instantQuiz.
  ///
  /// In en, this message translates to:
  /// **'Instant quiz!'**
  String get instantQuiz;

  /// No description provided for @tapToStartImmediately.
  ///
  /// In en, this message translates to:
  /// **'Tap to start immediately'**
  String get tapToStartImmediately;

  /// No description provided for @orChooseTheme.
  ///
  /// In en, this message translates to:
  /// **'OR CHOOSE A THEME'**
  String get orChooseTheme;

  /// No description provided for @noQuestionsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No questions available'**
  String get noQuestionsAvailable;

  /// No description provided for @noQuestionsForTheme.
  ///
  /// In en, this message translates to:
  /// **'No questions available for {themeName}'**
  String noQuestionsForTheme(String themeName);

  /// No description provided for @addQuestion.
  ///
  /// In en, this message translates to:
  /// **'Add a question'**
  String get addQuestion;

  /// No description provided for @shootSettings.
  ///
  /// In en, this message translates to:
  /// **'SHOOT Mode Settings'**
  String get shootSettings;

  /// No description provided for @shootExplanation.
  ///
  /// In en, this message translates to:
  /// **'Launches the quiz IMMEDIATELY'**
  String get shootExplanation;

  /// No description provided for @noQuestionsAsked.
  ///
  /// In en, this message translates to:
  /// **'NO questions asked'**
  String get noQuestionsAsked;

  /// No description provided for @usesPreferences.
  ///
  /// In en, this message translates to:
  /// **'Uses your preferences below'**
  String get usesPreferences;

  /// No description provided for @favoriteTheme.
  ///
  /// In en, this message translates to:
  /// **'Favorite theme'**
  String get favoriteTheme;

  /// No description provided for @usedAutomaticallyShoot.
  ///
  /// In en, this message translates to:
  /// **'Will be used automatically in SHOOT mode'**
  String get usedAutomaticallyShoot;

  /// No description provided for @numberOfQuestions.
  ///
  /// In en, this message translates to:
  /// **'Number of questions'**
  String get numberOfQuestions;

  /// No description provided for @approximateTime.
  ///
  /// In en, this message translates to:
  /// **'≈ {minutes} min'**
  String approximateTime(int minutes);

  /// No description provided for @difficulty.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get difficulty;

  /// No description provided for @easy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get easy;

  /// No description provided for @medium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get medium;

  /// No description provided for @hard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get hard;

  /// No description provided for @savePreferences.
  ///
  /// In en, this message translates to:
  /// **'Save preferences'**
  String get savePreferences;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// No description provided for @shootPreferencesSaved.
  ///
  /// In en, this message translates to:
  /// **'SHOOT preferences saved!'**
  String get shootPreferencesSaved;

  /// No description provided for @selectTheme.
  ///
  /// In en, this message translates to:
  /// **'Please select a theme'**
  String get selectTheme;

  /// No description provided for @shootPreferencesUpdated.
  ///
  /// In en, this message translates to:
  /// **'SHOOT preferences updated!'**
  String get shootPreferencesUpdated;

  /// No description provided for @questionNumber.
  ///
  /// In en, this message translates to:
  /// **'Question {current} / {total}'**
  String questionNumber(int current, int total);

  /// No description provided for @score.
  ///
  /// In en, this message translates to:
  /// **'Score: {score} / {total}'**
  String score(int score, int total);

  /// No description provided for @congratulations.
  ///
  /// In en, this message translates to:
  /// **'Congratulations!'**
  String get congratulations;

  /// No description provided for @quizCompleted.
  ///
  /// In en, this message translates to:
  /// **'Quiz Completed'**
  String get quizCompleted;

  /// No description provided for @restart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get restart;

  /// No description provided for @trueButton.
  ///
  /// In en, this message translates to:
  /// **'TRUE'**
  String get trueButton;

  /// No description provided for @falseButton.
  ///
  /// In en, this message translates to:
  /// **'FALSE'**
  String get falseButton;

  /// No description provided for @addQuestionTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a Question'**
  String get addQuestionTitle;

  /// No description provided for @questionText.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get questionText;

  /// No description provided for @questionHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. France is in Europe'**
  String get questionHint;

  /// No description provided for @questionRequired.
  ///
  /// In en, this message translates to:
  /// **'Question is required'**
  String get questionRequired;

  /// No description provided for @questionTooShort.
  ///
  /// In en, this message translates to:
  /// **'Question must be at least 10 characters long'**
  String get questionTooShort;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @selectThemeHint.
  ///
  /// In en, this message translates to:
  /// **'Please select a theme'**
  String get selectThemeHint;

  /// No description provided for @themeLocked.
  ///
  /// In en, this message translates to:
  /// **'Theme locked'**
  String get themeLocked;

  /// No description provided for @difficultyLevel.
  ///
  /// In en, this message translates to:
  /// **'Difficulty level'**
  String get difficultyLevel;

  /// No description provided for @correctAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct answer'**
  String get correctAnswer;

  /// No description provided for @imageOptional.
  ///
  /// In en, this message translates to:
  /// **'Image (optional)'**
  String get imageOptional;

  /// No description provided for @selectImage.
  ///
  /// In en, this message translates to:
  /// **'Select an image'**
  String get selectImage;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @displayOrder.
  ///
  /// In en, this message translates to:
  /// **'Display order'**
  String get displayOrder;

  /// No description provided for @orderHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 1, 2, 3...'**
  String get orderHint;

  /// No description provided for @orderHelper.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to add at the end'**
  String get orderHelper;

  /// No description provided for @orderMustBePositive.
  ///
  /// In en, this message translates to:
  /// **'Order must be a positive number'**
  String get orderMustBePositive;

  /// No description provided for @addQuestionButton.
  ///
  /// In en, this message translates to:
  /// **'Add Question'**
  String get addQuestionButton;

  /// No description provided for @adding.
  ///
  /// In en, this message translates to:
  /// **'Adding...'**
  String get adding;

  /// No description provided for @questionAddedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Question added successfully!'**
  String get questionAddedSuccess;

  /// No description provided for @linkedToTheme.
  ///
  /// In en, this message translates to:
  /// **'This question will automatically be linked to \"{themeName}\"'**
  String linkedToTheme(String themeName);

  /// No description provided for @lockedTo.
  ///
  /// In en, this message translates to:
  /// **'Question linked to \"{themeName}\"'**
  String lockedTo(String themeName);

  /// No description provided for @enrichQuiz.
  ///
  /// In en, this message translates to:
  /// **'Create a new question to enrich the quiz'**
  String get enrichQuiz;

  /// No description provided for @limitedQuestions.
  ///
  /// In en, this message translates to:
  /// **'Only {current}/{max} questions available'**
  String limitedQuestions(int current, int max);

  /// No description provided for @shootTitle.
  ///
  /// In en, this message translates to:
  /// **'SHOOT - {themeName}'**
  String shootTitle(String themeName);

  /// No description provided for @shootSummary.
  ///
  /// In en, this message translates to:
  /// **'{theme} • {count} Q • {difficulty}'**
  String shootSummary(String theme, int count, String difficulty);

  /// No description provided for @questionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} questions'**
  String questionsCount(int count);

  /// No description provided for @createThemeTitle.
  ///
  /// In en, this message translates to:
  /// **'Create a Theme'**
  String get createThemeTitle;

  /// No description provided for @themeName.
  ///
  /// In en, this message translates to:
  /// **'Theme name'**
  String get themeName;

  /// No description provided for @themeNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Geography, History, Science'**
  String get themeNameHint;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get nameRequired;

  /// No description provided for @nameTooShort.
  ///
  /// In en, this message translates to:
  /// **'Name must be at least 3 characters long'**
  String get nameTooShort;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @descriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Describe the content of this theme'**
  String get descriptionHint;

  /// No description provided for @descriptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Description is required'**
  String get descriptionRequired;

  /// No description provided for @descriptionTooShort.
  ///
  /// In en, this message translates to:
  /// **'Description must be at least 10 characters long'**
  String get descriptionTooShort;

  /// No description provided for @iconPath.
  ///
  /// In en, this message translates to:
  /// **'Icon path (optional)'**
  String get iconPath;

  /// No description provided for @iconHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. assets/icons/geography.png'**
  String get iconHint;

  /// No description provided for @iconHelper.
  ///
  /// In en, this message translates to:
  /// **'The icon must be inside the assets folder'**
  String get iconHelper;

  /// No description provided for @createThemeButton.
  ///
  /// In en, this message translates to:
  /// **'Create Theme'**
  String get createThemeButton;

  /// No description provided for @creating.
  ///
  /// In en, this message translates to:
  /// **'Creating...'**
  String get creating;

  /// No description provided for @themeCreatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Theme created successfully!'**
  String get themeCreatedSuccess;

  /// No description provided for @addQuestionsLater.
  ///
  /// In en, this message translates to:
  /// **'You will be able to add questions to this theme later'**
  String get addQuestionsLater;

  /// No description provided for @organizeQuestions.
  ///
  /// In en, this message translates to:
  /// **'Create a new theme to organize your questions'**
  String get organizeQuestions;

  /// No description provided for @manageSounds.
  ///
  /// In en, this message translates to:
  /// **'Sound Management'**
  String get manageSounds;

  /// No description provided for @uploadSoundsInfo.
  ///
  /// In en, this message translates to:
  /// **'Upload victory and defeat sounds for the quiz'**
  String get uploadSoundsInfo;

  /// No description provided for @victorySound.
  ///
  /// In en, this message translates to:
  /// **'Victory Sound 🏆'**
  String get victorySound;

  /// No description provided for @victorySoundDesc.
  ///
  /// In en, this message translates to:
  /// **'Played when the score is ≥ 50%'**
  String get victorySoundDesc;

  /// No description provided for @defeatSound.
  ///
  /// In en, this message translates to:
  /// **'Defeat Sound 😢'**
  String get defeatSound;

  /// No description provided for @defeatSoundDesc.
  ///
  /// In en, this message translates to:
  /// **'Played when the score is < 50%'**
  String get defeatSoundDesc;

  /// No description provided for @soundActive.
  ///
  /// In en, this message translates to:
  /// **'Sound active and available'**
  String get soundActive;

  /// No description provided for @uploadSound.
  ///
  /// In en, this message translates to:
  /// **'Upload sound'**
  String get uploadSound;

  /// No description provided for @replaceSound.
  ///
  /// In en, this message translates to:
  /// **'Replace sound'**
  String get replaceSound;

  /// No description provided for @uploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading...'**
  String get uploading;

  /// No description provided for @supportedFormats.
  ///
  /// In en, this message translates to:
  /// **'Supported formats: MP3, WAV, M4A, OGG'**
  String get supportedFormats;

  /// No description provided for @victorySoundUploaded.
  ///
  /// In en, this message translates to:
  /// **'Victory sound uploaded successfully!'**
  String get victorySoundUploaded;

  /// No description provided for @defeatSoundUploaded.
  ///
  /// In en, this message translates to:
  /// **'Defeat sound uploaded successfully!'**
  String get defeatSoundUploaded;

  /// No description provided for @uploadError.
  ///
  /// In en, this message translates to:
  /// **'Error during upload: {error}'**
  String uploadError(String error);

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @profileRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Profile refreshed'**
  String get profileRefreshed;

  /// No description provided for @personalInformation.
  ///
  /// In en, this message translates to:
  /// **'Personal information'**
  String get personalInformation;

  /// No description provided for @memberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since'**
  String get memberSince;

  /// No description provided for @avatarUpdated.
  ///
  /// In en, this message translates to:
  /// **'Avatar updated successfully!'**
  String get avatarUpdated;

  /// No description provided for @imageNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Image not available'**
  String get imageNotAvailable;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
