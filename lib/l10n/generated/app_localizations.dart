import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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
    Locale('es'),
  ];

  /// Application title shown in the OS task switcher.
  ///
  /// In en, this message translates to:
  /// **'Ek-Shathe'**
  String get appTitle;

  /// No description provided for @errorUnexpected.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorUnexpected;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network error. Please check your connection.'**
  String get errorNetwork;

  /// No description provided for @errorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Session expired. Please sign in again.'**
  String get errorUnauthorized;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'Not found'**
  String get errorNotFound;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get errorTitle;

  /// No description provided for @errorNoConnection.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Please check your network.'**
  String get errorNoConnection;

  /// No description provided for @errorTimeout.
  ///
  /// In en, this message translates to:
  /// **'Request timed out. Please try again.'**
  String get errorTimeout;

  /// No description provided for @errorServer.
  ///
  /// In en, this message translates to:
  /// **'Server error. Please try again later.'**
  String get errorServer;

  /// No description provided for @errorValidation.
  ///
  /// In en, this message translates to:
  /// **'Validation failed. Please check your input.'**
  String get errorValidation;

  /// No description provided for @errorRateLimit.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please wait a moment.'**
  String get errorRateLimit;

  /// No description provided for @errorCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request was cancelled.'**
  String get errorCancelled;

  /// No description provided for @errorSerialization.
  ///
  /// In en, this message translates to:
  /// **'Failed to process response. Please try again.'**
  String get errorSerialization;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password'**
  String get errorInvalidCredentials;

  /// No description provided for @errorRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Request failed. Please try again.'**
  String get errorRequestFailed;

  /// No description provided for @errorNoRefreshToken.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again.'**
  String get errorNoRefreshToken;

  /// No description provided for @errorLoginFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign in failed. Please try again.'**
  String get errorLoginFailed;

  /// No description provided for @errorTokenRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh your session. Please sign in again.'**
  String get errorTokenRefreshFailed;

  /// No description provided for @errorLoadUserFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load your profile. Please try again.'**
  String get errorLoadUserFailed;

  /// No description provided for @errorLoginMissingUser.
  ///
  /// In en, this message translates to:
  /// **'Sign in succeeded but your profile could not be loaded.'**
  String get errorLoginMissingUser;

  /// No description provided for @connectivityOffline.
  ///
  /// In en, this message translates to:
  /// **'You are offline'**
  String get connectivityOffline;

  /// No description provided for @connectivityRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get connectivityRetry;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginTitle;

  /// No description provided for @loginPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPasswordLabel;

  /// No description provided for @loginPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get loginPasswordRequired;

  /// No description provided for @loginSubmit.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginSubmit;

  /// No description provided for @loginInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password'**
  String get loginInvalidCredentials;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTitle;

  /// No description provided for @homeWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get homeWelcome;

  /// No description provided for @logoutAction.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get logoutAction;

  /// No description provided for @flavorLabel.
  ///
  /// In en, this message translates to:
  /// **'Flavor'**
  String get flavorLabel;

  /// No description provided for @baseUrlLabel.
  ///
  /// In en, this message translates to:
  /// **'API base URL'**
  String get baseUrlLabel;

  /// No description provided for @splashNoInternetTitle.
  ///
  /// In en, this message translates to:
  /// **'Unable to connect'**
  String get splashNoInternetTitle;

  /// No description provided for @splashNoInternetMessage.
  ///
  /// In en, this message translates to:
  /// **'Please check your internet connection and try again.'**
  String get splashNoInternetMessage;

  /// No description provided for @splashErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get splashErrorTitle;

  /// No description provided for @splashErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Please try again.'**
  String get splashErrorMessage;

  /// No description provided for @splashOkAction.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get splashOkAction;

  /// No description provided for @splashForceUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Required'**
  String get splashForceUpdateTitle;

  /// No description provided for @splashForceUpdateMessage.
  ///
  /// In en, this message translates to:
  /// **'A new version of Ek-Shathe is available. Please update to the latest version to continue.'**
  String get splashForceUpdateMessage;

  /// No description provided for @splashUpdateAvailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Available'**
  String get splashUpdateAvailableTitle;

  /// No description provided for @splashUpdateAvailableMessage.
  ///
  /// In en, this message translates to:
  /// **'A new version of Ek-Shathe is available. Please update to the latest version now.'**
  String get splashUpdateAvailableMessage;

  /// No description provided for @splashUpdateAction.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get splashUpdateAction;

  /// No description provided for @splashLaterAction.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get splashLaterAction;

  /// Email field label on login/register
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get loginEmailLabel;

  /// Email required validation
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get loginEmailRequired;

  /// Link from login to register
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get loginCreateAccount;

  /// Checkbox to save email and password on the device
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get loginRememberMe;

  /// No description provided for @loginWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginWelcomeTitle;

  /// No description provided for @loginWelcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue your journey'**
  String get loginWelcomeSubtitle;

  /// No description provided for @loginNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get loginNoAccount;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get registerTitle;

  /// No description provided for @registerNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get registerNameLabel;

  /// No description provided for @registerNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your name (at least 2 characters)'**
  String get registerNameRequired;

  /// No description provided for @registerPasswordMin.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get registerPasswordMin;

  /// No description provided for @registerSubmit.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get registerSubmit;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join us and start planning your adventures'**
  String get registerSubtitle;

  /// No description provided for @registerPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Must be at least 8 characters'**
  String get registerPasswordHint;

  /// No description provided for @registerHaveAccountPrefix.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get registerHaveAccountPrefix;

  /// No description provided for @registerHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get registerHaveAccount;

  /// No description provided for @registerSuccess.
  ///
  /// In en, this message translates to:
  /// **'Account created. Please sign in.'**
  String get registerSuccess;

  /// No description provided for @tripsDiscoverTab.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get tripsDiscoverTab;

  /// No description provided for @tripsMyTripsTab.
  ///
  /// In en, this message translates to:
  /// **'My Trips'**
  String get tripsMyTripsTab;

  /// No description provided for @notificationsTab.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get notificationsTab;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet.'**
  String get notificationsEmpty;

  /// No description provided for @notificationsMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notificationsMarkAllRead;

  /// No description provided for @tripsDiscoverTitle.
  ///
  /// In en, this message translates to:
  /// **'Discover trips'**
  String get tripsDiscoverTitle;

  /// No description provided for @tripsMyTripsTitle.
  ///
  /// In en, this message translates to:
  /// **'My trips'**
  String get tripsMyTripsTitle;

  /// No description provided for @tripsCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create trip'**
  String get tripsCreateTitle;

  /// No description provided for @tripsDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip details'**
  String get tripsDetailTitle;

  /// No description provided for @tripsDiscoverEmpty.
  ///
  /// In en, this message translates to:
  /// **'No open trips with seats right now. Pull to refresh or create one from My Trips.'**
  String get tripsDiscoverEmpty;

  /// No description provided for @tripsMyTripsEmpty.
  ///
  /// In en, this message translates to:
  /// **'You are not on any trips yet. Tap + to create one.'**
  String get tripsMyTripsEmpty;

  /// No description provided for @tripsRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get tripsRetry;

  /// No description provided for @tripsDestinationLabel.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get tripsDestinationLabel;

  /// No description provided for @tripsDestinationRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a destination'**
  String get tripsDestinationRequired;

  /// No description provided for @tripsTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title (optional)'**
  String get tripsTitleLabel;

  /// No description provided for @tripsOriginLabel.
  ///
  /// In en, this message translates to:
  /// **'Origin'**
  String get tripsOriginLabel;

  /// No description provided for @tripsDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get tripsDescriptionLabel;

  /// No description provided for @tripsCapacityLabel.
  ///
  /// In en, this message translates to:
  /// **'Capacity'**
  String get tripsCapacityLabel;

  /// No description provided for @tripsCapacityMin.
  ///
  /// In en, this message translates to:
  /// **'Capacity must be at least 2'**
  String get tripsCapacityMin;

  /// No description provided for @tripsStartDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get tripsStartDateLabel;

  /// No description provided for @tripsEndDateLabel.
  ///
  /// In en, this message translates to:
  /// **'End date'**
  String get tripsEndDateLabel;

  /// No description provided for @tripsPickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get tripsPickDate;

  /// No description provided for @tripsDatesRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose start and end dates'**
  String get tripsDatesRequired;

  /// No description provided for @tripsCreateSubmit.
  ///
  /// In en, this message translates to:
  /// **'Create trip'**
  String get tripsCreateSubmit;

  /// No description provided for @tripsMembersTitle.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get tripsMembersTitle;

  /// No description provided for @tripsPendingRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Pending join requests'**
  String get tripsPendingRequestsTitle;

  /// No description provided for @tripsNoPendingRequests.
  ///
  /// In en, this message translates to:
  /// **'No pending requests'**
  String get tripsNoPendingRequests;

  /// No description provided for @tripsJoinMessageLabel.
  ///
  /// In en, this message translates to:
  /// **'Message (optional)'**
  String get tripsJoinMessageLabel;

  /// No description provided for @tripsRequestJoin.
  ///
  /// In en, this message translates to:
  /// **'Request to join'**
  String get tripsRequestJoin;

  /// No description provided for @tripsJoinNotOpen.
  ///
  /// In en, this message translates to:
  /// **'This trip is not open for new members.'**
  String get tripsJoinNotOpen;

  /// No description provided for @tripsJoinFull.
  ///
  /// In en, this message translates to:
  /// **'This trip is full.'**
  String get tripsJoinFull;

  /// No description provided for @tripsAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get tripsAccept;

  /// No description provided for @tripsReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get tripsReject;

  /// No description provided for @tripsStartTrip.
  ///
  /// In en, this message translates to:
  /// **'Start trip'**
  String get tripsStartTrip;

  /// No description provided for @tripsStartNeedsMembers.
  ///
  /// In en, this message translates to:
  /// **'At least 2 members are required to start a trip.'**
  String get tripsStartNeedsMembers;

  /// No description provided for @tripsCancelTrip.
  ///
  /// In en, this message translates to:
  /// **'Cancel trip'**
  String get tripsCancelTrip;

  /// No description provided for @tripsActionSuccess.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get tripsActionSuccess;

  /// No description provided for @tripsExpensesAction.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get tripsExpensesAction;

  /// No description provided for @tripsBalancesAction.
  ///
  /// In en, this message translates to:
  /// **'Balances & settle'**
  String get tripsBalancesAction;

  /// No description provided for @expensesTitle.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expensesTitle;

  /// No description provided for @expensesCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Add expense'**
  String get expensesCreateTitle;

  /// No description provided for @expensesDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get expensesDetailTitle;

  /// No description provided for @expensesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No expenses yet.'**
  String get expensesEmpty;

  /// No description provided for @expensesLedgerLocked.
  ///
  /// In en, this message translates to:
  /// **'Ledger is locked after settlement.'**
  String get expensesLedgerLocked;

  /// No description provided for @expensesTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get expensesTitleLabel;

  /// No description provided for @expensesAmountBdtLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount (BDT)'**
  String get expensesAmountBdtLabel;

  /// No description provided for @expensesTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get expensesTypeLabel;

  /// No description provided for @expensesTypeShared.
  ///
  /// In en, this message translates to:
  /// **'Shared'**
  String get expensesTypeShared;

  /// No description provided for @expensesTypePersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get expensesTypePersonal;

  /// No description provided for @expensesPaidByLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid by'**
  String get expensesPaidByLabel;

  /// No description provided for @expensesParticipantsLabel.
  ///
  /// In en, this message translates to:
  /// **'Participants'**
  String get expensesParticipantsLabel;

  /// No description provided for @expensesCreateSubmit.
  ///
  /// In en, this message translates to:
  /// **'Save expense'**
  String get expensesCreateSubmit;

  /// No description provided for @expensesFormIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Please fill all required fields.'**
  String get expensesFormIncomplete;

  /// No description provided for @expensesSelectParticipants.
  ///
  /// In en, this message translates to:
  /// **'Select at least one participant.'**
  String get expensesSelectParticipants;

  /// No description provided for @expensesSharesTitle.
  ///
  /// In en, this message translates to:
  /// **'Shares'**
  String get expensesSharesTitle;

  /// No description provided for @expensesAdjustmentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Adjustments'**
  String get expensesAdjustmentsTitle;

  /// No description provided for @expensesNoAdjustments.
  ///
  /// In en, this message translates to:
  /// **'No adjustments yet.'**
  String get expensesNoAdjustments;

  /// No description provided for @expensesAdjustmentAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Adjustment amount (BDT)'**
  String get expensesAdjustmentAmountLabel;

  /// No description provided for @expensesAdjustmentReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get expensesAdjustmentReasonLabel;

  /// No description provided for @expensesAddAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Add adjustment'**
  String get expensesAddAdjustment;

  /// No description provided for @settlementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Balances & settle'**
  String get settlementsTitle;

  /// No description provided for @settlementsBalancesTitle.
  ///
  /// In en, this message translates to:
  /// **'Balances'**
  String get settlementsBalancesTitle;

  /// No description provided for @settlementsNoBalances.
  ///
  /// In en, this message translates to:
  /// **'No balance data yet.'**
  String get settlementsNoBalances;

  /// No description provided for @settlementsGenerate.
  ///
  /// In en, this message translates to:
  /// **'End trip & settle'**
  String get settlementsGenerate;

  /// No description provided for @settlementsGenerated.
  ///
  /// In en, this message translates to:
  /// **'Trip ended — settling transfers'**
  String get settlementsGenerated;

  /// No description provided for @settlementsWaitingOrganizer.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the organizer to end the trip and settle.'**
  String get settlementsWaitingOrganizer;

  /// No description provided for @settlementsTransfersTitle.
  ///
  /// In en, this message translates to:
  /// **'Suggested transfers'**
  String get settlementsTransfersTitle;

  /// No description provided for @settlementsMarkPaid.
  ///
  /// In en, this message translates to:
  /// **'Mark paid'**
  String get settlementsMarkPaid;

  /// No description provided for @settlementsConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm received'**
  String get settlementsConfirm;

  /// No description provided for @tripsEndAndSettle.
  ///
  /// In en, this message translates to:
  /// **'End trip & settle'**
  String get tripsEndAndSettle;

  /// No description provided for @tripsCompleteTrip.
  ///
  /// In en, this message translates to:
  /// **'Complete trip'**
  String get tripsCompleteTrip;

  /// No description provided for @tripsSettlingBanner.
  ///
  /// In en, this message translates to:
  /// **'Settling — confirm transfers to finish.'**
  String get tripsSettlingBanner;

  /// No description provided for @tripsAllSettledBanner.
  ///
  /// In en, this message translates to:
  /// **'All transfers confirmed. Organizer can complete the trip.'**
  String get tripsAllSettledBanner;

  /// No description provided for @tripsCompletedBanner.
  ///
  /// In en, this message translates to:
  /// **'This trip is completed.'**
  String get tripsCompletedBanner;

  /// No description provided for @tripsSettlingReadOnlyExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses are locked while settling.'**
  String get tripsSettlingReadOnlyExpenses;

  /// No description provided for @settlementsCompleteTrip.
  ///
  /// In en, this message translates to:
  /// **'Complete trip'**
  String get settlementsCompleteTrip;

  /// No description provided for @settlementsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Trip completed'**
  String get settlementsCompleted;

  /// No description provided for @settlementsAllConfirmed.
  ///
  /// In en, this message translates to:
  /// **'All transfers are confirmed.'**
  String get settlementsAllConfirmed;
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
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
