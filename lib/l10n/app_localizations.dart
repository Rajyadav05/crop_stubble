import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_mr.dart';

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
    Locale('en'),
    Locale('hi'),
    Locale('mr')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Crop Stubble Marketplace'**
  String get appTitle;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSettings.
  ///
  /// In en, this message translates to:
  /// **'Language Settings'**
  String get languageSettings;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @savePreferences.
  ///
  /// In en, this message translates to:
  /// **'Save Preferences'**
  String get savePreferences;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @hindi.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get hindi;

  /// No description provided for @marathi.
  ///
  /// In en, this message translates to:
  /// **'Marathi'**
  String get marathi;

  /// No description provided for @myListings.
  ///
  /// In en, this message translates to:
  /// **'My Listings'**
  String get myListings;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @orders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get orders;

  /// No description provided for @logistics.
  ///
  /// In en, this message translates to:
  /// **'Logistics'**
  String get logistics;

  /// No description provided for @payments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get payments;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @noDataFound.
  ///
  /// In en, this message translates to:
  /// **'No data found.'**
  String get noDataFound;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @unread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get unread;

  /// No description provided for @markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark All Read'**
  String get markAllRead;

  /// No description provided for @searchNotifications.
  ///
  /// In en, this message translates to:
  /// **'Search notifications...'**
  String get searchNotifications;

  /// No description provided for @allCaughtUp.
  ///
  /// In en, this message translates to:
  /// **'All caught up!'**
  String get allCaughtUp;

  /// No description provided for @noNotificationsFound.
  ///
  /// In en, this message translates to:
  /// **'No notifications found.'**
  String get noNotificationsFound;

  /// No description provided for @notificationSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification Settings'**
  String get notificationSettingsTitle;

  /// No description provided for @chooseWhichNotificationsYouWantToReceive.
  ///
  /// In en, this message translates to:
  /// **'Choose which notifications you want to receive.'**
  String get chooseWhichNotificationsYouWantToReceive;

  /// No description provided for @listingAlerts.
  ///
  /// In en, this message translates to:
  /// **'Listing Alerts'**
  String get listingAlerts;

  /// No description provided for @listingAlertsDescription.
  ///
  /// In en, this message translates to:
  /// **'Approval and rejection updates for your listings.'**
  String get listingAlertsDescription;

  /// No description provided for @orderAlerts.
  ///
  /// In en, this message translates to:
  /// **'Order Alerts'**
  String get orderAlerts;

  /// No description provided for @orderAlertsDescription.
  ///
  /// In en, this message translates to:
  /// **'New orders, acceptances, and rejections.'**
  String get orderAlertsDescription;

  /// No description provided for @logisticsAlerts.
  ///
  /// In en, this message translates to:
  /// **'Logistics Alerts'**
  String get logisticsAlerts;

  /// No description provided for @logisticsAlertsDescription.
  ///
  /// In en, this message translates to:
  /// **'Pickup assignments, transit, and delivery updates.'**
  String get logisticsAlertsDescription;

  /// No description provided for @paymentAlerts.
  ///
  /// In en, this message translates to:
  /// **'Payment Alerts'**
  String get paymentAlerts;

  /// No description provided for @paymentAlertsDescription.
  ///
  /// In en, this message translates to:
  /// **'Settlement processing and payment completions.'**
  String get paymentAlertsDescription;

  /// No description provided for @systemAlerts.
  ///
  /// In en, this message translates to:
  /// **'System Alerts'**
  String get systemAlerts;

  /// No description provided for @systemAlertsDescription.
  ///
  /// In en, this message translates to:
  /// **'Platform announcements and maintenance notices.'**
  String get systemAlertsDescription;

  /// No description provided for @settingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved'**
  String get settingsSaved;

  /// No description provided for @notificationDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notificationDetailsTitle;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @reference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get reference;

  /// No description provided for @viewReference.
  ///
  /// In en, this message translates to:
  /// **'View Reference'**
  String get viewReference;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @drawingField.
  ///
  /// In en, this message translates to:
  /// **'DRAWING FIELD'**
  String get drawingField;

  /// No description provided for @fieldDrawn.
  ///
  /// In en, this message translates to:
  /// **'FIELD DRAWN'**
  String get fieldDrawn;

  /// No description provided for @recordingPath.
  ///
  /// In en, this message translates to:
  /// **'RECORDING PATH'**
  String get recordingPath;

  /// No description provided for @pathRecorded.
  ///
  /// In en, this message translates to:
  /// **'PATH RECORDED'**
  String get pathRecorded;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'POINTS'**
  String get points;

  /// No description provided for @areaSqm.
  ///
  /// In en, this message translates to:
  /// **'AREA (m²)'**
  String get areaSqm;

  /// No description provided for @areaHa.
  ///
  /// In en, this message translates to:
  /// **'AREA (ha)'**
  String get areaHa;

  /// No description provided for @accuracy.
  ///
  /// In en, this message translates to:
  /// **'ACCURACY'**
  String get accuracy;

  /// No description provided for @latitude.
  ///
  /// In en, this message translates to:
  /// **'LAT'**
  String get latitude;

  /// No description provided for @longitude.
  ///
  /// In en, this message translates to:
  /// **'LNG'**
  String get longitude;

  /// No description provided for @fieldMappingComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Field mapping will be enabled in Phase 2!'**
  String get fieldMappingComingSoon;

  /// No description provided for @startMapping.
  ///
  /// In en, this message translates to:
  /// **'Start Mapping'**
  String get startMapping;

  /// No description provided for @notificationListingApproved.
  ///
  /// In en, this message translates to:
  /// **'Listing Approved'**
  String get notificationListingApproved;

  /// No description provided for @notificationListingRejected.
  ///
  /// In en, this message translates to:
  /// **'Listing Rejected'**
  String get notificationListingRejected;

  /// No description provided for @notificationOrderReceived.
  ///
  /// In en, this message translates to:
  /// **'Order Received'**
  String get notificationOrderReceived;

  /// No description provided for @notificationOrderAccepted.
  ///
  /// In en, this message translates to:
  /// **'Order Accepted'**
  String get notificationOrderAccepted;

  /// No description provided for @notificationOrderRejected.
  ///
  /// In en, this message translates to:
  /// **'Order Rejected'**
  String get notificationOrderRejected;

  /// No description provided for @notificationPickupAssigned.
  ///
  /// In en, this message translates to:
  /// **'Pickup Assigned'**
  String get notificationPickupAssigned;

  /// No description provided for @notificationPickupStarted.
  ///
  /// In en, this message translates to:
  /// **'Pickup Started'**
  String get notificationPickupStarted;

  /// No description provided for @notificationDeliveryCompleted.
  ///
  /// In en, this message translates to:
  /// **'Delivery Completed'**
  String get notificationDeliveryCompleted;

  /// No description provided for @notificationPaymentProcessing.
  ///
  /// In en, this message translates to:
  /// **'Payment Processing'**
  String get notificationPaymentProcessing;

  /// No description provided for @notificationPaymentCompleted.
  ///
  /// In en, this message translates to:
  /// **'Payment Completed'**
  String get notificationPaymentCompleted;

  /// No description provided for @notificationSystemAlert.
  ///
  /// In en, this message translates to:
  /// **'System Alert'**
  String get notificationSystemAlert;

  /// No description provided for @saveMappedField.
  ///
  /// In en, this message translates to:
  /// **'Save Mapped Field'**
  String get saveMappedField;

  /// No description provided for @fieldNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Field Name (Required)'**
  String get fieldNameRequired;

  /// No description provided for @pleaseEnterFieldName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a field name'**
  String get pleaseEnterFieldName;

  /// No description provided for @saveField.
  ///
  /// In en, this message translates to:
  /// **'Save Field'**
  String get saveField;

  /// No description provided for @fieldSavedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Field saved successfully!'**
  String get fieldSavedSuccessfully;

  /// No description provided for @userSessionInvalidOrFarmerProfileMissing.
  ///
  /// In en, this message translates to:
  /// **'User session invalid or farmer profile missing. Please log out and log in again.'**
  String get userSessionInvalidOrFarmerProfileMissing;

  /// No description provided for @noFieldPointsRecorded.
  ///
  /// In en, this message translates to:
  /// **'No field points recorded.'**
  String get noFieldPointsRecorded;

  /// No description provided for @fieldAreaNotCalculated.
  ///
  /// In en, this message translates to:
  /// **'Field area not calculated.'**
  String get fieldAreaNotCalculated;

  /// No description provided for @failedToSaveField.
  ///
  /// In en, this message translates to:
  /// **'Failed to save field'**
  String get failedToSaveField;

  /// No description provided for @assignPickup.
  ///
  /// In en, this message translates to:
  /// **'Assign Pickup'**
  String get assignPickup;

  /// No description provided for @driverDetails.
  ///
  /// In en, this message translates to:
  /// **'Driver Details'**
  String get driverDetails;

  /// No description provided for @driverName.
  ///
  /// In en, this message translates to:
  /// **'Driver Name'**
  String get driverName;

  /// No description provided for @driverPhone.
  ///
  /// In en, this message translates to:
  /// **'Driver Phone'**
  String get driverPhone;

  /// No description provided for @vehicleDetails.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Details'**
  String get vehicleDetails;

  /// No description provided for @vehicleType.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Type'**
  String get vehicleType;

  /// No description provided for @vehicleRegistrationNumber.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Registration Number'**
  String get vehicleRegistrationNumber;

  /// No description provided for @schedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get schedule;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get selectDate;

  /// No description provided for @selectTime.
  ///
  /// In en, this message translates to:
  /// **'Select Time'**
  String get selectTime;

  /// No description provided for @specialInstructionsOptional.
  ///
  /// In en, this message translates to:
  /// **'Special Instructions (Optional)'**
  String get specialInstructionsOptional;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get requiredField;

  /// No description provided for @pleaseSelectPickupDateAndTime.
  ///
  /// In en, this message translates to:
  /// **'Please select pickup date and time.'**
  String get pleaseSelectPickupDateAndTime;

  /// No description provided for @pickupSuccessfullyAssigned.
  ///
  /// In en, this message translates to:
  /// **'Pickup successfully assigned!'**
  String get pickupSuccessfullyAssigned;

  /// No description provided for @confirmAssignment.
  ///
  /// In en, this message translates to:
  /// **'Confirm Assignment'**
  String get confirmAssignment;

  /// No description provided for @tractorTrailer.
  ///
  /// In en, this message translates to:
  /// **'Tractor Trailer'**
  String get tractorTrailer;

  /// No description provided for @miniTruck.
  ///
  /// In en, this message translates to:
  /// **'Mini Truck'**
  String get miniTruck;

  /// No description provided for @heavyTruck.
  ///
  /// In en, this message translates to:
  /// **'Heavy Truck'**
  String get heavyTruck;

  /// No description provided for @pickupTruck.
  ///
  /// In en, this message translates to:
  /// **'Pickup Truck'**
  String get pickupTruck;

  /// No description provided for @settlementManagement.
  ///
  /// In en, this message translates to:
  /// **'Settlement Management'**
  String get settlementManagement;

  /// No description provided for @allSettlementsProcessed.
  ///
  /// In en, this message translates to:
  /// **'All settlements processed!'**
  String get allSettlementsProcessed;

  /// No description provided for @processSettlement.
  ///
  /// In en, this message translates to:
  /// **'Process Settlement'**
  String get processSettlement;

  /// No description provided for @markPaymentComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark Payment Complete'**
  String get markPaymentComplete;

  /// No description provided for @paymentMode.
  ///
  /// In en, this message translates to:
  /// **'Payment Mode'**
  String get paymentMode;

  /// No description provided for @settlementReference.
  ///
  /// In en, this message translates to:
  /// **'Settlement Reference'**
  String get settlementReference;

  /// No description provided for @process.
  ///
  /// In en, this message translates to:
  /// **'Process'**
  String get process;

  /// No description provided for @completePaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Complete Payment'**
  String get completePaymentTitle;

  /// No description provided for @confirmCompletePaymentMessage.
  ///
  /// In en, this message translates to:
  /// **'Mark this settlement as completed? This action is final.'**
  String get confirmCompletePaymentMessage;

  /// No description provided for @complete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get complete;

  /// No description provided for @paymentMarkedAsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Payment marked as completed!'**
  String get paymentMarkedAsCompleted;

  /// No description provided for @settlementProcessingInitiated.
  ///
  /// In en, this message translates to:
  /// **'Settlement processing initiated.'**
  String get settlementProcessingInitiated;

  /// No description provided for @paymentModeManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get paymentModeManual;

  /// No description provided for @paymentModeBankTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank Transfer'**
  String get paymentModeBankTransfer;

  /// No description provided for @paymentModeUpi.
  ///
  /// In en, this message translates to:
  /// **'UPI'**
  String get paymentModeUpi;

  /// No description provided for @paymentModeCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get paymentModeCash;

  /// No description provided for @paymentStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get paymentStatusPending;

  /// No description provided for @paymentStatusProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get paymentStatusProcessing;

  /// No description provided for @paymentStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get paymentStatusCompleted;

  /// No description provided for @paymentStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get paymentStatusFailed;

  /// No description provided for @paymentStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get paymentStatusCancelled;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @upcomingPickups.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Pickups'**
  String get upcomingPickups;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @driver.
  ///
  /// In en, this message translates to:
  /// **'Driver'**
  String get driver;

  /// No description provided for @scheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get scheduled;

  /// No description provided for @viewLogistics.
  ///
  /// In en, this message translates to:
  /// **'View Logistics'**
  String get viewLogistics;

  /// No description provided for @markAsDelivered.
  ///
  /// In en, this message translates to:
  /// **'Mark as Delivered'**
  String get markAsDelivered;

  /// No description provided for @completeDeliveryWorkflow.
  ///
  /// In en, this message translates to:
  /// **'Complete Delivery Workflow'**
  String get completeDeliveryWorkflow;

  /// No description provided for @updatedTo.
  ///
  /// In en, this message translates to:
  /// **'Updated to'**
  String get updatedTo;

  /// No description provided for @cancelAssignment.
  ///
  /// In en, this message translates to:
  /// **'Cancel Assignment'**
  String get cancelAssignment;

  /// No description provided for @areYouSureCancelLogisticsAssignment.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel this logistics assignment? This will revert the order so it can be reassigned.'**
  String get areYouSureCancelLogisticsAssignment;

  /// No description provided for @cancelLogistics.
  ///
  /// In en, this message translates to:
  /// **'Cancel Logistics'**
  String get cancelLogistics;

  /// No description provided for @logisticsCancelled.
  ///
  /// In en, this message translates to:
  /// **'Logistics cancelled'**
  String get logisticsCancelled;

  /// No description provided for @logisticsStatusAssigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned'**
  String get logisticsStatusAssigned;

  /// No description provided for @logisticsStatusPickupPending.
  ///
  /// In en, this message translates to:
  /// **'Pickup Pending'**
  String get logisticsStatusPickupPending;

  /// No description provided for @logisticsStatusInTransit.
  ///
  /// In en, this message translates to:
  /// **'In Transit'**
  String get logisticsStatusInTransit;

  /// No description provided for @logisticsStatusDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get logisticsStatusDelivered;

  /// No description provided for @logisticsStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get logisticsStatusCompleted;

  /// No description provided for @logisticsStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get logisticsStatusCancelled;

  /// No description provided for @updateLocation.
  ///
  /// In en, this message translates to:
  /// **'Update Location'**
  String get updateLocation;

  /// No description provided for @weatherConditionSunny.
  ///
  /// In en, this message translates to:
  /// **'Sunny, 32°C'**
  String get weatherConditionSunny;

  /// No description provided for @goodDayForFieldInspection.
  ///
  /// In en, this message translates to:
  /// **'Good day for field inspection.'**
  String get goodDayForFieldInspection;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @newListing.
  ///
  /// In en, this message translates to:
  /// **'New Listing'**
  String get newListing;

  /// No description provided for @myDeals.
  ///
  /// In en, this message translates to:
  /// **'My Deals'**
  String get myDeals;

  /// No description provided for @earnings.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get earnings;

  /// No description provided for @aiPrice.
  ///
  /// In en, this message translates to:
  /// **'AI Price'**
  String get aiPrice;

  /// No description provided for @totalEarnings.
  ///
  /// In en, this message translates to:
  /// **'Total Earnings'**
  String get totalEarnings;

  /// No description provided for @pendingPayments.
  ///
  /// In en, this message translates to:
  /// **'Pending Payments'**
  String get pendingPayments;

  /// No description provided for @estimatedValue.
  ///
  /// In en, this message translates to:
  /// **'Estimated Value'**
  String get estimatedValue;

  /// No description provided for @activeListings.
  ///
  /// In en, this message translates to:
  /// **'Active Listings'**
  String get activeListings;

  /// No description provided for @createListing.
  ///
  /// In en, this message translates to:
  /// **'Create Listing'**
  String get createListing;

  /// No description provided for @cropBiomassDetails.
  ///
  /// In en, this message translates to:
  /// **'Crop & Biomass Details'**
  String get cropBiomassDetails;

  /// No description provided for @selectFieldAndResidueType.
  ///
  /// In en, this message translates to:
  /// **'Select the field and specify the type of residue.'**
  String get selectFieldAndResidueType;

  /// No description provided for @errorLoadingFields.
  ///
  /// In en, this message translates to:
  /// **'Error Loading Fields:'**
  String get errorLoadingFields;

  /// No description provided for @noFieldsFound.
  ///
  /// In en, this message translates to:
  /// **'No Fields Found'**
  String get noFieldsFound;

  /// No description provided for @noFieldsFoundDescription.
  ///
  /// In en, this message translates to:
  /// **'You have not mapped any fields yet. Add a field to continue.'**
  String get noFieldsFoundDescription;

  /// No description provided for @createYourFirstField.
  ///
  /// In en, this message translates to:
  /// **'Create Your First Field'**
  String get createYourFirstField;

  /// No description provided for @selectFieldLocation.
  ///
  /// In en, this message translates to:
  /// **'Select Field Location'**
  String get selectFieldLocation;

  /// No description provided for @mapNewField.
  ///
  /// In en, this message translates to:
  /// **'Map New Field'**
  String get mapNewField;

  /// No description provided for @selectCropType.
  ///
  /// In en, this message translates to:
  /// **'Select Crop'**
  String get selectCropType;

  /// No description provided for @harvestDate.
  ///
  /// In en, this message translates to:
  /// **'Harvest Date'**
  String get harvestDate;

  /// No description provided for @nextImagesAndQuantity.
  ///
  /// In en, this message translates to:
  /// **'Next: Images & Quantity'**
  String get nextImagesAndQuantity;

  /// No description provided for @quantityAndVisuals.
  ///
  /// In en, this message translates to:
  /// **'Quantity & Visuals'**
  String get quantityAndVisuals;

  /// No description provided for @uploadClearPhotos.
  ///
  /// In en, this message translates to:
  /// **'Upload clear photos of the bundled or loose residue.'**
  String get uploadClearPhotos;

  /// No description provided for @estimatedResidueQuantity.
  ///
  /// In en, this message translates to:
  /// **'Estimated Residue Quantity'**
  String get estimatedResidueQuantity;

  /// No description provided for @autoCalculatedBasedOnFieldArea.
  ///
  /// In en, this message translates to:
  /// **'(Auto-calculated based on field area)'**
  String get autoCalculatedBasedOnFieldArea;

  /// No description provided for @uploadImages.
  ///
  /// In en, this message translates to:
  /// **'Upload Images'**
  String get uploadImages;

  /// No description provided for @nextAiPricingLogistics.
  ///
  /// In en, this message translates to:
  /// **'Next: AI Pricing & Logistics'**
  String get nextAiPricingLogistics;

  /// No description provided for @pricingAndLogistics.
  ///
  /// In en, this message translates to:
  /// **'Pricing & Logistics'**
  String get pricingAndLogistics;

  /// No description provided for @setExpectedPriceAndPickupPreferences.
  ///
  /// In en, this message translates to:
  /// **'Set your expected price and pickup preferences.'**
  String get setExpectedPriceAndPickupPreferences;

  /// No description provided for @aiPriceSuggestion.
  ///
  /// In en, this message translates to:
  /// **'AI Price Suggestion'**
  String get aiPriceSuggestion;

  /// No description provided for @basedOnCurrentMarketDemand.
  ///
  /// In en, this message translates to:
  /// **'Based on current market demand in your district'**
  String get basedOnCurrentMarketDemand;

  /// No description provided for @yourExpectedPriceTotal.
  ///
  /// In en, this message translates to:
  /// **'Your Expected Price'**
  String get yourExpectedPriceTotal;

  /// No description provided for @availableForPickupFrom.
  ///
  /// In en, this message translates to:
  /// **'Available for Pickup From'**
  String get availableForPickupFrom;

  /// No description provided for @storageAvailable.
  ///
  /// In en, this message translates to:
  /// **'Storage Available'**
  String get storageAvailable;

  /// No description provided for @canYouStoreThisResidueIfPickupIsDelayed.
  ///
  /// In en, this message translates to:
  /// **'Can you store this residue if pickup is delayed?'**
  String get canYouStoreThisResidueIfPickupIsDelayed;

  /// No description provided for @logisticsNotesOptional.
  ///
  /// In en, this message translates to:
  /// **'Logistics Notes (Optional)'**
  String get logisticsNotesOptional;

  /// No description provided for @reviewListing.
  ///
  /// In en, this message translates to:
  /// **'Review Listing'**
  String get reviewListing;

  /// No description provided for @reviewAndPublish.
  ///
  /// In en, this message translates to:
  /// **'Review & Publish'**
  String get reviewAndPublish;

  /// No description provided for @field.
  ///
  /// In en, this message translates to:
  /// **'Field'**
  String get field;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @cropType.
  ///
  /// In en, this message translates to:
  /// **'Crop Type'**
  String get cropType;

  /// No description provided for @estQuantity.
  ///
  /// In en, this message translates to:
  /// **'Est. Quantity'**
  String get estQuantity;

  /// No description provided for @expectedPrice.
  ///
  /// In en, this message translates to:
  /// **'Expected Price'**
  String get expectedPrice;

  /// No description provided for @pickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get pickup;

  /// No description provided for @na.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get na;

  /// No description provided for @storage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get storage;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not Available'**
  String get notAvailable;

  /// No description provided for @publishListing.
  ///
  /// In en, this message translates to:
  /// **'Publish Listing'**
  String get publishListing;

  /// No description provided for @listingPublishedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Listing published successfully!'**
  String get listingPublishedSuccessfully;

  /// No description provided for @searchByCropOrId.
  ///
  /// In en, this message translates to:
  /// **'Search by crop or ID...'**
  String get searchByCropOrId;

  /// No description provided for @noListingsFound.
  ///
  /// In en, this message translates to:
  /// **'No Listings Found'**
  String get noListingsFound;

  /// No description provided for @youDontHaveAnyActiveListingsYet.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any active listings yet.'**
  String get youDontHaveAnyActiveListingsYet;

  /// No description provided for @failedToLoadListings.
  ///
  /// In en, this message translates to:
  /// **'Failed to load listings'**
  String get failedToLoadListings;

  /// No description provided for @listingDetails.
  ///
  /// In en, this message translates to:
  /// **'Listing Details'**
  String get listingDetails;

  /// No description provided for @expectedPayout.
  ///
  /// In en, this message translates to:
  /// **'Expected Payout'**
  String get expectedPayout;

  /// No description provided for @aiPricingInsight.
  ///
  /// In en, this message translates to:
  /// **'AI Pricing Insight'**
  String get aiPricingInsight;

  /// No description provided for @moistureLevel.
  ///
  /// In en, this message translates to:
  /// **'Moisture Level'**
  String get moistureLevel;

  /// No description provided for @pickupDate.
  ///
  /// In en, this message translates to:
  /// **'Pickup Date'**
  String get pickupDate;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @realTimeBuyerActivity.
  ///
  /// In en, this message translates to:
  /// **'Real-time Buyer Activity'**
  String get realTimeBuyerActivity;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @viewDeal.
  ///
  /// In en, this message translates to:
  /// **'View Deal'**
  String get viewDeal;

  /// No description provided for @listingPaused.
  ///
  /// In en, this message translates to:
  /// **'Listing Paused'**
  String get listingPaused;

  /// No description provided for @listingResumed.
  ///
  /// In en, this message translates to:
  /// **'Listing Resumed'**
  String get listingResumed;

  /// No description provided for @deleteListing.
  ///
  /// In en, this message translates to:
  /// **'Delete Listing'**
  String get deleteListing;

  /// No description provided for @confirmDeleteListingMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this listing? This action cannot be undone.'**
  String get confirmDeleteListingMessage;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @listingDeleted.
  ///
  /// In en, this message translates to:
  /// **'Listing Deleted'**
  String get listingDeleted;

  /// No description provided for @relistItem.
  ///
  /// In en, this message translates to:
  /// **'Relist Item'**
  String get relistItem;

  /// No description provided for @relistWillCreateNewListing.
  ///
  /// In en, this message translates to:
  /// **'Relisting will create a new listing with the same details. You can update the price if needed.'**
  String get relistWillCreateNewListing;

  /// No description provided for @relist.
  ///
  /// In en, this message translates to:
  /// **'Relist'**
  String get relist;

  /// No description provided for @successfullyRelisted.
  ///
  /// In en, this message translates to:
  /// **'Successfully relisted'**
  String get successfullyRelisted;

  /// No description provided for @yourListingIsLive.
  ///
  /// In en, this message translates to:
  /// **'Your listing is now live.'**
  String get yourListingIsLive;

  /// No description provided for @failedToLoadActivity.
  ///
  /// In en, this message translates to:
  /// **'Failed to load activity'**
  String get failedToLoadActivity;

  /// No description provided for @yourPriceIsHighlyCompetitive.
  ///
  /// In en, this message translates to:
  /// **'Your price is highly competitive!'**
  String get yourPriceIsHighlyCompetitive;

  /// No description provided for @yourExpectedPriceIsSlightlyAboveCurrentMarketAverage.
  ///
  /// In en, this message translates to:
  /// **'Your expected price is slightly above the current market average.'**
  String get yourExpectedPriceIsSlightlyAboveCurrentMarketAverage;

  /// No description provided for @dealManagement.
  ///
  /// In en, this message translates to:
  /// **'Deal Management'**
  String get dealManagement;

  /// No description provided for @incomingRequests.
  ///
  /// In en, this message translates to:
  /// **'Incoming Requests'**
  String get incomingRequests;

  /// No description provided for @activeDeals.
  ///
  /// In en, this message translates to:
  /// **'Active Deals'**
  String get activeDeals;

  /// No description provided for @completedDeals.
  ///
  /// In en, this message translates to:
  /// **'Completed Deals'**
  String get completedDeals;

  /// No description provided for @rejectedDeals.
  ///
  /// In en, this message translates to:
  /// **'Rejected Deals'**
  String get rejectedDeals;

  /// No description provided for @noIncomingRequests.
  ///
  /// In en, this message translates to:
  /// **'No incoming requests.'**
  String get noIncomingRequests;

  /// No description provided for @noActiveDeals.
  ///
  /// In en, this message translates to:
  /// **'No active deals.'**
  String get noActiveDeals;

  /// No description provided for @noCompletedDealsYet.
  ///
  /// In en, this message translates to:
  /// **'No completed deals yet.'**
  String get noCompletedDealsYet;

  /// No description provided for @noRejectedDeals.
  ///
  /// In en, this message translates to:
  /// **'No rejected deals.'**
  String get noRejectedDeals;

  /// No description provided for @requests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get requests;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @dealDetails.
  ///
  /// In en, this message translates to:
  /// **'Deal Details'**
  String get dealDetails;

  /// No description provided for @listingNotFound.
  ///
  /// In en, this message translates to:
  /// **'Listing not found'**
  String get listingNotFound;

  /// No description provided for @orderDate.
  ///
  /// In en, this message translates to:
  /// **'Order Date'**
  String get orderDate;

  /// No description provided for @biomassType.
  ///
  /// In en, this message translates to:
  /// **'Biomass Type'**
  String get biomassType;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @offeredPrice.
  ///
  /// In en, this message translates to:
  /// **'Offered Price'**
  String get offeredPrice;

  /// No description provided for @acceptDeal.
  ///
  /// In en, this message translates to:
  /// **'Accept Deal'**
  String get acceptDeal;

  /// No description provided for @rejectDeal.
  ///
  /// In en, this message translates to:
  /// **'Reject Deal'**
  String get rejectDeal;

  /// No description provided for @errorLoadingLogistics.
  ///
  /// In en, this message translates to:
  /// **'Error loading logistics'**
  String get errorLoadingLogistics;

  /// No description provided for @confirmAcceptDealMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to accept this deal? This will mark the listing as sold and reject all other pending requests automatically.'**
  String get confirmAcceptDealMessage;

  /// No description provided for @dealAccepted.
  ///
  /// In en, this message translates to:
  /// **'Deal accepted!'**
  String get dealAccepted;

  /// No description provided for @confirmRejectDealMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reject this deal?'**
  String get confirmRejectDealMessage;

  /// No description provided for @dealRejected.
  ///
  /// In en, this message translates to:
  /// **'Deal rejected'**
  String get dealRejected;

  /// No description provided for @unknownCrop.
  ///
  /// In en, this message translates to:
  /// **'Unknown Crop'**
  String get unknownCrop;

  /// No description provided for @listingError.
  ///
  /// In en, this message translates to:
  /// **'Listing Error'**
  String get listingError;

  /// No description provided for @offer.
  ///
  /// In en, this message translates to:
  /// **'Offer'**
  String get offer;

  /// No description provided for @statusRequested.
  ///
  /// In en, this message translates to:
  /// **'Requested'**
  String get statusRequested;

  /// No description provided for @statusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get statusAccepted;

  /// No description provided for @statusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get statusRejected;

  /// No description provided for @statusPickupPending.
  ///
  /// In en, this message translates to:
  /// **'Pickup Pending'**
  String get statusPickupPending;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @myProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfileTitle;

  /// No description provided for @noProfileFound.
  ///
  /// In en, this message translates to:
  /// **'No profile found.'**
  String get noProfileFound;

  /// No description provided for @personalInfo.
  ///
  /// In en, this message translates to:
  /// **'Personal Info'**
  String get personalInfo;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get state;

  /// No description provided for @selectState.
  ///
  /// In en, this message translates to:
  /// **'Select State'**
  String get selectState;

  /// No description provided for @district.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get district;

  /// No description provided for @village.
  ///
  /// In en, this message translates to:
  /// **'Village'**
  String get village;

  /// No description provided for @villageOrAddress.
  ///
  /// In en, this message translates to:
  /// **'Village / Address'**
  String get villageOrAddress;

  /// No description provided for @farmDetails.
  ///
  /// In en, this message translates to:
  /// **'Farm Details'**
  String get farmDetails;

  /// No description provided for @preferredCrops.
  ///
  /// In en, this message translates to:
  /// **'Preferred Crops'**
  String get preferredCrops;

  /// No description provided for @totalLand.
  ///
  /// In en, this message translates to:
  /// **'Total Land'**
  String get totalLand;

  /// No description provided for @totalLandAreaAcres.
  ///
  /// In en, this message translates to:
  /// **'Total Land Area (acres)'**
  String get totalLandAreaAcres;

  /// No description provided for @editProfileButton.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfileButton;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated!'**
  String get profileUpdated;

  /// No description provided for @failedToUpdateProfile.
  ///
  /// In en, this message translates to:
  /// **'Failed to update profile.'**
  String get failedToUpdateProfile;

  /// No description provided for @newPhotoSelected.
  ///
  /// In en, this message translates to:
  /// **'New photo selected'**
  String get newPhotoSelected;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @enterCredentialsError.
  ///
  /// In en, this message translates to:
  /// **'Please enter username/email and password.'**
  String get enterCredentialsError;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @usernameOrEmail.
  ///
  /// In en, this message translates to:
  /// **'Username or Email'**
  String get usernameOrEmail;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginButton;

  /// No description provided for @newUserRegister.
  ///
  /// In en, this message translates to:
  /// **'New user? Register here'**
  String get newUserRegister;

  /// No description provided for @fillAllFieldsError.
  ///
  /// In en, this message translates to:
  /// **'Please fill in all fields.'**
  String get fillAllFieldsError;

  /// No description provided for @passwordsDoNotMatchError.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get passwordsDoNotMatchError;

  /// No description provided for @passwordTooShortError.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters.'**
  String get passwordTooShortError;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @alreadyHaveAccountLogin.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Login'**
  String get alreadyHaveAccountLogin;

  /// No description provided for @editListing.
  ///
  /// In en, this message translates to:
  /// **'Edit Listing'**
  String get editListing;

  /// No description provided for @pauseListing.
  ///
  /// In en, this message translates to:
  /// **'Pause Listing'**
  String get pauseListing;

  /// No description provided for @resumeListing.
  ///
  /// In en, this message translates to:
  /// **'Resume Listing'**
  String get resumeListing;

  /// No description provided for @failedToSubmit.
  ///
  /// In en, this message translates to:
  /// **'Failed to submit'**
  String get failedToSubmit;

  /// No description provided for @confirmAndPublishListing.
  ///
  /// In en, this message translates to:
  /// **'Confirm & Publish Listing'**
  String get confirmAndPublishListing;

  /// No description provided for @listingSummary.
  ///
  /// In en, this message translates to:
  /// **'Listing Summary'**
  String get listingSummary;

  /// No description provided for @totalResidue.
  ///
  /// In en, this message translates to:
  /// **'Total Residue'**
  String get totalResidue;

  /// No description provided for @uploadingAndProcessing.
  ///
  /// In en, this message translates to:
  /// **'Uploading and processing...'**
  String get uploadingAndProcessing;

  /// No description provided for @compressingImagesAndSavingListing.
  ///
  /// In en, this message translates to:
  /// **'Compressing images and saving listing'**
  String get compressingImagesAndSavingListing;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get takePhoto;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get chooseFromGallery;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @finishMapping.
  ///
  /// In en, this message translates to:
  /// **'Finish Mapping'**
  String get finishMapping;

  /// No description provided for @selectMappingMode.
  ///
  /// In en, this message translates to:
  /// **'Select Mapping Mode'**
  String get selectMappingMode;

  /// No description provided for @walkAroundField.
  ///
  /// In en, this message translates to:
  /// **'Walk Around Field'**
  String get walkAroundField;

  /// No description provided for @walkAroundFieldSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Walk the perimeter using GPS'**
  String get walkAroundFieldSubtitle;

  /// No description provided for @drawOnMap.
  ///
  /// In en, this message translates to:
  /// **'Draw On Map'**
  String get drawOnMap;

  /// No description provided for @drawOnMapSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap points on map to draw boundaries'**
  String get drawOnMapSubtitle;

  /// No description provided for @cancelMapping.
  ///
  /// In en, this message translates to:
  /// **'Cancel Mapping'**
  String get cancelMapping;

  /// No description provided for @cancelMappingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This will discard the recorded path. Are you sure?'**
  String get cancelMappingSubtitle;

  /// No description provided for @keepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep Going'**
  String get keepGoing;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @filterFields.
  ///
  /// In en, this message translates to:
  /// **'Filter Fields'**
  String get filterFields;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// No description provided for @sortByDate.
  ///
  /// In en, this message translates to:
  /// **'Sort By Date'**
  String get sortByDate;

  /// No description provided for @newestFirst.
  ///
  /// In en, this message translates to:
  /// **'Newest First'**
  String get newestFirst;

  /// No description provided for @oldestFirst.
  ///
  /// In en, this message translates to:
  /// **'Oldest First'**
  String get oldestFirst;

  /// No description provided for @cropTypeFilter.
  ///
  /// In en, this message translates to:
  /// **'Crop Type'**
  String get cropTypeFilter;

  /// No description provided for @noCropTypesAvailable.
  ///
  /// In en, this message translates to:
  /// **'No crop types available to filter.'**
  String get noCropTypesAvailable;

  /// No description provided for @applyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply Filters'**
  String get applyFilters;

  /// No description provided for @earningsEstimation.
  ///
  /// In en, this message translates to:
  /// **'EARNINGS ESTIMATION'**
  String get earningsEstimation;

  /// No description provided for @netFarmerPayout.
  ///
  /// In en, this message translates to:
  /// **'Net Farmer Payout'**
  String get netFarmerPayout;

  /// No description provided for @baseRate.
  ///
  /// In en, this message translates to:
  /// **'Base Rate'**
  String get baseRate;

  /// No description provided for @estimatedWeight.
  ///
  /// In en, this message translates to:
  /// **'Estimated Weight'**
  String get estimatedWeight;

  /// No description provided for @grossValue.
  ///
  /// In en, this message translates to:
  /// **'Gross Value'**
  String get grossValue;

  /// No description provided for @handlingCost.
  ///
  /// In en, this message translates to:
  /// **'Handling Cost'**
  String get handlingCost;

  /// No description provided for @industryCostBreakdown.
  ///
  /// In en, this message translates to:
  /// **'INDUSTRY COST BREAKDOWN'**
  String get industryCostBreakdown;

  /// No description provided for @biomassPayout.
  ///
  /// In en, this message translates to:
  /// **'Biomass Payout'**
  String get biomassPayout;

  /// No description provided for @platformFee.
  ///
  /// In en, this message translates to:
  /// **'Platform Fee (3%)'**
  String get platformFee;

  /// No description provided for @totalIndustryCost.
  ///
  /// In en, this message translates to:
  /// **'Total Industry Cost'**
  String get totalIndustryCost;

  /// No description provided for @saveToMyHistory.
  ///
  /// In en, this message translates to:
  /// **'Save to My History'**
  String get saveToMyHistory;

  /// No description provided for @pleaseSelectField.
  ///
  /// In en, this message translates to:
  /// **'Please select a field.'**
  String get pleaseSelectField;

  /// No description provided for @pleaseSelectCropType.
  ///
  /// In en, this message translates to:
  /// **'Please select a crop type.'**
  String get pleaseSelectCropType;

  /// No description provided for @pleaseEnterValidWeight.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid estimated weight in tonnes.'**
  String get pleaseEnterValidWeight;

  /// No description provided for @estimationSaved.
  ///
  /// In en, this message translates to:
  /// **'Estimation saved to history'**
  String get estimationSaved;

  /// No description provided for @priceEstimation.
  ///
  /// In en, this message translates to:
  /// **'Price Estimation'**
  String get priceEstimation;

  /// No description provided for @calculateEarnings.
  ///
  /// In en, this message translates to:
  /// **'Calculate Earnings'**
  String get calculateEarnings;

  /// No description provided for @chooseField.
  ///
  /// In en, this message translates to:
  /// **'Choose a field'**
  String get chooseField;

  /// No description provided for @transportDistance.
  ///
  /// In en, this message translates to:
  /// **'Transport Distance'**
  String get transportDistance;

  /// No description provided for @weightLabel.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weightLabel;

  /// No description provided for @priceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get priceLabel;

  /// No description provided for @listedLabel.
  ///
  /// In en, this message translates to:
  /// **'Listed'**
  String get listedLabel;

  /// No description provided for @estimatedTonnes.
  ///
  /// In en, this message translates to:
  /// **'Estimated Tonnes'**
  String get estimatedTonnes;

  /// No description provided for @tonnes.
  ///
  /// In en, this message translates to:
  /// **'tonnes'**
  String get tonnes;

  /// No description provided for @selectFieldStep.
  ///
  /// In en, this message translates to:
  /// **'1. Select Field'**
  String get selectFieldStep;

  /// No description provided for @confirmDetailsStep.
  ///
  /// In en, this message translates to:
  /// **'2. Confirm Details'**
  String get confirmDetailsStep;

  /// No description provided for @pricingHistory.
  ///
  /// In en, this message translates to:
  /// **'Pricing History'**
  String get pricingHistory;

  /// No description provided for @noHistoryFound.
  ///
  /// In en, this message translates to:
  /// **'No pricing history found.'**
  String get noHistoryFound;

  /// No description provided for @newEstimation.
  ///
  /// In en, this message translates to:
  /// **'New Estimation'**
  String get newEstimation;

  /// No description provided for @payoutLabel.
  ///
  /// In en, this message translates to:
  /// **'Payout'**
  String get payoutLabel;

  /// No description provided for @distanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get distanceLabel;

  /// No description provided for @savedEstimationsAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Your saved estimations will appear here.'**
  String get savedEstimationsAppearHere;

  /// No description provided for @quantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantityLabel;

  /// No description provided for @statusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusLabel;

  /// No description provided for @networkConnectionError.
  ///
  /// In en, this message translates to:
  /// **'Unable to connect to server. Please check your internet connection.'**
  String get networkConnectionError;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String error(String error);

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}m ago'**
  String minutesAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}h ago'**
  String hoursAgo(int count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String daysAgo(int count);

  /// No description provided for @namaste.
  ///
  /// In en, this message translates to:
  /// **'Namaste, {name} ðŸ™'**
  String namaste(String name);

  /// No description provided for @humidityValue.
  ///
  /// In en, this message translates to:
  /// **'Humidity: {value}'**
  String humidityValue(String value);

  /// No description provided for @carbonSavedValue.
  ///
  /// In en, this message translates to:
  /// **'{value}T Carbon Saved'**
  String carbonSavedValue(String value);

  /// No description provided for @estimatedResidueValue.
  ///
  /// In en, this message translates to:
  /// **'~ {value} Tonnes'**
  String estimatedResidueValue(String value);

  /// No description provided for @aiPriceValue.
  ///
  /// In en, this message translates to:
  /// **'{value}'**
  String aiPriceValue(String value);

  /// No description provided for @imagesAttached.
  ///
  /// In en, this message translates to:
  /// **'{count} images attached'**
  String imagesAttached(String count);

  /// No description provided for @buyerRequestReceived.
  ///
  /// In en, this message translates to:
  /// **'Buyer Request Received'**
  String buyerRequestReceived(String count);

  /// No description provided for @marketAvgValue.
  ///
  /// In en, this message translates to:
  /// **'Market Avg: {amount}/ton'**
  String marketAvgValue(String amount);

  /// No description provided for @errorLoadingListing.
  ///
  /// In en, this message translates to:
  /// **'Error loading listing: {error}'**
  String errorLoadingListing(String error);

  /// No description provided for @statusUpdatedTo.
  ///
  /// In en, this message translates to:
  /// **'Status updated to {status}'**
  String statusUpdatedTo(String status);

  /// No description provided for @acresConfigured.
  ///
  /// In en, this message translates to:
  /// **'{value} acres'**
  String acresConfigured(String value);

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed: {error}'**
  String loginFailed(String error);

  /// No description provided for @registrationFailed.
  ///
  /// In en, this message translates to:
  /// **'Registration failed: {error}'**
  String registrationFailed(String error);

  /// No description provided for @weightTonnes.
  ///
  /// In en, this message translates to:
  /// **'Weight: {value} tonnes'**
  String weightTonnes(String value);

  /// No description provided for @transport.
  ///
  /// In en, this message translates to:
  /// **'Transport ({value}km)'**
  String transport(String value);

  /// No description provided for @photosAttached.
  ///
  /// In en, this message translates to:
  /// **'{count} photos attached'**
  String photosAttached(String count);

  /// No description provided for @estimatedTonnesDesc.
  ///
  /// In en, this message translates to:
  /// **'Estimated: {factor}t per acre for {acres} ac'**
  String estimatedTonnesDesc(String factor, String acres);

  /// No description provided for @transportDistanceKm.
  ///
  /// In en, this message translates to:
  /// **'{distance} KM (to Demo Industry)'**
  String transportDistanceKm(String distance);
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
      <String>['en', 'hi', 'mr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'mr':
      return AppLocalizationsMr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
