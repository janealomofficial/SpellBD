import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';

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
    Locale('bn'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In bn, this message translates to:
  /// **'SpellBD'**
  String get appTitle;

  /// No description provided for @home.
  ///
  /// In bn, this message translates to:
  /// **'হোম'**
  String get home;

  /// No description provided for @levels.
  ///
  /// In bn, this message translates to:
  /// **'লেভেল'**
  String get levels;

  /// No description provided for @progress.
  ///
  /// In bn, this message translates to:
  /// **'অগ্রগতি'**
  String get progress;

  /// No description provided for @certificates.
  ///
  /// In bn, this message translates to:
  /// **'সার্টিফিকেট'**
  String get certificates;

  /// No description provided for @settings.
  ///
  /// In bn, this message translates to:
  /// **'সেটিংস'**
  String get settings;

  /// No description provided for @credits.
  ///
  /// In bn, this message translates to:
  /// **'ক্রেডিট'**
  String get credits;

  /// No description provided for @streak.
  ///
  /// In bn, this message translates to:
  /// **'স্ট্রিক'**
  String get streak;

  /// No description provided for @coins.
  ///
  /// In bn, this message translates to:
  /// **'কয়েন'**
  String get coins;

  /// No description provided for @continueLearning.
  ///
  /// In bn, this message translates to:
  /// **'অনুশীলন চালিয়ে যান'**
  String get continueLearning;

  /// No description provided for @reviewMistakes.
  ///
  /// In bn, this message translates to:
  /// **'ভুল শব্দগুলো রিভিউ করুন'**
  String get reviewMistakes;

  /// No description provided for @soundEnabled.
  ///
  /// In bn, this message translates to:
  /// **'সাউন্ড ইফেক্টস'**
  String get soundEnabled;

  /// No description provided for @hapticsEnabled.
  ///
  /// In bn, this message translates to:
  /// **'ভাইব্রেশন ও হ্যাপটিক ফিডব্যাক'**
  String get hapticsEnabled;

  /// No description provided for @darkMode.
  ///
  /// In bn, this message translates to:
  /// **'ডার্ক মোড'**
  String get darkMode;

  /// No description provided for @dailyReminder.
  ///
  /// In bn, this message translates to:
  /// **'দৈনিক অনুশীলনের সময়'**
  String get dailyReminder;

  /// No description provided for @learnerName.
  ///
  /// In bn, this message translates to:
  /// **'শিক্ষার্থীর নাম'**
  String get learnerName;

  /// No description provided for @language.
  ///
  /// In bn, this message translates to:
  /// **'ভাষা'**
  String get language;

  /// No description provided for @bengali.
  ///
  /// In bn, this message translates to:
  /// **'বাংলা'**
  String get bengali;

  /// No description provided for @english.
  ///
  /// In bn, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @saveChanges.
  ///
  /// In bn, this message translates to:
  /// **'সংরক্ষণ করুন'**
  String get saveChanges;

  /// No description provided for @nameLockedNote.
  ///
  /// In bn, this message translates to:
  /// **'প্রথম সার্টিফিকেট অর্জিত হওয়ার পর নাম লক করা হয়েছে'**
  String get nameLockedNote;

  /// No description provided for @onboardingTitle.
  ///
  /// In bn, this message translates to:
  /// **'স্বাগতম SpellBD-তে'**
  String get onboardingTitle;

  /// No description provided for @startPractice.
  ///
  /// In bn, this message translates to:
  /// **'অনুশীলন শুরু করুন'**
  String get startPractice;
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
      <String>['bn', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
