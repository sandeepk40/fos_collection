import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'helpdesk_localizations_en.dart';

/// Callers can lookup localized strings with an instance of HelpDeskLocalizations
/// returned by `HelpDeskLocalizations.of(context)`.
///
/// Applications need to include `HelpDeskLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/helpdesk_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: HelpDeskLocalizations.localizationsDelegates,
///   supportedLocales: HelpDeskLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the HelpDeskLocalizations.supportedLocales
/// property.
abstract class HelpDeskLocalizations {
  HelpDeskLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static HelpDeskLocalizations of(BuildContext context) {
    return Localizations.of<HelpDeskLocalizations>(context, HelpDeskLocalizations)!;
  }

  static const LocalizationsDelegate<HelpDeskLocalizations> delegate = _HelpDeskLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en')
  ];

  /// No description provided for @helpdesk.
  ///
  /// In en, this message translates to:
  /// **'HelpDesk'**
  String get helpdesk;

  /// No description provided for @raiseTicket.
  ///
  /// In en, this message translates to:
  /// **'Raise a ticket'**
  String get raiseTicket;

  /// No description provided for @resolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get resolved;

  /// No description provided for @needHelpWithYourIssue.
  ///
  /// In en, this message translates to:
  /// **'Need a help with your issue?'**
  String get needHelpWithYourIssue;

  /// No description provided for @ticketDetail.
  ///
  /// In en, this message translates to:
  /// **'Ticket Details'**
  String get ticketDetail;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @issueType.
  ///
  /// In en, this message translates to:
  /// **'Issue type'**
  String get issueType;

  /// No description provided for @issueSubType.
  ///
  /// In en, this message translates to:
  /// **'Issue sub-type'**
  String get issueSubType;

  /// No description provided for @initialComments.
  ///
  /// In en, this message translates to:
  /// **'Initial Comments'**
  String get initialComments;

  /// No description provided for @attachments.
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get attachments;
}

class _HelpDeskLocalizationsDelegate extends LocalizationsDelegate<HelpDeskLocalizations> {
  const _HelpDeskLocalizationsDelegate();

  @override
  Future<HelpDeskLocalizations> load(Locale locale) {
    return SynchronousFuture<HelpDeskLocalizations>(lookupHelpDeskLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_HelpDeskLocalizationsDelegate old) => false;
}

HelpDeskLocalizations lookupHelpDeskLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return HelpDeskLocalizationsEn();
  }

  throw FlutterError(
    'HelpDeskLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
