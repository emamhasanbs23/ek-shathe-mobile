// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Ek-Shathe';

  @override
  String get errorUnexpected => 'Something went wrong';

  @override
  String get errorNetwork => 'Network error. Please check your connection.';

  @override
  String get errorUnauthorized => 'Session expired. Please sign in again.';

  @override
  String get errorNotFound => 'Not found';

  @override
  String get errorTitle => 'Error';

  @override
  String get errorNoConnection =>
      'No internet connection. Please check your network.';

  @override
  String get errorTimeout => 'Request timed out. Please try again.';

  @override
  String get errorServer => 'Server error. Please try again later.';

  @override
  String get errorValidation => 'Validation failed. Please check your input.';

  @override
  String get errorRateLimit => 'Too many requests. Please wait a moment.';

  @override
  String get errorCancelled => 'Request was cancelled.';

  @override
  String get errorSerialization =>
      'Failed to process response. Please try again.';

  @override
  String get errorInvalidCredentials => 'Invalid email or password';

  @override
  String get errorRequestFailed => 'Request failed. Please try again.';

  @override
  String get errorNoRefreshToken =>
      'Your session has expired. Please sign in again.';

  @override
  String get errorLoginFailed => 'Sign in failed. Please try again.';

  @override
  String get errorTokenRefreshFailed =>
      'Could not refresh your session. Please sign in again.';

  @override
  String get errorLoadUserFailed =>
      'Could not load your profile. Please try again.';

  @override
  String get errorLoginMissingUser =>
      'Sign in succeeded but your profile could not be loaded.';

  @override
  String get connectivityOffline => 'You are offline';

  @override
  String get connectivityRetry => 'Retry';

  @override
  String get loginTitle => 'Sign in';

  @override
  String get loginPasswordLabel => 'Password';

  @override
  String get loginPasswordRequired => 'Enter your password';

  @override
  String get loginSubmit => 'Sign in';

  @override
  String get loginInvalidCredentials => 'Invalid email or password';

  @override
  String get homeTitle => 'Home';

  @override
  String get homeWelcome => 'Welcome';

  @override
  String get logoutAction => 'Sign out';

  @override
  String get flavorLabel => 'Flavor';

  @override
  String get baseUrlLabel => 'API base URL';

  @override
  String get splashNoInternetTitle => 'Unable to connect';

  @override
  String get splashNoInternetMessage =>
      'Please check your internet connection and try again.';

  @override
  String get splashErrorTitle => 'Something went wrong';

  @override
  String get splashErrorMessage => 'Please try again.';

  @override
  String get splashOkAction => 'OK';

  @override
  String get splashForceUpdateTitle => 'Update Required';

  @override
  String get splashForceUpdateMessage =>
      'A new version of Ek-Shathe is available. Please update to the latest version to continue.';

  @override
  String get splashUpdateAvailableTitle => 'Update Available';

  @override
  String get splashUpdateAvailableMessage =>
      'A new version of Ek-Shathe is available. Please update to the latest version now.';

  @override
  String get splashUpdateAction => 'Update';

  @override
  String get splashLaterAction => 'Later';

  @override
  String get loginEmailLabel => 'Email';

  @override
  String get loginEmailRequired => 'Enter your email';

  @override
  String get loginCreateAccount => 'Create account';

  @override
  String get loginRememberMe => 'Remember me';

  @override
  String get loginWelcomeTitle => 'Welcome back';

  @override
  String get loginWelcomeSubtitle => 'Sign in to continue your journey';

  @override
  String get loginNoAccount => 'Don\'t have an account?';

  @override
  String get registerTitle => 'Create account';

  @override
  String get registerNameLabel => 'Name';

  @override
  String get registerNameRequired => 'Enter your name (at least 2 characters)';

  @override
  String get registerPasswordMin => 'Password must be at least 8 characters';

  @override
  String get registerSubmit => 'Sign up';

  @override
  String get registerSubtitle => 'Join us and start planning your adventures';

  @override
  String get registerPasswordHint => 'Must be at least 8 characters';

  @override
  String get registerHaveAccountPrefix => 'Already have an account?';

  @override
  String get registerHaveAccount => 'Sign in';

  @override
  String get registerSuccess => 'Account created. Please sign in.';

  @override
  String get tripsDiscoverTab => 'Discover';

  @override
  String get tripsMyTripsTab => 'My Trips';

  @override
  String get notificationsTab => 'Alerts';

  @override
  String get profileTab => 'Profile';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEmpty => 'No notifications yet.';

  @override
  String get notificationsMarkAllRead => 'Mark all read';

  @override
  String get notificationsUnreadTab => 'Unread';

  @override
  String get notificationsAllTab => 'All';

  @override
  String get notificationsUnreadEmptyTitle => 'All caught up!';

  @override
  String get notificationsUnreadEmptySubtitle =>
      'You have no unread notifications.';

  @override
  String get tripsDiscoverTitle => 'Discover trips';

  @override
  String get tripsMyTripsTitle => 'My trips';

  @override
  String get tripsCreateTitle => 'Create trip';

  @override
  String get tripsDetailTitle => 'Trip details';

  @override
  String get tripsDiscoverEmpty =>
      'No open trips with seats right now. Pull to refresh or create one from My Trips.';

  @override
  String get tripsMyTripsEmpty =>
      'You are not on any trips yet. Tap + to create one.';

  @override
  String get tripsRetry => 'Retry';

  @override
  String get tripsDestinationLabel => 'Destination';

  @override
  String get tripsDestinationRequired => 'Enter a destination';

  @override
  String get tripsTitleLabel => 'Title (optional)';

  @override
  String get tripsOriginLabel => 'Origin';

  @override
  String get tripsDescriptionLabel => 'Description (optional)';

  @override
  String get tripsCapacityLabel => 'Capacity';

  @override
  String get tripsCapacityMin => 'Capacity must be at least 2';

  @override
  String get tripsStartDateLabel => 'Start date';

  @override
  String get tripsEndDateLabel => 'End date';

  @override
  String get tripsPickDate => 'Pick a date';

  @override
  String get tripsDatesRequired => 'Choose start and end dates';

  @override
  String get tripsCreateSubmit => 'Create trip';

  @override
  String get tripsMembersTitle => 'Members';

  @override
  String get tripsPendingRequestsTitle => 'Pending join requests';

  @override
  String get tripsNoPendingRequests => 'No pending requests';

  @override
  String get tripsJoinMessageLabel => 'Message (optional)';

  @override
  String get tripsRequestJoin => 'Request to join';

  @override
  String get tripsJoinNotOpen => 'This trip is not open for new members.';

  @override
  String get tripsJoinFull => 'This trip is full.';

  @override
  String get tripsJoinRequestPendingTitle => 'Request sent';

  @override
  String get tripsJoinRequestPendingBody =>
      'Your join request is waiting for the organizer to respond.';

  @override
  String get tripsJoinRequestRejectedTitle => 'Request declined';

  @override
  String get tripsJoinRequestRejectedBody =>
      'The organizer declined your last request. You can send a new one.';

  @override
  String get tripsAccept => 'Accept';

  @override
  String get tripsReject => 'Reject';

  @override
  String get tripsStartTrip => 'Start trip';

  @override
  String get tripsStartNeedsMembers =>
      'At least 2 members are required to start a trip.';

  @override
  String get tripsCancelTrip => 'Cancel trip';

  @override
  String get tripsActionSuccess => 'Done';

  @override
  String get tripsExpensesAction => 'Expenses';

  @override
  String get tripsBalancesAction => 'Settlements';

  @override
  String get expensesTitle => 'Expenses';

  @override
  String get expensesCreateTitle => 'Add expense';

  @override
  String get expensesDetailTitle => 'Expense';

  @override
  String get expensesEmpty => 'No expenses yet.';

  @override
  String get expensesLedgerLocked => 'Ledger is locked after settlement.';

  @override
  String get expensesTitleLabel => 'Title';

  @override
  String get expensesAmountBdtLabel => 'Amount (BDT)';

  @override
  String get expensesPaidByLabel => 'Paid by';

  @override
  String get expensesParticipantsLabel => 'Participants';

  @override
  String get expensesCreateSubmit => 'Save expense';

  @override
  String get expensesFormIncomplete => 'Please fill all required fields.';

  @override
  String get expensesSelectParticipants => 'Select at least one participant.';

  @override
  String get expensesSharesTitle => 'Shares';

  @override
  String get settlementsTitle => 'Settlements';

  @override
  String get settlementsBalancesTitle => 'Balances';

  @override
  String get settlementsNoBalances => 'No balance data yet.';

  @override
  String get settlementsGenerate => 'End trip & settle';

  @override
  String get settlementsGenerated => 'Trip ended — settling transfers';

  @override
  String get settlementsWaitingOrganizer =>
      'Waiting for the organizer to end the trip and settle.';

  @override
  String get settlementsTransfersTitle => 'Suggested transfers';

  @override
  String get settlementsMarkPaid => 'Mark paid';

  @override
  String get settlementsConfirm => 'Confirm received';

  @override
  String get tripsEndAndSettle => 'End trip & settle';

  @override
  String get tripsCompleteTrip => 'Complete trip';

  @override
  String get tripsSettlingBanner => 'Settling — confirm transfers to finish.';

  @override
  String get tripsAllSettledBanner =>
      'All transfers confirmed. Organizer can complete the trip.';

  @override
  String get tripsCompletedBanner => 'This trip is completed.';

  @override
  String get tripsSettlingReadOnlyExpenses =>
      'Expenses are locked while settling.';

  @override
  String get settlementsCompleteTrip => 'Complete trip';

  @override
  String get settlementsCompleted => 'Trip completed';

  @override
  String get settlementsAllConfirmed => 'All transfers are confirmed.';

  @override
  String get profileMyTitle => 'My profile';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileNameLabel => 'Name';

  @override
  String get profileEmailLabel => 'Email';

  @override
  String get profileMemberSinceLabel => 'Member since';

  @override
  String get profileEditName => 'Edit name';

  @override
  String get profileChangePhoto => 'Change photo';

  @override
  String get profileSave => 'Save';

  @override
  String get profileCancel => 'Cancel';

  @override
  String get profileNameUpdated => 'Name updated';

  @override
  String get profileAvatarUpdated => 'Profile photo updated';

  @override
  String get profileAvatarUploadFailed => 'Could not upload profile photo';

  @override
  String get profileNameTooShort => 'Name must be at least 2 characters';

  @override
  String get profileEmailReadOnlyHint =>
      'Email is visible on profiles and cannot be changed here.';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get endTripDialogTitle => 'End this trip?';

  @override
  String get endTripDialogMessage =>
      'Expenses will be locked and Ek-Shathe will work out who pays whom. This can\'t be undone.';

  @override
  String get endTripDialogConfirm => 'End trip';

  @override
  String get expensesTotalSpent => 'Total spent';

  @override
  String expensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expenses',
      one: '1 expense',
      zero: 'No expenses',
    );
    return '$_temp0';
  }

  @override
  String expensesPaidBy(String name) {
    return 'Paid by $name';
  }

  @override
  String get expensesAllTitle => 'All expenses';

  @override
  String get expensesEmptySubtitle =>
      'Add your first expense to start splitting costs.';

  @override
  String get settlementsTripTotal => 'Trip total';

  @override
  String settlementsYouOwe(String amount) {
    return 'You owe $amount';
  }

  @override
  String settlementsYouGetBack(String amount) {
    return 'You get back $amount';
  }

  @override
  String get settlementsAllSquare => 'You\'re all square';

  @override
  String get settlementsPaidLabel => 'Paid';

  @override
  String get settlementsShareLabel => 'Share';

  @override
  String get settlementsGetsBack => 'Gets back';

  @override
  String get settlementsOwes => 'Owes';

  @override
  String get settlementsSettled => 'Settled';

  @override
  String get settlementsYouTag => 'You';

  @override
  String get settlementsStatusPending => 'Pending';

  @override
  String get settlementsStatusMarkedPaid => 'Marked paid';

  @override
  String get settlementsStatusConfirmed => 'Confirmed';

  @override
  String expensesSplitBetween(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Split between $count people',
      one: 'Split with 1 person',
    );
    return '$_temp0';
  }

  @override
  String get expensesPayerTag => 'Paid';

  @override
  String get expensesDeleteTitle => 'Delete this expense?';

  @override
  String get expensesDeleteMessage =>
      'It will be removed from the trip and everyone\'s balances will be recalculated.';

  @override
  String get expensesDeleteConfirm => 'Delete';
}
