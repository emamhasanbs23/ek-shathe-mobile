// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'SafarNama';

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
      'A new version of SafarNama is available. Please update to the latest version to continue.';

  @override
  String get splashUpdateAvailableTitle => 'Update Available';

  @override
  String get splashUpdateAvailableMessage =>
      'A new version of SafarNama is available. Please update to the latest version now.';

  @override
  String get splashUpdateAction => 'Update';

  @override
  String get splashLaterAction => 'Later';

  @override
  String get loginEmailLabel => 'Email';

  @override
  String get loginEmailRequired => 'Enter your email';

  @override
  String get loginCreateAccount => 'Create Account';

  @override
  String get loginRememberMe => 'Remember me';

  @override
  String get loginWelcomeTitle => 'Sign In';

  @override
  String get loginWelcomeSubtitle => 'Sign in and explore your next adventure';

  @override
  String get loginNoAccount => 'Don\'t have an account?';

  @override
  String get registerTitle => 'Create Account';

  @override
  String get registerNameLabel => 'Full name';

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
  String get registerSuccess =>
      'Account created. Check your email for the code.';

  @override
  String get authEmailHint => 'you@example.com';

  @override
  String get authNameHint => 'Your name';

  @override
  String get loginPasswordHint => 'Enter your password';

  @override
  String get registerPasswordPlaceholder => 'Create a password';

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
  String get tripsInviteAction => 'Invite people';

  @override
  String get tripsInviteTitle => 'Invite people';

  @override
  String get tripsInviteSearchHint => 'Search by name or email';

  @override
  String get tripsInviteSearchPrompt =>
      'Type at least 2 characters to find people.';

  @override
  String get tripsInviteNoResults => 'No matching users';

  @override
  String get tripsInviteSend => 'Invite';

  @override
  String get tripsInvitePending => 'Invited';

  @override
  String get tripsInvitedSectionTitle => 'Invited';

  @override
  String get tripsNoPendingInvitations => 'No pending invitations';

  @override
  String get tripsInviteCancel => 'Cancel invitation';

  @override
  String get tripsInvitationTitle => 'You\'re invited';

  @override
  String get tripsInvitationBody =>
      'The organizer invited you to join this trip. Accept to become a member.';

  @override
  String get tripsInvitationAccept => 'Accept';

  @override
  String get tripsInvitationDecline => 'Decline';

  @override
  String get tripsInviteFull =>
      'The trip is full, so no one else can be invited.';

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
  String get expensesTitleHint => 'e.g. Breakfast, Hotel, Car rent';

  @override
  String get expensesSplitEquallyLabel => 'Split equally between';

  @override
  String get expensesSelectAll => 'Select all';

  @override
  String get expensesDeselectAll => 'Deselect all';

  @override
  String expensesShareAmount(String amount) {
    return 'Share $amount';
  }

  @override
  String get expensesTitleRequired => 'Enter a title for this expense.';

  @override
  String get expensesAmountRequired => 'Enter an amount greater than 0.';

  @override
  String get expensesMinParticipants =>
      'Select at least 2 people to split this expense.';

  @override
  String get expensesNotEnoughMembers =>
      'At least 2 active members are needed to add a shared expense.';

  @override
  String get expensesSharesTitle => 'Shares';

  @override
  String get expensesReceiptLabel => 'Receipt (optional)';

  @override
  String get expensesReceiptHint =>
      'Attach a screenshot or invoice photo to support this expense.';

  @override
  String get expensesReceiptAdd => 'Add photo';

  @override
  String get expensesReceiptChange => 'Change photo';

  @override
  String get expensesReceiptRemove => 'Remove';

  @override
  String get expensesReceiptCamera => 'Take photo';

  @override
  String get expensesReceiptGallery => 'Choose from gallery';

  @override
  String get expensesReceiptSection => 'Receipt';

  @override
  String get expensesReceiptOpen => 'View receipt';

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
  String get settlementsProofLabel => 'Payment proof (optional)';

  @override
  String get settlementsProofHint =>
      'Attach a screenshot or photo of the transfer.';

  @override
  String get settlementsProofAdd => 'Add proof';

  @override
  String get settlementsProofChange => 'Change proof';

  @override
  String get settlementsProofRemove => 'Remove';

  @override
  String get settlementsProofView => 'View proof';

  @override
  String get settlementsMarkPaidTitle => 'Mark this transfer as paid?';

  @override
  String get settlementsMarkPaidConfirm => 'Mark paid';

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
      'Expenses will be locked and SafarNama will work out who pays whom. This can\'t be undone.';

  @override
  String get endTripDialogConfirm => 'End trip';

  @override
  String get cancelTripDialogTitle => 'Cancel this trip?';

  @override
  String get cancelTripDialogMessage =>
      'The trip will be closed for everyone and no one can join it anymore. This can\'t be undone.';

  @override
  String get cancelTripDialogConfirm => 'Yes, cancel trip';

  @override
  String get cancelTripDialogKeep => 'Keep trip';

  @override
  String get logoutDialogTitle => 'Log out?';

  @override
  String get logoutDialogMessage =>
      'You\'ll need to sign in again to see your trips and expenses.';

  @override
  String get logoutDialogConfirm => 'Yes, log out';

  @override
  String get logoutDialogKeep => 'Stay signed in';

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

  @override
  String get tripsSearchHint => 'Search trips here...';

  @override
  String get tripsMySearchHint => 'Search your trips';

  @override
  String get tripsSearchClear => 'Clear search';

  @override
  String get tripsDateRangeAny => 'Any dates';

  @override
  String get tripsDateRangeHelp => 'Select trip dates';

  @override
  String get tripsDateRangeClear => 'Clear dates';

  @override
  String get tripsFiltersClearAll => 'Clear filters';

  @override
  String get tripsFilterNoResultsTitle => 'No trips found';

  @override
  String get tripsFilterNoResultsBody =>
      'Try different keywords or a wider date range.';

  @override
  String get tripsMyFilterNoResultsBody =>
      'None of your trips match this search.';

  @override
  String tripsResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trips found',
      one: '1 trip found',
    );
    return '$_temp0';
  }

  @override
  String discoverGreeting(String name) {
    return '👋 Hi $name!';
  }

  @override
  String get discoverGreetingFallback => '👋 Hi there';

  @override
  String get discoverHeadline => 'Where to next?';

  @override
  String get discoverDatesThisWeekend => 'This weekend';

  @override
  String get discoverDatesNextWeek => 'Next week';

  @override
  String get discoverDatesThisMonth => 'This month';

  @override
  String get discoverDatesNextMonth => 'Next month';

  @override
  String get discoverPickDates => 'Pick dates';

  @override
  String get discoverDepartingSoon => 'Departing soon';

  @override
  String get myTripsEyebrow => 'Your adventures';

  @override
  String get bookmarksTitle => 'Saved trips';

  @override
  String get bookmarksEmptyTitle => 'No saved trips yet';

  @override
  String get bookmarksEmptyBody =>
      'Tap the bookmark on any trip to keep it here.';

  @override
  String bookmarksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trips saved',
      one: '1 trip saved',
      zero: 'Nothing saved',
    );
    return '$_temp0';
  }

  @override
  String get bookmarkAdd => 'Save trip';

  @override
  String get bookmarkRemove => 'Remove from saved';

  @override
  String tripCardDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String tripCardSeatsLeft(int left, int capacity) {
    return '$left of $capacity seats left';
  }

  @override
  String get tripCardJoinRequestSent => 'Join request sent';

  @override
  String get tripCardFull => 'Trip is full';

  @override
  String get tripStatusOpen => 'Open';

  @override
  String get tripStatusStarted => 'Ongoing';

  @override
  String get tripStatusSettling => 'Settling';

  @override
  String get tripStatusCompleted => 'Completed';

  @override
  String get notificationsToday => 'Today';

  @override
  String get notificationsYesterday => 'Yesterday';

  @override
  String get notificationsEarlier => 'Earlier';

  @override
  String get profileAccountSection => 'Account';

  @override
  String get profileEdit => 'Edit';

  @override
  String get profileEmailVisibleLabel => 'Email';

  @override
  String get profileLogOut => 'Log out';

  @override
  String get createTripRoute => 'Route';

  @override
  String get createTripFrom => 'From';

  @override
  String get createTripTo => 'To';

  @override
  String get createTripOriginHint => 'Origin, e.g. Dhaka';

  @override
  String get createTripDestinationHint => 'Destination, e.g. Sylhet';

  @override
  String get createTripSwap => 'Swap origin and destination';

  @override
  String get createTripDates => 'Dates';

  @override
  String get createTripStart => 'Start';

  @override
  String get createTripEnd => 'End';

  @override
  String get createTripSeats => 'Members';

  @override
  String get createTripSeatsHint => 'Including you';

  @override
  String get createTripSeatsLess => 'Fewer seats';

  @override
  String get createTripSeatsMore => 'More seats';

  @override
  String get createTripDetails => 'Details';

  @override
  String get createTripTitle => 'Title';

  @override
  String get createTripTitleHint => 'e.g. Tea gardens weekend';

  @override
  String get createTripDescription => 'Description';

  @override
  String get createTripDescriptionHint => 'Plan, budget, what to bring…';

  @override
  String get createTripOriginRequired => 'Enter where you\'re starting from';

  @override
  String get createTripTitleRequired => 'Give your trip a title';

  @override
  String get createTripDescriptionRequired => 'Add a short description';

  @override
  String get tripStatusCancelled => 'Cancelled';

  @override
  String get tripStatMembers => 'Members';

  @override
  String tripStatSeatsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Seats left',
      one: 'Seat left',
    );
    return '$_temp0';
  }

  @override
  String get tripStatDuration => 'Duration';

  @override
  String get tripAboutTitle => 'About this trip';

  @override
  String tripMembersOf(int count, int capacity) {
    return '$count of $capacity';
  }

  @override
  String get tripRoleOrganizer => 'Organizer';

  @override
  String get tripRoleMember => 'Member';

  @override
  String get tripHostTag => 'Host';

  @override
  String get tripJoinTitle => 'Want to join?';

  @override
  String get tripJoinHint => 'Say hello to the organizer…';

  @override
  String get expensesAmountLabel => 'Amount';

  @override
  String get settlementsYouOweLabel => 'You owe';

  @override
  String get settlementsYouGetBackLabel => 'You get back';

  @override
  String get tripShare => 'Share trip';

  @override
  String get tripShareCopied => 'Trip details copied';

  @override
  String get errorEmailNotVerified =>
      'Please verify your email first. We sent you a new code.';

  @override
  String get verifyEmailTitle => 'Verify your email';

  @override
  String verifyEmailSubtitle(String email) {
    return 'Enter the 6-digit code we sent to $email';
  }

  @override
  String get verifyEmailCodeLabel => 'Verification code';

  @override
  String get verifyEmailCodeHint => '123456';

  @override
  String get verifyEmailCodeInvalid => 'Enter the 6-digit code';

  @override
  String get verifyEmailSubmit => 'Verify';

  @override
  String get verifyEmailResend => 'Didn\'t get it? Resend code';

  @override
  String verifyEmailResendIn(int seconds) {
    return 'Resend code in ${seconds}s';
  }

  @override
  String get verifyEmailResent => 'A new code is on its way';

  @override
  String get verifyEmailSuccess => 'Email verified. Welcome!';

  @override
  String get verifyEmailWrongEmail => 'Incorrect email?';

  @override
  String get loginForgotPassword => 'Forgot password?';

  @override
  String get forgotPasswordTitle => 'Forgot password?';

  @override
  String get forgotPasswordSubtitle =>
      'Enter your account email and we\'ll send you a code to reset it';

  @override
  String get forgotPasswordSubmit => 'Send code';

  @override
  String get forgotPasswordRemembered => 'Remembered it?';

  @override
  String get resetCodeTitle => 'Enter reset code';

  @override
  String get resetPasswordTitle => 'Set a new password';

  @override
  String get resetPasswordSubtitle =>
      'Choose a password you haven\'t used here before';

  @override
  String get resetPasswordNewLabel => 'New password';

  @override
  String get resetPasswordConfirmLabel => 'Confirm password';

  @override
  String get resetPasswordConfirmHint => 'Re-enter the new password';

  @override
  String get resetPasswordMismatch => 'Passwords don\'t match';

  @override
  String get resetPasswordSubmit => 'Reset password';

  @override
  String get resetPasswordSuccess =>
      'Password updated. Sign in with your new password.';

  @override
  String get authEmailInvalid => 'Enter a valid email address';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String onboardingNextStep(int step, int total) {
    return 'Next, step $step of $total';
  }

  @override
  String get onboardingDiscoverTitle => 'Find trips worth';

  @override
  String get onboardingDiscoverTitleAccent => 'joining';

  @override
  String get onboardingDiscoverBody =>
      'Browse group trips to the hills, tea gardens and beaches, and grab a seat in one tap.';

  @override
  String get onboardingPlanTitle => 'Plan it';

  @override
  String get onboardingPlanTitleAccent => 'together';

  @override
  String get onboardingPlanBody =>
      'Create a trip, pick the dates and seats, and let friends join. Everyone sees the same plan.';

  @override
  String get onboardingSplitTitle => 'Split costs,';

  @override
  String get onboardingSplitTitleAccent => 'stay friends';

  @override
  String onboardingSplitBody(String appName) {
    return 'Add expenses as you go. $appName works out who owes whom, so settling up takes seconds.';
  }

  @override
  String get onboardingWelcomeTitle => 'Travel together,';

  @override
  String get onboardingWelcomeTitleAccent => 'the easy way';

  @override
  String get onboardingWelcomeBody =>
      'Plan trips, share costs and settle up with your group, all in one place.';

  @override
  String get onboardingCreateAccount => 'Create account';

  @override
  String get onboardingHaveAccount => 'I already have an account';

  @override
  String get homeGoodMorning => 'Good morning';

  @override
  String get homeGoodAfternoon => 'Good afternoon';

  @override
  String get homeGoodEvening => 'Good evening';

  @override
  String get homeTitleFallback => 'Welcome back';

  @override
  String get discoverEyebrow => 'Explore group trips';

  @override
  String get weatherClear => 'Clear sky';

  @override
  String get weatherPartlyCloudy => 'Partly cloudy';

  @override
  String get weatherCloudy => 'Cloudy';

  @override
  String get weatherFog => 'Foggy';

  @override
  String get weatherDrizzle => 'Drizzle';

  @override
  String get weatherRain => 'Rain';

  @override
  String get weatherSnow => 'Snow';

  @override
  String get weatherThunderstorm => 'Thunderstorm';

  @override
  String get weatherFeelsLike => 'Feels like';

  @override
  String get weatherHumidity => 'Humidity';

  @override
  String get weatherWind => 'Wind';

  @override
  String weatherWindValue(int speed) {
    return '$speed km/h';
  }

  @override
  String weatherHighLow(String high, String low) {
    return 'H $high L $low';
  }

  @override
  String weatherSummary(
    String place,
    String temperature,
    String condition,
    String high,
    String low,
  ) {
    return 'Weather in $place: $temperature, $condition. High $high, low $low.';
  }

  @override
  String get weatherYourArea => 'Your area';

  @override
  String get weatherLoading => 'Loading the weather';

  @override
  String get weatherUnavailable => 'Weather unavailable';

  @override
  String get weatherUnavailableBody => 'Check your connection and try again.';

  @override
  String get homeTab => 'Home';

  @override
  String get homeSeeAll => 'See my trips';

  @override
  String get homeUpcomingTripsTitle => 'Upcoming Trips';

  @override
  String get homeSeeAllMyTrips => 'See my trips';

  @override
  String get homeNoOpenTripsTitle => 'No upcoming trips';

  @override
  String get homeNoOpenTripsBody => 'Open trips you organize show up here.';

  @override
  String myTripsAllCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trips',
      one: '1 trip',
    );
    return '$_temp0';
  }

  @override
  String get weatherNow => 'Now';

  @override
  String get weatherTipStorm =>
      'Storms around today. Best to stay in and keep travel plans flexible.';

  @override
  String weatherTipRain(String low) {
    return 'Rain about today. Keep an umbrella handy, it drops to $low tonight.';
  }

  @override
  String weatherTipSnow(String low) {
    return 'Snowy and cold. Wrap up warm, it drops to $low tonight.';
  }

  @override
  String weatherTipFog(String low) {
    return 'Foggy out, so take it slow on the road. It drops to $low tonight.';
  }

  @override
  String get weatherTipHot =>
      'Hot today. Drink plenty of water and stay in the shade at midday.';

  @override
  String weatherTipCold(String low) {
    return 'Chilly out. Wear a warm layer, it drops to $low tonight.';
  }

  @override
  String weatherTipClearDay(String low) {
    return 'Clear skies, a great day to be outside. It drops to $low tonight.';
  }

  @override
  String weatherTipClearNight(String low) {
    return 'A clear, calm night. It drops to $low by morning.';
  }

  @override
  String weatherTipCloudy(String low) {
    return 'Clouds most of the day, but mild. Good for a walk, just carry a light layer, it drops to $low tonight.';
  }

  @override
  String tripsInvitationFrom(String name) {
    return '$name invited you';
  }

  @override
  String tripsInvitationSeats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seats left',
      one: '1 seat left',
      zero: 'No seats left',
    );
    return '$_temp0';
  }

  @override
  String get tripsInvitationFullNote =>
      'This trip is full right now, so the invitation can\'t be accepted.';

  @override
  String get tripsInvitationClosedNote =>
      'This trip is no longer open for new members.';

  @override
  String get tripsInvitationDeclineTitle => 'Decline this invitation?';

  @override
  String get tripsInvitationDeclineBody =>
      'The organizer will see that you declined. While the trip is open you can still ask to join later.';

  @override
  String get tripsInvitationAcceptedToast => 'You\'re in! Welcome to the trip.';

  @override
  String get tripsInvitationDeclinedToast => 'Invitation declined';

  @override
  String get tripsInvitedSectionSubtitle => 'Waiting for a reply';

  @override
  String get tripsInvitedEmptyTitle => 'No one invited yet';

  @override
  String get tripsInvitedEmptyBody =>
      'Invite friends by name or email to fill the open seats.';

  @override
  String get tripsInviteWithdraw => 'Withdraw';

  @override
  String get tripsInviteWithdrawTitle => 'Withdraw invitation?';

  @override
  String tripsInviteWithdrawBody(String name) {
    return '$name won\'t be able to accept it anymore. You can invite them again later.';
  }

  @override
  String get tripsInviteWithdrawnToast => 'Invitation withdrawn';

  @override
  String tripsInviteSentToast(String name) {
    return 'Invitation sent to $name';
  }

  @override
  String get tripsInviteSearchPromptTitle => 'Find people to invite';

  @override
  String get tripsInviteNoResultsBody =>
      'Try another spelling, or search by email instead.';

  @override
  String get tripsInviteSentJustNow => 'Invited just now';

  @override
  String tripsInviteSentMinutes(int count) {
    return 'Invited ${count}m ago';
  }

  @override
  String tripsInviteSentHours(int count) {
    return 'Invited ${count}h ago';
  }

  @override
  String tripsInviteSentDays(int count) {
    return 'Invited ${count}d ago';
  }

  @override
  String tripsInviteSentOn(String date) {
    return 'Invited $date';
  }

  @override
  String get commonClose => 'Close';
}
