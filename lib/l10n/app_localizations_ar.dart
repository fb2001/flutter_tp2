// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get welcomeTitle => 'مرحبًا!';

  @override
  String get welcomeSubtitle => 'سجّل الدخول للمتابعة';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get forgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get or => 'أو';

  @override
  String get continueWithGoogle => 'المتابعة باستخدام Google';

  @override
  String get noAccount => 'ليس لديك حساب؟';

  @override
  String get register => 'إنشاء حساب';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get registerSubtitle => 'يرجى إدخال معلوماتك';

  @override
  String get firstName => 'الاسم الشخصي';

  @override
  String get lastName => 'اسم العائلة';

  @override
  String get phone => 'رقم الهاتف';

  @override
  String get age => 'العمر';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get alreadyHaveAccount => 'لديك حساب بالفعل؟';

  @override
  String get errorEmailRequired => 'يرجى إدخال البريد الإلكتروني';

  @override
  String get errorInvalidEmail => 'البريد الإلكتروني غير صالح';

  @override
  String get errorPasswordRequired => 'يرجى إدخال كلمة المرور';

  @override
  String get errorPasswordLength =>
      'يجب أن تحتوي كلمة المرور على 6 أحرف على الأقل';

  @override
  String get errorPasswordMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get errorFirstNameRequired => 'يرجى إدخال الاسم الشخصي';

  @override
  String get errorLastNameRequired => 'يرجى إدخال اسم العائلة';

  @override
  String get errorPhoneRequired => 'يرجى إدخال رقم الهاتف';

  @override
  String get errorInvalidPhone => 'رقم الهاتف غير صالح';

  @override
  String get errorAgeRequired => 'يرجى إدخال العمر';

  @override
  String get errorInvalidAge => 'يجب أن يكون العمر بين 13 و120 سنة';

  @override
  String get errorUserNotFound => 'المستخدم غير موجود';

  @override
  String get errorWrongPassword => 'كلمة المرور غير صحيحة';

  @override
  String get errorUserDisabled => 'تم تعطيل هذا الحساب';

  @override
  String get errorEmailInUse => 'هذا البريد الإلكتروني مستخدم بالفعل';

  @override
  String get errorWeakPassword => 'كلمة المرور ضعيفة جدًا';

  @override
  String get errorGeneric => 'حدث خطأ. يرجى المحاولة مرة أخرى.';

  @override
  String get errorGoogleSignIn => 'خطأ أثناء تسجيل الدخول باستخدام Google';

  @override
  String get resetPasswordTitle => 'إعادة تعيين كلمة المرور';

  @override
  String get resetPasswordEmailSent => 'تم إرسال رسالة إعادة تعيين كلمة المرور';

  @override
  String get registrationSuccess => 'تم التسجيل بنجاح!';

  @override
  String get send => 'إرسال';

  @override
  String get cancel => 'إلغاء';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get logoutConfirmation => 'هل تريد تسجيل الخروج حقًا؟';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get years => 'سنة';

  @override
  String get chooseTheme => 'اختر موضوعًا';

  @override
  String get configureShootMode => 'إعداد وضع SHOOT';

  @override
  String get createTheme => 'إنشاء موضوع';

  @override
  String get noThemesAvailable => 'لا توجد مواضيع متاحة';

  @override
  String get questions => 'أسئلة';

  @override
  String get delete => 'حذف';

  @override
  String get deleteThemeTitle => 'حذف الموضوع';

  @override
  String deleteThemeMessage(String themeName, int count) {
    return 'هل تريد حقًا حذف \"$themeName\" وجميع أسئلته وعددها $count؟';
  }

  @override
  String get themeDeleted => 'تم حذف الموضوع';

  @override
  String get deletionError => 'خطأ أثناء الحذف';

  @override
  String get shootMode => 'وضع SHOOT';

  @override
  String get instantQuiz => 'اختبار فوري!';

  @override
  String get tapToStartImmediately => 'اضغط للبدء فورًا';

  @override
  String get orChooseTheme => 'أو اختر موضوعًا';

  @override
  String get noQuestionsAvailable => 'لا توجد أسئلة متاحة';

  @override
  String noQuestionsForTheme(String themeName) {
    return 'لا توجد أسئلة متاحة لموضوع $themeName';
  }

  @override
  String get addQuestion => 'إضافة سؤال';

  @override
  String get shootSettings => 'إعدادات وضع SHOOT';

  @override
  String get shootExplanation => 'يبدأ الاختبار فورًا';

  @override
  String get noQuestionsAsked => 'لم يتم طرح أي سؤال';

  @override
  String get usesPreferences => 'يستخدم تفضيلاتك أدناه';

  @override
  String get favoriteTheme => 'الموضوع المفضل';

  @override
  String get usedAutomaticallyShoot => 'سيُستخدم تلقائيًا في وضع SHOOT';

  @override
  String get numberOfQuestions => 'عدد الأسئلة';

  @override
  String approximateTime(int minutes) {
    return '≈ $minutes دقيقة';
  }

  @override
  String get difficulty => 'الصعوبة';

  @override
  String get easy => 'سهل';

  @override
  String get medium => 'متوسط';

  @override
  String get hard => 'صعب';

  @override
  String get savePreferences => 'حفظ التفضيلات';

  @override
  String get saving => 'جارٍ الحفظ...';

  @override
  String get shootPreferencesSaved => 'تم حفظ تفضيلات SHOOT!';

  @override
  String get selectTheme => 'يرجى اختيار موضوع';

  @override
  String get shootPreferencesUpdated => 'تم تحديث تفضيلات SHOOT!';

  @override
  String questionNumber(int current, int total) {
    return 'السؤال $current / $total';
  }

  @override
  String score(int score, int total) {
    return 'النتيجة: $score / $total';
  }

  @override
  String get congratulations => 'تهانينا!';

  @override
  String get quizCompleted => 'تم الانتهاء من الاختبار';

  @override
  String get restart => 'إعادة البدء';

  @override
  String get trueButton => 'صحيح';

  @override
  String get falseButton => 'خطأ';

  @override
  String get addQuestionTitle => 'إضافة سؤال';

  @override
  String get questionText => 'السؤال';

  @override
  String get questionHint => 'مثال: فرنسا تقع في أوروبا';

  @override
  String get questionRequired => 'السؤال مطلوب';

  @override
  String get questionTooShort => 'يجب أن يحتوي السؤال على 10 أحرف على الأقل';

  @override
  String get theme => 'الموضوع';

  @override
  String get selectThemeHint => 'يرجى اختيار موضوع';

  @override
  String get themeLocked => 'الموضوع مقفل';

  @override
  String get difficultyLevel => 'مستوى الصعوبة';

  @override
  String get correctAnswer => 'الإجابة الصحيحة';

  @override
  String get imageOptional => 'صورة (اختياري)';

  @override
  String get selectImage => 'اختيار صورة';

  @override
  String get change => 'تغيير';

  @override
  String get remove => 'حذف';

  @override
  String get displayOrder => 'ترتيب العرض';

  @override
  String get orderHint => 'مثال: 1، 2، 3...';

  @override
  String get orderHelper => 'اتركه فارغًا للإضافة في النهاية';

  @override
  String get orderMustBePositive => 'يجب أن يكون الترتيب رقمًا موجبًا';

  @override
  String get addQuestionButton => 'إضافة السؤال';

  @override
  String get adding => 'جارٍ الإضافة...';

  @override
  String get questionAddedSuccess => 'تمت إضافة السؤال بنجاح!';

  @override
  String linkedToTheme(String themeName) {
    return 'سيتم ربط هذا السؤال تلقائيًا بالموضوع \"$themeName\"';
  }

  @override
  String lockedTo(String themeName) {
    return 'السؤال مرتبط بالموضوع \"$themeName\"';
  }

  @override
  String get enrichQuiz => 'أنشئ سؤالًا جديدًا لإثراء الاختبار';

  @override
  String limitedQuestions(int current, int max) {
    return 'متوفر فقط $current/$max سؤال';
  }

  @override
  String shootTitle(String themeName) {
    return 'SHOOT - $themeName';
  }

  @override
  String shootSummary(String theme, int count, String difficulty) {
    return '$theme • $count س • $difficulty';
  }

  @override
  String questionsCount(int count) {
    return '$count سؤال';
  }

  @override
  String get createThemeTitle => 'إنشاء موضوع';

  @override
  String get themeName => 'اسم الموضوع';

  @override
  String get themeNameHint => 'مثال: الجغرافيا، التاريخ، العلوم';

  @override
  String get nameRequired => 'الاسم مطلوب';

  @override
  String get nameTooShort => 'يجب أن يحتوي الاسم على 3 أحرف على الأقل';

  @override
  String get description => 'الوصف';

  @override
  String get descriptionHint => 'صف محتوى هذا الموضوع';

  @override
  String get descriptionRequired => 'الوصف مطلوب';

  @override
  String get descriptionTooShort => 'يجب أن يحتوي الوصف على 10 أحرف على الأقل';

  @override
  String get iconPath => 'مسار الأيقونة (اختياري)';

  @override
  String get iconHint => 'مثال: assets/icons/geography.png';

  @override
  String get iconHelper => 'يجب أن تكون الأيقونة داخل مجلد assets';

  @override
  String get createThemeButton => 'إنشاء الموضوع';

  @override
  String get creating => 'جارٍ الإنشاء...';

  @override
  String get themeCreatedSuccess => 'تم إنشاء الموضوع بنجاح!';

  @override
  String get addQuestionsLater => 'يمكنك إضافة أسئلة إلى هذا الموضوع لاحقًا';

  @override
  String get organizeQuestions => 'أنشئ موضوعًا جديدًا لتنظيم أسئلتك';

  @override
  String get manageSounds => 'إدارة الأصوات';

  @override
  String get uploadSoundsInfo => 'تحميل أصوات الفوز والخسارة للاختبار';

  @override
  String get victorySound => 'صوت الفوز 🏆';

  @override
  String get victorySoundDesc => 'يتم تشغيله عندما تكون النتيجة ≥ 50٪';

  @override
  String get defeatSound => 'صوت الخسارة 😢';

  @override
  String get defeatSoundDesc => 'يتم تشغيله عندما تكون النتيجة < 50٪';

  @override
  String get soundActive => 'الصوت نشط ومتاح';

  @override
  String get uploadSound => 'تحميل صوت';

  @override
  String get replaceSound => 'استبدال الصوت';

  @override
  String get uploading => 'جارٍ التحميل...';

  @override
  String get supportedFormats => 'الصيغ المدعومة: MP3، WAV، M4A، OGG';

  @override
  String get victorySoundUploaded => 'تم تحميل صوت الفوز بنجاح!';

  @override
  String get defeatSoundUploaded => 'تم تحميل صوت الخسارة بنجاح!';

  @override
  String uploadError(String error) {
    return 'خطأ أثناء التحميل: $error';
  }

  @override
  String get myProfile => 'ملفي الشخصي';

  @override
  String get refresh => 'تحديث';

  @override
  String get profileRefreshed => 'تم تحديث الملف الشخصي';

  @override
  String get personalInformation => 'المعلومات الشخصية';

  @override
  String get memberSince => 'عضو منذ';

  @override
  String get avatarUpdated => 'تم تحديث الصورة الشخصية بنجاح!';

  @override
  String get imageNotAvailable => 'الصورة غير متوفرة';
}
