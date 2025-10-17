// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'नमूना फ्लटर ऐप';

  @override
  String get loginTitle => 'लॉगिन';

  @override
  String get usernameLabel => 'उपयोगकर्ता नाम';

  @override
  String get passwordLabel => 'पासवर्ड';

  @override
  String get loginButton => 'साइन इन';

  @override
  String get requiredField => 'यह फ़ील्ड आवश्यक है';

  @override
  String get homeTitle => 'डैशबोर्ड';

  @override
  String get logoutButton => 'लॉगआउट';

  @override
  String get totalOrders => 'कुल ऑर्डर';

  @override
  String get totalRevenue => 'कुल राजस्व';

  @override
  String get avgOrderValue => 'औसत ऑर्डर मूल्य';

  @override
  String get priceGraphTitle => 'कीमत (डमी)';
}
