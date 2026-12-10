import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ps.dart';
import 'app_localizations_ur.dart';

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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('en'),
    Locale('ps'),
    Locale('ur'),
  ];

  /// No description provided for @engineerAppName.
  ///
  /// In en, this message translates to:
  /// **'Dumper Ticket: Site Engineer'**
  String get engineerAppName;

  /// No description provided for @operatorAppName.
  ///
  /// In en, this message translates to:
  /// **'Dumper Ticket: Operator'**
  String get operatorAppName;

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabOperators.
  ///
  /// In en, this message translates to:
  /// **'Operators'**
  String get tabOperators;

  /// No description provided for @tabReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get tabReports;

  /// No description provided for @tabAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get tabAdmin;

  /// No description provided for @tabSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get tabSettings;

  /// No description provided for @tabMyTrips.
  ///
  /// In en, this message translates to:
  /// **'My trips'**
  String get tabMyTrips;

  /// No description provided for @tripQr.
  ///
  /// In en, this message translates to:
  /// **'Trip QR'**
  String get tripQr;

  /// No description provided for @showAtExit.
  ///
  /// In en, this message translates to:
  /// **'Show this at the site exit'**
  String get showAtExit;

  /// No description provided for @scanReceipt.
  ///
  /// In en, this message translates to:
  /// **'Scan receipt QR'**
  String get scanReceipt;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @ticketSaved.
  ///
  /// In en, this message translates to:
  /// **'Ticket saved'**
  String get ticketSaved;

  /// No description provided for @rejected.
  ///
  /// In en, this message translates to:
  /// **'Not accepted'**
  String get rejected;

  /// No description provided for @checkPhoneTime.
  ///
  /// In en, this message translates to:
  /// **'Check this phone\'s time'**
  String get checkPhoneTime;

  /// No description provided for @inSite.
  ///
  /// In en, this message translates to:
  /// **'In site'**
  String get inSite;

  /// No description provided for @offSite.
  ///
  /// In en, this message translates to:
  /// **'Off site'**
  String get offSite;

  /// No description provided for @setup.
  ///
  /// In en, this message translates to:
  /// **'Set up'**
  String get setup;

  /// No description provided for @opId.
  ///
  /// In en, this message translates to:
  /// **'Operator ID'**
  String get opId;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @plate.
  ///
  /// In en, this message translates to:
  /// **'Dumper plate'**
  String get plate;

  /// No description provided for @pin.
  ///
  /// In en, this message translates to:
  /// **'PIN (4 to 6 numbers)'**
  String get pin;

  /// No description provided for @enterPin.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN'**
  String get enterPin;

  /// No description provided for @wrongPin.
  ///
  /// In en, this message translates to:
  /// **'Wrong PIN'**
  String get wrongPin;

  /// No description provided for @waitTry.
  ///
  /// In en, this message translates to:
  /// **'Wait, then try again'**
  String get waitTry;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @showToEngineer.
  ///
  /// In en, this message translates to:
  /// **'Show this to the engineer'**
  String get showToEngineer;

  /// No description provided for @scanSite.
  ///
  /// In en, this message translates to:
  /// **'Scan site QR'**
  String get scanSite;

  /// No description provided for @notThisQr.
  ///
  /// In en, this message translates to:
  /// **'That is not the right QR'**
  String get notThisQr;

  /// No description provided for @validFor.
  ///
  /// In en, this message translates to:
  /// **'Valid for'**
  String get validFor;

  /// No description provided for @expired.
  ///
  /// In en, this message translates to:
  /// **'Expired. Make a new one.'**
  String get expired;

  /// No description provided for @noReceipt.
  ///
  /// In en, this message translates to:
  /// **'No receipt'**
  String get noReceipt;

  /// No description provided for @recorded.
  ///
  /// In en, this message translates to:
  /// **'Trip recorded'**
  String get recorded;

  /// No description provided for @pdfAll.
  ///
  /// In en, this message translates to:
  /// **'PDF of all my trips'**
  String get pdfAll;

  /// No description provided for @registerAgain.
  ///
  /// In en, this message translates to:
  /// **'Show my registration QR'**
  String get registerAgain;

  /// No description provided for @cameraWhy.
  ///
  /// In en, this message translates to:
  /// **'The camera scans QR codes. No photos are saved.'**
  String get cameraWhy;

  /// No description provided for @go.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get go;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @locationWhy.
  ///
  /// In en, this message translates to:
  /// **'Location checks that you are at the site. It stays on this phone.'**
  String get locationWhy;

  /// No description provided for @gettingLocation.
  ///
  /// In en, this message translates to:
  /// **'Finding your location…'**
  String get gettingLocation;

  /// No description provided for @openSky.
  ///
  /// In en, this message translates to:
  /// **'No GPS. Move to open sky.'**
  String get openSky;

  /// No description provided for @fakeGps.
  ///
  /// In en, this message translates to:
  /// **'Turn off the fake location app.'**
  String get fakeGps;

  /// No description provided for @checkSite.
  ///
  /// In en, this message translates to:
  /// **'Check my place'**
  String get checkSite;

  /// No description provided for @changePin.
  ///
  /// In en, this message translates to:
  /// **'Change PIN'**
  String get changePin;

  /// No description provided for @newPin.
  ///
  /// In en, this message translates to:
  /// **'New PIN (4 to 6 numbers)'**
  String get newPin;

  /// No description provided for @pinChanged.
  ///
  /// In en, this message translates to:
  /// **'PIN changed'**
  String get pinChanged;

  /// No description provided for @fingerprint.
  ///
  /// In en, this message translates to:
  /// **'Open with fingerprint'**
  String get fingerprint;

  /// No description provided for @noFingerprint.
  ///
  /// In en, this message translates to:
  /// **'Add a fingerprint in the phone settings first.'**
  String get noFingerprint;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @licences.
  ///
  /// In en, this message translates to:
  /// **'Licences'**
  String get licences;

  /// No description provided for @privacyText.
  ///
  /// In en, this message translates to:
  /// **'Everything stays on this phone. No internet, no ads, no tracking. The camera only reads QR codes. Location is used only if your site turns the GPS check on, and only while the app is open.'**
  String get privacyText;

  /// No description provided for @addWidget.
  ///
  /// In en, this message translates to:
  /// **'Add to home screen'**
  String get addWidget;

  /// No description provided for @widgetHelp.
  ///
  /// In en, this message translates to:
  /// **'Long-press the home screen, choose Widgets, then this app.'**
  String get widgetHelp;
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
      <String>['en', 'ps', 'ur'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ps':
      return AppLocalizationsPs();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
