// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get engineerAppName => 'Dumper Ticket: Site Engineer';

  @override
  String get operatorAppName => 'Dumper Ticket: Operator';

  @override
  String get tabHome => 'Home';

  @override
  String get tabOperators => 'Operators';

  @override
  String get tabReports => 'Reports';

  @override
  String get tabAdmin => 'Admin';

  @override
  String get tabSettings => 'Settings';

  @override
  String get tabMyTrips => 'My trips';

  @override
  String get tripQr => 'Trip QR';

  @override
  String get showAtExit => 'Show this at the site exit';

  @override
  String get scanReceipt => 'Scan receipt QR';

  @override
  String get today => 'Today';

  @override
  String get ticketSaved => 'Ticket saved';

  @override
  String get rejected => 'Not accepted';

  @override
  String get checkPhoneTime => 'Check this phone\'s time';

  @override
  String get inSite => 'In site';

  @override
  String get offSite => 'Off site';

  @override
  String get setup => 'Set up';

  @override
  String get opId => 'Operator ID';

  @override
  String get name => 'Name';

  @override
  String get plate => 'Dumper plate';

  @override
  String get pin => 'PIN (4 to 6 numbers)';

  @override
  String get enterPin => 'Enter PIN';

  @override
  String get wrongPin => 'Wrong PIN';

  @override
  String get waitTry => 'Wait, then try again';

  @override
  String get save => 'Save';

  @override
  String get showToEngineer => 'Show this to the engineer';

  @override
  String get scanSite => 'Scan site QR';

  @override
  String get notThisQr => 'That is not the right QR';

  @override
  String get validFor => 'Valid for';

  @override
  String get expired => 'Expired. Make a new one.';

  @override
  String get noReceipt => 'No receipt';

  @override
  String get recorded => 'Trip recorded';

  @override
  String get pdfAll => 'PDF of all my trips';

  @override
  String get registerAgain => 'Show my registration QR';

  @override
  String get cameraWhy => 'The camera scans QR codes. No photos are saved.';

  @override
  String get go => 'Continue';

  @override
  String get notNow => 'Not now';

  @override
  String get locationWhy =>
      'Location checks that you are at the site. It stays on this phone.';

  @override
  String get gettingLocation => 'Finding your location…';

  @override
  String get openSky => 'No GPS. Move to open sky.';

  @override
  String get fakeGps => 'Turn off the fake location app.';

  @override
  String get checkSite => 'Check my place';

  @override
  String get changePin => 'Change PIN';

  @override
  String get newPin => 'New PIN (4 to 6 numbers)';

  @override
  String get pinChanged => 'PIN changed';

  @override
  String get fingerprint => 'Open with fingerprint';

  @override
  String get noFingerprint => 'Add a fingerprint in the phone settings first.';

  @override
  String get privacy => 'Privacy';

  @override
  String get licences => 'Licences';

  @override
  String get privacyText =>
      'Everything stays on this phone. No internet, no ads, no tracking. The camera only reads QR codes. Location is used only if your site turns the GPS check on, and only while the app is open.';

  @override
  String get addWidget => 'Add to home screen';

  @override
  String get widgetHelp =>
      'Long-press the home screen, choose Widgets, then this app.';
}
