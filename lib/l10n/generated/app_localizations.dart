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
  /// **'SafarNama'**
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
  /// **'A new version of SafarNama is available. Please update to the latest version to continue.'**
  String get splashForceUpdateMessage;

  /// No description provided for @splashUpdateAvailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Available'**
  String get splashUpdateAvailableTitle;

  /// No description provided for @splashUpdateAvailableMessage.
  ///
  /// In en, this message translates to:
  /// **'A new version of SafarNama is available. Please update to the latest version now.'**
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
  /// **'Create Account'**
  String get loginCreateAccount;

  /// Checkbox to save email and password on the device
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get loginRememberMe;

  /// No description provided for @loginWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get loginWelcomeTitle;

  /// No description provided for @loginWelcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in and explore your next adventure'**
  String get loginWelcomeSubtitle;

  /// No description provided for @loginNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get loginNoAccount;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get registerTitle;

  /// No description provided for @registerNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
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
  /// **'Account created. Check your email for the code.'**
  String get registerSuccess;

  /// No description provided for @authEmailHint.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get authEmailHint;

  /// No description provided for @authNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get authNameHint;

  /// No description provided for @loginPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get loginPasswordHint;

  /// No description provided for @registerPasswordPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Create a password'**
  String get registerPasswordPlaceholder;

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

  /// No description provided for @profileTab.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTab;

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

  /// No description provided for @notificationsUnreadTab.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get notificationsUnreadTab;

  /// No description provided for @notificationsAllTab.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get notificationsAllTab;

  /// No description provided for @notificationsUnreadEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'All caught up!'**
  String get notificationsUnreadEmptyTitle;

  /// No description provided for @notificationsUnreadEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'You have no unread notifications.'**
  String get notificationsUnreadEmptySubtitle;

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

  /// No description provided for @tripsJoinRequestPendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Request sent'**
  String get tripsJoinRequestPendingTitle;

  /// No description provided for @tripsJoinRequestPendingBody.
  ///
  /// In en, this message translates to:
  /// **'Your join request is waiting for the organizer to respond.'**
  String get tripsJoinRequestPendingBody;

  /// No description provided for @tripsJoinRequestRejectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Request declined'**
  String get tripsJoinRequestRejectedTitle;

  /// No description provided for @tripsJoinRequestRejectedBody.
  ///
  /// In en, this message translates to:
  /// **'The organizer declined your last request. You can send a new one.'**
  String get tripsJoinRequestRejectedBody;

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

  /// No description provided for @tripsInviteAction.
  ///
  /// In en, this message translates to:
  /// **'Invite people'**
  String get tripsInviteAction;

  /// No description provided for @tripsInviteTitle.
  ///
  /// In en, this message translates to:
  /// **'Invite people'**
  String get tripsInviteTitle;

  /// No description provided for @tripsInviteSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name or email'**
  String get tripsInviteSearchHint;

  /// No description provided for @tripsInviteSearchPrompt.
  ///
  /// In en, this message translates to:
  /// **'Type at least 2 characters to find people.'**
  String get tripsInviteSearchPrompt;

  /// No description provided for @tripsInviteNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matching users'**
  String get tripsInviteNoResults;

  /// No description provided for @tripsInviteSend.
  ///
  /// In en, this message translates to:
  /// **'Invite'**
  String get tripsInviteSend;

  /// No description provided for @tripsInvitePending.
  ///
  /// In en, this message translates to:
  /// **'Invited'**
  String get tripsInvitePending;

  /// No description provided for @tripsInvitedSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Invited'**
  String get tripsInvitedSectionTitle;

  /// No description provided for @tripsNoPendingInvitations.
  ///
  /// In en, this message translates to:
  /// **'No pending invitations'**
  String get tripsNoPendingInvitations;

  /// No description provided for @tripsInviteCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel invitation'**
  String get tripsInviteCancel;

  /// No description provided for @tripsInvitationTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re invited'**
  String get tripsInvitationTitle;

  /// No description provided for @tripsInvitationBody.
  ///
  /// In en, this message translates to:
  /// **'The organizer invited you to join this trip. Accept to become a member.'**
  String get tripsInvitationBody;

  /// No description provided for @tripsInvitationAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get tripsInvitationAccept;

  /// No description provided for @tripsInvitationDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get tripsInvitationDecline;

  /// No description provided for @tripsInviteFull.
  ///
  /// In en, this message translates to:
  /// **'The trip is full, so no one else can be invited.'**
  String get tripsInviteFull;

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
  /// **'Settlements'**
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

  /// No description provided for @expensesTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Breakfast, Hotel, Car rent'**
  String get expensesTitleHint;

  /// No description provided for @expensesSplitEquallyLabel.
  ///
  /// In en, this message translates to:
  /// **'Split equally between'**
  String get expensesSplitEquallyLabel;

  /// No description provided for @expensesSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get expensesSelectAll;

  /// No description provided for @expensesDeselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect all'**
  String get expensesDeselectAll;

  /// No description provided for @expensesShareAmount.
  ///
  /// In en, this message translates to:
  /// **'Share {amount}'**
  String expensesShareAmount(String amount);

  /// No description provided for @expensesTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a title for this expense.'**
  String get expensesTitleRequired;

  /// No description provided for @expensesAmountRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount greater than 0.'**
  String get expensesAmountRequired;

  /// No description provided for @expensesMinParticipants.
  ///
  /// In en, this message translates to:
  /// **'Select at least 2 people to split this expense.'**
  String get expensesMinParticipants;

  /// No description provided for @expensesNotEnoughMembers.
  ///
  /// In en, this message translates to:
  /// **'At least 2 active members are needed to add a shared expense.'**
  String get expensesNotEnoughMembers;

  /// No description provided for @expensesSharesTitle.
  ///
  /// In en, this message translates to:
  /// **'Shares'**
  String get expensesSharesTitle;

  /// No description provided for @expensesReceiptLabel.
  ///
  /// In en, this message translates to:
  /// **'Receipt (optional)'**
  String get expensesReceiptLabel;

  /// No description provided for @expensesReceiptHint.
  ///
  /// In en, this message translates to:
  /// **'Attach a screenshot or invoice photo to support this expense.'**
  String get expensesReceiptHint;

  /// No description provided for @expensesReceiptAdd.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get expensesReceiptAdd;

  /// No description provided for @expensesReceiptChange.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get expensesReceiptChange;

  /// No description provided for @expensesReceiptRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get expensesReceiptRemove;

  /// No description provided for @expensesReceiptCamera.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get expensesReceiptCamera;

  /// No description provided for @expensesReceiptGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get expensesReceiptGallery;

  /// No description provided for @expensesReceiptSection.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get expensesReceiptSection;

  /// No description provided for @expensesReceiptOpen.
  ///
  /// In en, this message translates to:
  /// **'View receipt'**
  String get expensesReceiptOpen;

  /// No description provided for @settlementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settlements'**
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

  /// No description provided for @settlementsProofLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment proof (optional)'**
  String get settlementsProofLabel;

  /// No description provided for @settlementsProofHint.
  ///
  /// In en, this message translates to:
  /// **'Attach a screenshot or photo of the transfer.'**
  String get settlementsProofHint;

  /// No description provided for @settlementsProofAdd.
  ///
  /// In en, this message translates to:
  /// **'Add proof'**
  String get settlementsProofAdd;

  /// No description provided for @settlementsProofChange.
  ///
  /// In en, this message translates to:
  /// **'Change proof'**
  String get settlementsProofChange;

  /// No description provided for @settlementsProofRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get settlementsProofRemove;

  /// No description provided for @settlementsProofView.
  ///
  /// In en, this message translates to:
  /// **'View proof'**
  String get settlementsProofView;

  /// No description provided for @settlementsMarkPaidTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark this transfer as paid?'**
  String get settlementsMarkPaidTitle;

  /// No description provided for @settlementsMarkPaidConfirm.
  ///
  /// In en, this message translates to:
  /// **'Mark paid'**
  String get settlementsMarkPaidConfirm;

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

  /// No description provided for @profileMyTitle.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get profileMyTitle;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get profileNameLabel;

  /// No description provided for @profileEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get profileEmailLabel;

  /// No description provided for @profileMemberSinceLabel.
  ///
  /// In en, this message translates to:
  /// **'Member since'**
  String get profileMemberSinceLabel;

  /// No description provided for @profileEditName.
  ///
  /// In en, this message translates to:
  /// **'Edit name'**
  String get profileEditName;

  /// No description provided for @profileChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get profileChangePhoto;

  /// No description provided for @profileSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get profileSave;

  /// No description provided for @profileCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get profileCancel;

  /// No description provided for @profileNameUpdated.
  ///
  /// In en, this message translates to:
  /// **'Name updated'**
  String get profileNameUpdated;

  /// No description provided for @profileAvatarUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile photo updated'**
  String get profileAvatarUpdated;

  /// No description provided for @profileAvatarUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not upload profile photo'**
  String get profileAvatarUploadFailed;

  /// No description provided for @profileNameTooShort.
  ///
  /// In en, this message translates to:
  /// **'Name must be at least 2 characters'**
  String get profileNameTooShort;

  /// No description provided for @profileEmailReadOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'Email is visible on profiles and cannot be changed here.'**
  String get profileEmailReadOnlyHint;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @endTripDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'End this trip?'**
  String get endTripDialogTitle;

  /// No description provided for @endTripDialogMessage.
  ///
  /// In en, this message translates to:
  /// **'Expenses will be locked and SafarNama will work out who pays whom. This can\'t be undone.'**
  String get endTripDialogMessage;

  /// No description provided for @endTripDialogConfirm.
  ///
  /// In en, this message translates to:
  /// **'End trip'**
  String get endTripDialogConfirm;

  /// No description provided for @cancelTripDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this trip?'**
  String get cancelTripDialogTitle;

  /// No description provided for @cancelTripDialogMessage.
  ///
  /// In en, this message translates to:
  /// **'The trip will be closed for everyone and no one can join it anymore. This can\'t be undone.'**
  String get cancelTripDialogMessage;

  /// No description provided for @cancelTripDialogConfirm.
  ///
  /// In en, this message translates to:
  /// **'Yes, cancel trip'**
  String get cancelTripDialogConfirm;

  /// No description provided for @cancelTripDialogKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep trip'**
  String get cancelTripDialogKeep;

  /// No description provided for @logoutDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get logoutDialogTitle;

  /// No description provided for @logoutDialogMessage.
  ///
  /// In en, this message translates to:
  /// **'You\'ll need to sign in again to see your trips and expenses.'**
  String get logoutDialogMessage;

  /// No description provided for @logoutDialogConfirm.
  ///
  /// In en, this message translates to:
  /// **'Yes, log out'**
  String get logoutDialogConfirm;

  /// No description provided for @logoutDialogKeep.
  ///
  /// In en, this message translates to:
  /// **'Stay signed in'**
  String get logoutDialogKeep;

  /// No description provided for @expensesTotalSpent.
  ///
  /// In en, this message translates to:
  /// **'Total spent'**
  String get expensesTotalSpent;

  /// No description provided for @expensesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No expenses} =1{1 expense} other{{count} expenses}}'**
  String expensesCount(int count);

  /// No description provided for @expensesPaidBy.
  ///
  /// In en, this message translates to:
  /// **'Paid by {name}'**
  String expensesPaidBy(String name);

  /// No description provided for @expensesAllTitle.
  ///
  /// In en, this message translates to:
  /// **'All expenses'**
  String get expensesAllTitle;

  /// No description provided for @expensesEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add your first expense to start splitting costs.'**
  String get expensesEmptySubtitle;

  /// No description provided for @settlementsTripTotal.
  ///
  /// In en, this message translates to:
  /// **'Trip total'**
  String get settlementsTripTotal;

  /// No description provided for @settlementsYouOwe.
  ///
  /// In en, this message translates to:
  /// **'You owe {amount}'**
  String settlementsYouOwe(String amount);

  /// No description provided for @settlementsYouGetBack.
  ///
  /// In en, this message translates to:
  /// **'You get back {amount}'**
  String settlementsYouGetBack(String amount);

  /// No description provided for @settlementsAllSquare.
  ///
  /// In en, this message translates to:
  /// **'You\'re all square'**
  String get settlementsAllSquare;

  /// No description provided for @settlementsPaidLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get settlementsPaidLabel;

  /// No description provided for @settlementsShareLabel.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get settlementsShareLabel;

  /// No description provided for @settlementsGetsBack.
  ///
  /// In en, this message translates to:
  /// **'Gets back'**
  String get settlementsGetsBack;

  /// No description provided for @settlementsOwes.
  ///
  /// In en, this message translates to:
  /// **'Owes'**
  String get settlementsOwes;

  /// No description provided for @settlementsSettled.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get settlementsSettled;

  /// No description provided for @settlementsYouTag.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get settlementsYouTag;

  /// No description provided for @settlementsStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get settlementsStatusPending;

  /// No description provided for @settlementsStatusMarkedPaid.
  ///
  /// In en, this message translates to:
  /// **'Marked paid'**
  String get settlementsStatusMarkedPaid;

  /// No description provided for @settlementsStatusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get settlementsStatusConfirmed;

  /// No description provided for @expensesSplitBetween.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Split with 1 person} other{Split between {count} people}}'**
  String expensesSplitBetween(int count);

  /// No description provided for @expensesPayerTag.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get expensesPayerTag;

  /// No description provided for @expensesDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this expense?'**
  String get expensesDeleteTitle;

  /// No description provided for @expensesDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'It will be removed from the trip and everyone\'s balances will be recalculated.'**
  String get expensesDeleteMessage;

  /// No description provided for @expensesDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get expensesDeleteConfirm;

  /// No description provided for @tripsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search trips here...'**
  String get tripsSearchHint;

  /// No description provided for @tripsMySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search your trips'**
  String get tripsMySearchHint;

  /// No description provided for @tripsSearchClear.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get tripsSearchClear;

  /// No description provided for @tripsDateRangeAny.
  ///
  /// In en, this message translates to:
  /// **'Any dates'**
  String get tripsDateRangeAny;

  /// No description provided for @tripsDateRangeHelp.
  ///
  /// In en, this message translates to:
  /// **'Select trip dates'**
  String get tripsDateRangeHelp;

  /// No description provided for @tripsDateRangeClear.
  ///
  /// In en, this message translates to:
  /// **'Clear dates'**
  String get tripsDateRangeClear;

  /// No description provided for @tripsFiltersClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get tripsFiltersClearAll;

  /// No description provided for @tripsFilterNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No trips found'**
  String get tripsFilterNoResultsTitle;

  /// No description provided for @tripsFilterNoResultsBody.
  ///
  /// In en, this message translates to:
  /// **'Try different keywords or a wider date range.'**
  String get tripsFilterNoResultsBody;

  /// No description provided for @tripsMyFilterNoResultsBody.
  ///
  /// In en, this message translates to:
  /// **'None of your trips match this search.'**
  String get tripsMyFilterNoResultsBody;

  /// No description provided for @tripsResultCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 trip found} other{{count} trips found}}'**
  String tripsResultCount(int count);

  /// No description provided for @discoverGreeting.
  ///
  /// In en, this message translates to:
  /// **'👋 Hi {name}!'**
  String discoverGreeting(String name);

  /// No description provided for @discoverGreetingFallback.
  ///
  /// In en, this message translates to:
  /// **'👋 Hi there'**
  String get discoverGreetingFallback;

  /// No description provided for @discoverHeadline.
  ///
  /// In en, this message translates to:
  /// **'Where to next?'**
  String get discoverHeadline;

  /// No description provided for @discoverDatesThisWeekend.
  ///
  /// In en, this message translates to:
  /// **'This weekend'**
  String get discoverDatesThisWeekend;

  /// No description provided for @discoverDatesNextWeek.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get discoverDatesNextWeek;

  /// No description provided for @discoverDatesThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get discoverDatesThisMonth;

  /// No description provided for @discoverDatesNextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get discoverDatesNextMonth;

  /// No description provided for @discoverPickDates.
  ///
  /// In en, this message translates to:
  /// **'Pick dates'**
  String get discoverPickDates;

  /// No description provided for @discoverDepartingSoon.
  ///
  /// In en, this message translates to:
  /// **'Departing soon'**
  String get discoverDepartingSoon;

  /// No description provided for @myTripsEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Your adventures'**
  String get myTripsEyebrow;

  /// No description provided for @bookmarksTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved trips'**
  String get bookmarksTitle;

  /// No description provided for @bookmarksEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved trips yet'**
  String get bookmarksEmptyTitle;

  /// No description provided for @bookmarksEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the bookmark on any trip to keep it here.'**
  String get bookmarksEmptyBody;

  /// No description provided for @bookmarksCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing saved} =1{1 trip saved} other{{count} trips saved}}'**
  String bookmarksCount(int count);

  /// No description provided for @bookmarkAdd.
  ///
  /// In en, this message translates to:
  /// **'Save trip'**
  String get bookmarkAdd;

  /// No description provided for @bookmarkRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved'**
  String get bookmarkRemove;

  /// No description provided for @tripCardDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String tripCardDays(int count);

  /// No description provided for @tripCardSeatsLeft.
  ///
  /// In en, this message translates to:
  /// **'{left} of {capacity} seats left'**
  String tripCardSeatsLeft(int left, int capacity);

  /// No description provided for @tripCardJoinRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Join request sent'**
  String get tripCardJoinRequestSent;

  /// No description provided for @tripCardFull.
  ///
  /// In en, this message translates to:
  /// **'Trip is full'**
  String get tripCardFull;

  /// No description provided for @tripStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get tripStatusOpen;

  /// No description provided for @tripStatusStarted.
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get tripStatusStarted;

  /// No description provided for @tripStatusSettling.
  ///
  /// In en, this message translates to:
  /// **'Settling'**
  String get tripStatusSettling;

  /// No description provided for @tripStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get tripStatusCompleted;

  /// No description provided for @notificationsToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get notificationsToday;

  /// No description provided for @notificationsYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get notificationsYesterday;

  /// No description provided for @notificationsEarlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get notificationsEarlier;

  /// No description provided for @profileAccountSection.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get profileAccountSection;

  /// No description provided for @profileEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get profileEdit;

  /// No description provided for @profileEmailVisibleLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get profileEmailVisibleLabel;

  /// No description provided for @profileLogOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get profileLogOut;

  /// No description provided for @createTripRoute.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get createTripRoute;

  /// No description provided for @createTripFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get createTripFrom;

  /// No description provided for @createTripTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get createTripTo;

  /// No description provided for @createTripOriginHint.
  ///
  /// In en, this message translates to:
  /// **'Origin, e.g. Dhaka'**
  String get createTripOriginHint;

  /// No description provided for @createTripDestinationHint.
  ///
  /// In en, this message translates to:
  /// **'Destination, e.g. Sylhet'**
  String get createTripDestinationHint;

  /// No description provided for @createTripSwap.
  ///
  /// In en, this message translates to:
  /// **'Swap origin and destination'**
  String get createTripSwap;

  /// No description provided for @createTripDates.
  ///
  /// In en, this message translates to:
  /// **'Dates'**
  String get createTripDates;

  /// No description provided for @createTripStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get createTripStart;

  /// No description provided for @createTripEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get createTripEnd;

  /// No description provided for @createTripSeats.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get createTripSeats;

  /// No description provided for @createTripSeatsHint.
  ///
  /// In en, this message translates to:
  /// **'Including you'**
  String get createTripSeatsHint;

  /// No description provided for @createTripSeatsLess.
  ///
  /// In en, this message translates to:
  /// **'Fewer seats'**
  String get createTripSeatsLess;

  /// No description provided for @createTripSeatsMore.
  ///
  /// In en, this message translates to:
  /// **'More seats'**
  String get createTripSeatsMore;

  /// No description provided for @createTripDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get createTripDetails;

  /// No description provided for @createTripTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get createTripTitle;

  /// No description provided for @createTripTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Tea gardens weekend'**
  String get createTripTitleHint;

  /// No description provided for @createTripDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get createTripDescription;

  /// No description provided for @createTripDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Plan, budget, what to bring…'**
  String get createTripDescriptionHint;

  /// No description provided for @createTripOriginRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter where you\'re starting from'**
  String get createTripOriginRequired;

  /// No description provided for @createTripTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Give your trip a title'**
  String get createTripTitleRequired;

  /// No description provided for @createTripDescriptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Add a short description'**
  String get createTripDescriptionRequired;

  /// No description provided for @tripStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get tripStatusCancelled;

  /// No description provided for @tripStatMembers.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get tripStatMembers;

  /// No description provided for @tripStatSeatsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Seat left} other{Seats left}}'**
  String tripStatSeatsLeft(int count);

  /// No description provided for @tripStatDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get tripStatDuration;

  /// No description provided for @tripAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About this trip'**
  String get tripAboutTitle;

  /// No description provided for @tripMembersOf.
  ///
  /// In en, this message translates to:
  /// **'{count} of {capacity}'**
  String tripMembersOf(int count, int capacity);

  /// No description provided for @tripRoleOrganizer.
  ///
  /// In en, this message translates to:
  /// **'Organizer'**
  String get tripRoleOrganizer;

  /// No description provided for @tripRoleMember.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get tripRoleMember;

  /// No description provided for @tripHostTag.
  ///
  /// In en, this message translates to:
  /// **'Host'**
  String get tripHostTag;

  /// No description provided for @tripJoinTitle.
  ///
  /// In en, this message translates to:
  /// **'Want to join?'**
  String get tripJoinTitle;

  /// No description provided for @tripJoinHint.
  ///
  /// In en, this message translates to:
  /// **'Say hello to the organizer…'**
  String get tripJoinHint;

  /// No description provided for @expensesAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get expensesAmountLabel;

  /// No description provided for @settlementsYouOweLabel.
  ///
  /// In en, this message translates to:
  /// **'You owe'**
  String get settlementsYouOweLabel;

  /// No description provided for @settlementsYouGetBackLabel.
  ///
  /// In en, this message translates to:
  /// **'You get back'**
  String get settlementsYouGetBackLabel;

  /// No description provided for @tripShare.
  ///
  /// In en, this message translates to:
  /// **'Share trip'**
  String get tripShare;

  /// No description provided for @tripShareCopied.
  ///
  /// In en, this message translates to:
  /// **'Trip details copied'**
  String get tripShareCopied;

  /// No description provided for @errorEmailNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Please verify your email first. We sent you a new code.'**
  String get errorEmailNotVerified;

  /// No description provided for @verifyEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get verifyEmailTitle;

  /// No description provided for @verifyEmailSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code we sent to {email}'**
  String verifyEmailSubtitle(String email);

  /// No description provided for @verifyEmailCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get verifyEmailCodeLabel;

  /// No description provided for @verifyEmailCodeHint.
  ///
  /// In en, this message translates to:
  /// **'123456'**
  String get verifyEmailCodeHint;

  /// No description provided for @verifyEmailCodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code'**
  String get verifyEmailCodeInvalid;

  /// No description provided for @verifyEmailSubmit.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verifyEmailSubmit;

  /// No description provided for @verifyEmailResend.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t get it? Resend code'**
  String get verifyEmailResend;

  /// No description provided for @verifyEmailResendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend code in {seconds}s'**
  String verifyEmailResendIn(int seconds);

  /// No description provided for @verifyEmailResent.
  ///
  /// In en, this message translates to:
  /// **'A new code is on its way'**
  String get verifyEmailResent;

  /// No description provided for @verifyEmailSuccess.
  ///
  /// In en, this message translates to:
  /// **'Email verified. Welcome!'**
  String get verifyEmailSuccess;

  /// No description provided for @verifyEmailWrongEmail.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email?'**
  String get verifyEmailWrongEmail;

  /// No description provided for @loginForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get loginForgotPassword;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your account email and we\'ll send you a code to reset it'**
  String get forgotPasswordSubtitle;

  /// No description provided for @forgotPasswordSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get forgotPasswordSubmit;

  /// No description provided for @forgotPasswordRemembered.
  ///
  /// In en, this message translates to:
  /// **'Remembered it?'**
  String get forgotPasswordRemembered;

  /// No description provided for @resetCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter reset code'**
  String get resetCodeTitle;

  /// No description provided for @resetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Set a new password'**
  String get resetPasswordTitle;

  /// No description provided for @resetPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a password you haven\'t used here before'**
  String get resetPasswordSubtitle;

  /// No description provided for @resetPasswordNewLabel.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get resetPasswordNewLabel;

  /// No description provided for @resetPasswordConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get resetPasswordConfirmLabel;

  /// No description provided for @resetPasswordConfirmHint.
  ///
  /// In en, this message translates to:
  /// **'Re-enter the new password'**
  String get resetPasswordConfirmHint;

  /// No description provided for @resetPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords don\'t match'**
  String get resetPasswordMismatch;

  /// No description provided for @resetPasswordSubmit.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPasswordSubmit;

  /// No description provided for @resetPasswordSuccess.
  ///
  /// In en, this message translates to:
  /// **'Password updated. Sign in with your new password.'**
  String get resetPasswordSuccess;

  /// No description provided for @authEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get authEmailInvalid;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingNextStep.
  ///
  /// In en, this message translates to:
  /// **'Next, step {step} of {total}'**
  String onboardingNextStep(int step, int total);

  /// No description provided for @onboardingDiscoverTitle.
  ///
  /// In en, this message translates to:
  /// **'Find trips worth'**
  String get onboardingDiscoverTitle;

  /// No description provided for @onboardingDiscoverTitleAccent.
  ///
  /// In en, this message translates to:
  /// **'joining'**
  String get onboardingDiscoverTitleAccent;

  /// No description provided for @onboardingDiscoverBody.
  ///
  /// In en, this message translates to:
  /// **'Browse group trips to the hills, tea gardens and beaches, and grab a seat in one tap.'**
  String get onboardingDiscoverBody;

  /// No description provided for @onboardingPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Plan it'**
  String get onboardingPlanTitle;

  /// No description provided for @onboardingPlanTitleAccent.
  ///
  /// In en, this message translates to:
  /// **'together'**
  String get onboardingPlanTitleAccent;

  /// No description provided for @onboardingPlanBody.
  ///
  /// In en, this message translates to:
  /// **'Create a trip, pick the dates and seats, and let friends join. Everyone sees the same plan.'**
  String get onboardingPlanBody;

  /// No description provided for @onboardingSplitTitle.
  ///
  /// In en, this message translates to:
  /// **'Split costs,'**
  String get onboardingSplitTitle;

  /// No description provided for @onboardingSplitTitleAccent.
  ///
  /// In en, this message translates to:
  /// **'stay friends'**
  String get onboardingSplitTitleAccent;

  /// No description provided for @onboardingSplitBody.
  ///
  /// In en, this message translates to:
  /// **'Add expenses as you go. {appName} works out who owes whom, so settling up takes seconds.'**
  String onboardingSplitBody(String appName);

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Travel together,'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeTitleAccent.
  ///
  /// In en, this message translates to:
  /// **'the easy way'**
  String get onboardingWelcomeTitleAccent;

  /// No description provided for @onboardingWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Plan trips, share costs and settle up with your group, all in one place.'**
  String get onboardingWelcomeBody;

  /// No description provided for @onboardingCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get onboardingCreateAccount;

  /// No description provided for @onboardingHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'I already have an account'**
  String get onboardingHaveAccount;

  /// No description provided for @homeGoodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get homeGoodMorning;

  /// No description provided for @homeGoodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get homeGoodAfternoon;

  /// No description provided for @homeGoodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get homeGoodEvening;

  /// No description provided for @homeTitleFallback.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get homeTitleFallback;

  /// No description provided for @discoverEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Explore group trips'**
  String get discoverEyebrow;

  /// No description provided for @weatherClear.
  ///
  /// In en, this message translates to:
  /// **'Clear sky'**
  String get weatherClear;

  /// No description provided for @weatherPartlyCloudy.
  ///
  /// In en, this message translates to:
  /// **'Partly cloudy'**
  String get weatherPartlyCloudy;

  /// No description provided for @weatherCloudy.
  ///
  /// In en, this message translates to:
  /// **'Cloudy'**
  String get weatherCloudy;

  /// No description provided for @weatherFog.
  ///
  /// In en, this message translates to:
  /// **'Foggy'**
  String get weatherFog;

  /// No description provided for @weatherDrizzle.
  ///
  /// In en, this message translates to:
  /// **'Drizzle'**
  String get weatherDrizzle;

  /// No description provided for @weatherRain.
  ///
  /// In en, this message translates to:
  /// **'Rain'**
  String get weatherRain;

  /// No description provided for @weatherSnow.
  ///
  /// In en, this message translates to:
  /// **'Snow'**
  String get weatherSnow;

  /// No description provided for @weatherThunderstorm.
  ///
  /// In en, this message translates to:
  /// **'Thunderstorm'**
  String get weatherThunderstorm;

  /// No description provided for @weatherFeelsLike.
  ///
  /// In en, this message translates to:
  /// **'Feels like'**
  String get weatherFeelsLike;

  /// No description provided for @weatherHumidity.
  ///
  /// In en, this message translates to:
  /// **'Humidity'**
  String get weatherHumidity;

  /// No description provided for @weatherWind.
  ///
  /// In en, this message translates to:
  /// **'Wind'**
  String get weatherWind;

  /// No description provided for @weatherWindValue.
  ///
  /// In en, this message translates to:
  /// **'{speed} km/h'**
  String weatherWindValue(int speed);

  /// No description provided for @weatherHighLow.
  ///
  /// In en, this message translates to:
  /// **'H {high} L {low}'**
  String weatherHighLow(String high, String low);

  /// No description provided for @weatherSummary.
  ///
  /// In en, this message translates to:
  /// **'Weather in {place}: {temperature}, {condition}. High {high}, low {low}.'**
  String weatherSummary(
    String place,
    String temperature,
    String condition,
    String high,
    String low,
  );

  /// No description provided for @weatherYourArea.
  ///
  /// In en, this message translates to:
  /// **'Your area'**
  String get weatherYourArea;

  /// No description provided for @weatherLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading the weather'**
  String get weatherLoading;

  /// No description provided for @weatherUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Weather unavailable'**
  String get weatherUnavailable;

  /// No description provided for @weatherUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get weatherUnavailableBody;

  /// No description provided for @homeTab.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTab;

  /// No description provided for @homeSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See my trips'**
  String get homeSeeAll;

  /// No description provided for @homeUpcomingTripsTitle.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Trips'**
  String get homeUpcomingTripsTitle;

  /// No description provided for @homeSeeAllMyTrips.
  ///
  /// In en, this message translates to:
  /// **'See my trips'**
  String get homeSeeAllMyTrips;

  /// No description provided for @homeNoOpenTripsTitle.
  ///
  /// In en, this message translates to:
  /// **'No upcoming trips'**
  String get homeNoOpenTripsTitle;

  /// No description provided for @homeNoOpenTripsBody.
  ///
  /// In en, this message translates to:
  /// **'Open trips you organize show up here.'**
  String get homeNoOpenTripsBody;

  /// No description provided for @myTripsAllCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 trip} other{{count} trips}}'**
  String myTripsAllCount(int count);

  /// No description provided for @weatherNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get weatherNow;

  /// No description provided for @weatherTipStorm.
  ///
  /// In en, this message translates to:
  /// **'Storms around today. Best to stay in and keep travel plans flexible.'**
  String get weatherTipStorm;

  /// No description provided for @weatherTipRain.
  ///
  /// In en, this message translates to:
  /// **'Rain about today. Keep an umbrella handy, it drops to {low} tonight.'**
  String weatherTipRain(String low);

  /// No description provided for @weatherTipSnow.
  ///
  /// In en, this message translates to:
  /// **'Snowy and cold. Wrap up warm, it drops to {low} tonight.'**
  String weatherTipSnow(String low);

  /// No description provided for @weatherTipFog.
  ///
  /// In en, this message translates to:
  /// **'Foggy out, so take it slow on the road. It drops to {low} tonight.'**
  String weatherTipFog(String low);

  /// No description provided for @weatherTipHot.
  ///
  /// In en, this message translates to:
  /// **'Hot today. Drink plenty of water and stay in the shade at midday.'**
  String get weatherTipHot;

  /// No description provided for @weatherTipCold.
  ///
  /// In en, this message translates to:
  /// **'Chilly out. Wear a warm layer, it drops to {low} tonight.'**
  String weatherTipCold(String low);

  /// No description provided for @weatherTipClearDay.
  ///
  /// In en, this message translates to:
  /// **'Clear skies, a great day to be outside. It drops to {low} tonight.'**
  String weatherTipClearDay(String low);

  /// No description provided for @weatherTipClearNight.
  ///
  /// In en, this message translates to:
  /// **'A clear, calm night. It drops to {low} by morning.'**
  String weatherTipClearNight(String low);

  /// No description provided for @weatherTipCloudy.
  ///
  /// In en, this message translates to:
  /// **'Clouds most of the day, but mild. Good for a walk, just carry a light layer, it drops to {low} tonight.'**
  String weatherTipCloudy(String low);

  /// No description provided for @tripsInvitationFrom.
  ///
  /// In en, this message translates to:
  /// **'{name} invited you'**
  String tripsInvitationFrom(String name);

  /// No description provided for @tripsInvitationSeats.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No seats left} =1{1 seat left} other{{count} seats left}}'**
  String tripsInvitationSeats(int count);

  /// No description provided for @tripsInvitationFullNote.
  ///
  /// In en, this message translates to:
  /// **'This trip is full right now, so the invitation can\'t be accepted.'**
  String get tripsInvitationFullNote;

  /// No description provided for @tripsInvitationClosedNote.
  ///
  /// In en, this message translates to:
  /// **'This trip is no longer open for new members.'**
  String get tripsInvitationClosedNote;

  /// No description provided for @tripsInvitationDeclineTitle.
  ///
  /// In en, this message translates to:
  /// **'Decline this invitation?'**
  String get tripsInvitationDeclineTitle;

  /// No description provided for @tripsInvitationDeclineBody.
  ///
  /// In en, this message translates to:
  /// **'The organizer will see that you declined. While the trip is open you can still ask to join later.'**
  String get tripsInvitationDeclineBody;

  /// No description provided for @tripsInvitationAcceptedToast.
  ///
  /// In en, this message translates to:
  /// **'You\'re in! Welcome to the trip.'**
  String get tripsInvitationAcceptedToast;

  /// No description provided for @tripsInvitationDeclinedToast.
  ///
  /// In en, this message translates to:
  /// **'Invitation declined'**
  String get tripsInvitationDeclinedToast;

  /// No description provided for @tripsInvitedSectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a reply'**
  String get tripsInvitedSectionSubtitle;

  /// No description provided for @tripsInvitedEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No one invited yet'**
  String get tripsInvitedEmptyTitle;

  /// No description provided for @tripsInvitedEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Invite friends by name or email to fill the open seats.'**
  String get tripsInvitedEmptyBody;

  /// No description provided for @tripsInviteWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get tripsInviteWithdraw;

  /// No description provided for @tripsInviteWithdrawTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw invitation?'**
  String get tripsInviteWithdrawTitle;

  /// No description provided for @tripsInviteWithdrawBody.
  ///
  /// In en, this message translates to:
  /// **'{name} won\'t be able to accept it anymore. You can invite them again later.'**
  String tripsInviteWithdrawBody(String name);

  /// No description provided for @tripsInviteWithdrawnToast.
  ///
  /// In en, this message translates to:
  /// **'Invitation withdrawn'**
  String get tripsInviteWithdrawnToast;

  /// No description provided for @tripsInviteSentToast.
  ///
  /// In en, this message translates to:
  /// **'Invitation sent to {name}'**
  String tripsInviteSentToast(String name);

  /// No description provided for @tripsInviteSearchPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Find people to invite'**
  String get tripsInviteSearchPromptTitle;

  /// No description provided for @tripsInviteNoResultsBody.
  ///
  /// In en, this message translates to:
  /// **'Try another spelling, or search by email instead.'**
  String get tripsInviteNoResultsBody;

  /// No description provided for @tripsInviteSentJustNow.
  ///
  /// In en, this message translates to:
  /// **'Invited just now'**
  String get tripsInviteSentJustNow;

  /// No description provided for @tripsInviteSentMinutes.
  ///
  /// In en, this message translates to:
  /// **'Invited {count}m ago'**
  String tripsInviteSentMinutes(int count);

  /// No description provided for @tripsInviteSentHours.
  ///
  /// In en, this message translates to:
  /// **'Invited {count}h ago'**
  String tripsInviteSentHours(int count);

  /// No description provided for @tripsInviteSentDays.
  ///
  /// In en, this message translates to:
  /// **'Invited {count}d ago'**
  String tripsInviteSentDays(int count);

  /// No description provided for @tripsInviteSentOn.
  ///
  /// In en, this message translates to:
  /// **'Invited {date}'**
  String tripsInviteSentOn(String date);

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;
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
