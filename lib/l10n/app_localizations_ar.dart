// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get welcomeTitle => 'مرحبا!';

  @override
  String get welcomeSubtitle => 'قم بتسجيل الدخول للمتابعة';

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
  String get continueWithGoogle => 'المتابعة مع جوجل';

  @override
  String get noAccount => 'ليس لديك حساب؟';

  @override
  String get register => 'إنشاء حساب';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get registerSubtitle => 'أدخل معلوماتك';

  @override
  String get firstName => 'الاسم الأول';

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
  String get errorEmailRequired => 'الرجاء إدخال بريدك الإلكتروني';

  @override
  String get errorInvalidEmail => 'البريد الإلكتروني غير صالح';

  @override
  String get errorPasswordRequired => 'الرجاء إدخال كلمة المرور';

  @override
  String get errorPasswordLength =>
      'يجب أن تحتوي كلمة المرور على 6 أحرف على الأقل';

  @override
  String get errorPasswordMatch => 'كلمات المرور غير متطابقة';

  @override
  String get errorFirstNameRequired => 'الرجاء إدخال اسمك الأول';

  @override
  String get errorLastNameRequired => 'الرجاء إدخال اسم عائلتك';

  @override
  String get errorPhoneRequired => 'الرجاء إدخال رقم هاتفك';

  @override
  String get errorInvalidPhone => 'رقم الهاتف غير صالح';

  @override
  String get errorAgeRequired => 'الرجاء إدخال عمرك';

  @override
  String get errorInvalidAge => 'يجب أن يكون العمر بين 13 و 120 سنة';

  @override
  String get errorUserNotFound => 'المستخدم غير موجود';

  @override
  String get errorWrongPassword => 'كلمة المرور خاطئة';

  @override
  String get errorUserDisabled => 'تم تعطيل هذا الحساب';

  @override
  String get errorEmailInUse => 'هذا البريد الإلكتروني مستخدم بالفعل';

  @override
  String get errorWeakPassword => 'كلمة المرور ضعيفة جدا';

  @override
  String get errorGeneric => 'حدث خطأ. يرجى المحاولة مرة أخرى.';

  @override
  String get errorGoogleSignIn => 'خطأ في تسجيل الدخول باستخدام جوجل';

  @override
  String get resetPasswordTitle => 'إعادة تعيين كلمة المرور';

  @override
  String get resetPasswordEmailSent => 'تم إرسال بريد إعادة التعيين';

  @override
  String get registrationSuccess => 'تم التسجيل بنجاح!';

  @override
  String get send => 'إرسال';

  @override
  String get cancel => 'إلغاء';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get logoutConfirmation => 'هل تريد حقًا تسجيل الخروج؟';

  @override
  String get startQuiz => 'ابدأ الاختبار';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get years => 'سنة';
}
