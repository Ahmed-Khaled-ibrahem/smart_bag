// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'الحقيبة الذكية';

  @override
  String get splashLoading => 'جارٍ التحضير…';

  @override
  String get homeTitle => 'الرئيسية';

  @override
  String get homePlaceholder => 'ستظهر حقيبتك الذكية هنا.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsTheme => 'المظهر';

  @override
  String get settingsThemeSystem => 'حسب النظام';

  @override
  String get settingsThemeLight => 'فاتح';

  @override
  String get settingsThemeDark => 'داكن';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsLanguageSystem => 'لغة النظام';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLanguageArabic => 'العربية';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get goHome => 'الذهاب للرئيسية';

  @override
  String get pageNotFound => 'الصفحة غير موجودة';

  @override
  String get errorNetwork =>
      'لا يوجد اتصال بالإنترنت. تحقق من الشبكة وحاول مرة أخرى.';

  @override
  String get errorTimeout => 'استغرق الطلب وقتًا طويلًا. حاول مرة أخرى.';

  @override
  String get errorPermissionDenied => 'ليس لديك صلاحية للقيام بهذا الإجراء.';

  @override
  String get errorNotFound => 'لم يتم العثور على البيانات المطلوبة.';

  @override
  String get errorServer => 'حدث خطأ من جهتنا. حاول مرة أخرى لاحقًا.';

  @override
  String get errorUnknown => 'حدث خطأ ما. حاول مرة أخرى.';
}
