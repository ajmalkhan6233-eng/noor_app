import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_si.dart';
import 'app_localizations_ta.dart';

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
    Locale('si'),
    Locale('ta')
  ];

  /// No description provided for @homeTab.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTab;

  /// No description provided for @moreTab.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreTab;

  /// No description provided for @quranTabLabel.
  ///
  /// In en, this message translates to:
  /// **'Al Quran'**
  String get quranTabLabel;

  /// No description provided for @duasTabLabel.
  ///
  /// In en, this message translates to:
  /// **'Duas & Dhikr'**
  String get duasTabLabel;

  /// No description provided for @settingsSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsSemanticLabel;

  /// No description provided for @settingsHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to open Settings'**
  String get settingsHint;

  /// No description provided for @openItemHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to open {label}'**
  String openItemHint(String label);

  /// No description provided for @openHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to open'**
  String get openHint;

  /// No description provided for @comingSoonHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap for details'**
  String get comingSoonHint;

  /// No description provided for @comingSoonMessage.
  ///
  /// In en, this message translates to:
  /// **'{feature} is being rebuilt and will be back soon.'**
  String comingSoonMessage(String feature);

  /// No description provided for @cancelLabel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelLabel;

  /// No description provided for @saveLabel.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveLabel;

  /// No description provided for @closeLabel.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeLabel;

  /// No description provided for @closeDialogSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Close dialog'**
  String get closeDialogSemanticLabel;

  /// No description provided for @tasbihScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Tasbih'**
  String get tasbihScreenTitle;

  /// No description provided for @tasbihCounterSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Tasbih counter'**
  String get tasbihCounterSemanticLabel;

  /// No description provided for @tasbihResetSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Reset tasbih count'**
  String get tasbihResetSemanticLabel;

  /// No description provided for @resetLabel.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetLabel;

  /// No description provided for @tasbihResetHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to reset the count to zero'**
  String get tasbihResetHint;

  /// No description provided for @tasbihIncrementHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to increment'**
  String get tasbihIncrementHint;

  /// No description provided for @tasbihVibrationLabel.
  ///
  /// In en, this message translates to:
  /// **'Vibration'**
  String get tasbihVibrationLabel;

  /// No description provided for @dhikrSelectorSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Dhikr to count'**
  String get dhikrSelectorSemanticLabel;

  /// No description provided for @currentlyCountingLabel.
  ///
  /// In en, this message translates to:
  /// **'Currently counting {dhikr}'**
  String currentlyCountingLabel(String dhikr);

  /// No description provided for @selectDhikrHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to count {dhikr} instead'**
  String selectDhikrHint(String dhikr);

  /// No description provided for @prayerTimesScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer Times'**
  String get prayerTimesScreenTitle;

  /// No description provided for @openMonthlyTimetableSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Open monthly prayer timetable'**
  String get openMonthlyTimetableSemanticLabel;

  /// No description provided for @monthlyTimetableScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly Timetable'**
  String get monthlyTimetableScreenTitle;

  /// No description provided for @useGpsSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Use my current location'**
  String get useGpsSemanticLabel;

  /// No description provided for @useGpsHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to resolve your location via GPS'**
  String get useGpsHint;

  /// No description provided for @locatingLabel.
  ///
  /// In en, this message translates to:
  /// **'Locating…'**
  String get locatingLabel;

  /// No description provided for @useMyLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Use my location'**
  String get useMyLocationLabel;

  /// No description provided for @latitudeLabel.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get latitudeLabel;

  /// No description provided for @longitudeLabel.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get longitudeLabel;

  /// No description provided for @applyManualLocationSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Apply manual coordinates'**
  String get applyManualLocationSemanticLabel;

  /// No description provided for @applyCoordinatesLabel.
  ///
  /// In en, this message translates to:
  /// **'Apply coordinates'**
  String get applyCoordinatesLabel;

  /// No description provided for @manualLatitudeSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Manual latitude entry'**
  String get manualLatitudeSemanticLabel;

  /// No description provided for @manualLongitudeSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Manual longitude entry'**
  String get manualLongitudeSemanticLabel;

  /// No description provided for @calculationMethodSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Calculation method'**
  String get calculationMethodSemanticLabel;

  /// No description provided for @asrMadhabSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Asr madhab'**
  String get asrMadhabSemanticLabel;

  /// No description provided for @highLatitudeRuleSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'High latitude rule'**
  String get highLatitudeRuleSemanticLabel;

  /// No description provided for @highLatitudeUnresolvedMessage.
  ///
  /// In en, this message translates to:
  /// **'No genuine Isha (or Fajr) time exists for this location and date — the sun does not reach the required angle. Showing an estimated clock time here would be misleading, so none is shown.'**
  String get highLatitudeUnresolvedMessage;

  /// No description provided for @districtSelectorSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Select a Sri Lankan district'**
  String get districtSelectorSemanticLabel;

  /// No description provided for @districtFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Sri Lankan district (optional)'**
  String get districtFieldLabel;

  /// No description provided for @chooseDistrictHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a district'**
  String get chooseDistrictHint;

  /// No description provided for @noneSelectedLabel.
  ///
  /// In en, this message translates to:
  /// **'None selected'**
  String get noneSelectedLabel;

  /// No description provided for @enterLocationPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter your location to see prayer times.'**
  String get enterLocationPrompt;

  /// No description provided for @activeCalculationSettingsLabel.
  ///
  /// In en, this message translates to:
  /// **'Active calculation settings: {text}'**
  String activeCalculationSettingsLabel(String text);

  /// No description provided for @qiblaScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Qibla'**
  String get qiblaScreenTitle;

  /// No description provided for @qiblaNeedleSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Qibla direction needle'**
  String get qiblaNeedleSemanticLabel;

  /// No description provided for @recentreCompassLabel.
  ///
  /// In en, this message translates to:
  /// **'Recentre compass'**
  String get recentreCompassLabel;

  /// No description provided for @qiblaCalibrationPromptMessage.
  ///
  /// In en, this message translates to:
  /// **'Compass reading is uncalibrated or unreliable — move your device in a figure-eight motion to calibrate. The needle is dimmed until then so it is never shown pointing confidently in a wrong direction.'**
  String get qiblaCalibrationPromptMessage;

  /// No description provided for @qiblaNoCompassMessage.
  ///
  /// In en, this message translates to:
  /// **'This device has no compass — showing the qibla bearing as a number only.'**
  String get qiblaNoCompassMessage;

  /// No description provided for @qiblaAlignedMessage.
  ///
  /// In en, this message translates to:
  /// **'Alhamdulillah — Qibla found'**
  String get qiblaAlignedMessage;

  /// No description provided for @qiblaTurnLeft.
  ///
  /// In en, this message translates to:
  /// **'Turn left {degrees}°'**
  String qiblaTurnLeft(Object degrees);

  /// No description provided for @qiblaTurnRight.
  ///
  /// In en, this message translates to:
  /// **'Turn right {degrees}°'**
  String qiblaTurnRight(Object degrees);

  /// No description provided for @qiblaRotateMessage.
  ///
  /// In en, this message translates to:
  /// **'Rotate to find Qibla'**
  String get qiblaRotateMessage;

  /// No description provided for @qiblaAlignedPillLabel.
  ///
  /// In en, this message translates to:
  /// **'Qibla Aligned'**
  String get qiblaAlignedPillLabel;

  /// No description provided for @qiblaYourLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Your location'**
  String get qiblaYourLocationLabel;

  /// No description provided for @qiblaRouteCaption.
  ///
  /// In en, this message translates to:
  /// **'{origin} to the Kaaba'**
  String qiblaRouteCaption(String origin);

  /// No description provided for @qiblaFlyingLabel.
  ///
  /// In en, this message translates to:
  /// **'flying'**
  String get qiblaFlyingLabel;

  /// No description provided for @qiblaCamelLabel.
  ///
  /// In en, this message translates to:
  /// **'by camel'**
  String get qiblaCamelLabel;

  /// No description provided for @qiblaFootLabel.
  ///
  /// In en, this message translates to:
  /// **'on foot'**
  String get qiblaFootLabel;

  /// No description provided for @qiblaHoursAbbrev.
  ///
  /// In en, this message translates to:
  /// **'≈ {hours} hrs'**
  String qiblaHoursAbbrev(int hours);

  /// No description provided for @qiblaDaysAbbrev.
  ///
  /// In en, this message translates to:
  /// **'≈ {days} days'**
  String qiblaDaysAbbrev(int days);

  /// No description provided for @qiblaMonthsAbbrev.
  ///
  /// In en, this message translates to:
  /// **'≈ {months} months'**
  String qiblaMonthsAbbrev(int months);

  /// No description provided for @qiblaFacingReadoutLabel.
  ///
  /// In en, this message translates to:
  /// **'FACING'**
  String get qiblaFacingReadoutLabel;

  /// No description provided for @qiblaBearingReadoutLabel.
  ///
  /// In en, this message translates to:
  /// **'QIBLA'**
  String get qiblaBearingReadoutLabel;

  /// No description provided for @qiblaHoldLevelLabel.
  ///
  /// In en, this message translates to:
  /// **'Hold level'**
  String get qiblaHoldLevelLabel;

  /// No description provided for @qiblaFlatSurfaceCaption.
  ///
  /// In en, this message translates to:
  /// **'Keep phone flat, away from metal.'**
  String get qiblaFlatSurfaceCaption;

  /// No description provided for @qiblaTravelEstimateSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Rough travel time estimates: {hours} hours flying, {days} days by camel, {months} months on foot'**
  String qiblaTravelEstimateSemanticLabel(int hours, int days, int months);

  /// No description provided for @quranScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get quranScreenTitle;

  /// No description provided for @bookmarksLabel.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get bookmarksLabel;

  /// No description provided for @quranCoverTapToBegin.
  ///
  /// In en, this message translates to:
  /// **'Tap or swipe to begin'**
  String get quranCoverTapToBegin;

  /// No description provided for @quranCoverSemanticsLabel.
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get quranCoverSemanticsLabel;

  /// No description provided for @quranCoverSemanticsHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap or swipe to open the surah index'**
  String get quranCoverSemanticsHint;

  /// No description provided for @noBookmarksMessage.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet — tap the bookmark icon on any ayah while reading to save it here.'**
  String get noBookmarksMessage;

  /// No description provided for @noAzkarBookmarksMessage.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet — tap the bookmark icon on any dua to save it here.'**
  String get noAzkarBookmarksMessage;

  /// No description provided for @searchQuranSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Search the Quran'**
  String get searchQuranSemanticLabel;

  /// No description provided for @searchHintText.
  ///
  /// In en, this message translates to:
  /// **'Search…'**
  String get searchHintText;

  /// No description provided for @searchResultSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Search result: Surah {surahId}, Ayah {ayahNumber}'**
  String searchResultSemanticLabel(int surahId, int ayahNumber);

  /// No description provided for @surahAyahLabel.
  ///
  /// In en, this message translates to:
  /// **'Surah {surahId}, Ayah {ayahNumber}'**
  String surahAyahLabel(int surahId, int ayahNumber);

  /// No description provided for @surahReaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Surah {surahId}'**
  String surahReaderTitle(int surahId);

  /// No description provided for @quranAssetMissingMessage.
  ///
  /// In en, this message translates to:
  /// **'Add a Quran source file to enable this feature.'**
  String get quranAssetMissingMessage;

  /// No description provided for @quranVerificationFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Reinstall or update the app to restore the Quran text — the file on this device did not pass verification.'**
  String get quranVerificationFailedMessage;

  /// No description provided for @importingQuranProgressSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Importing Quran text, {percent} percent complete'**
  String importingQuranProgressSemanticLabel(int percent);

  /// No description provided for @importingQuranLabel.
  ///
  /// In en, this message translates to:
  /// **'Importing Quran text…'**
  String get importingQuranLabel;

  /// No description provided for @azkarScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Azkar'**
  String get azkarScreenTitle;

  /// No description provided for @dhikrCountSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Count for this dhikr: {count} of {total}'**
  String dhikrCountSemanticLabel(int count, int total);

  /// No description provided for @countHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to count one repetition'**
  String get countHint;

  /// No description provided for @sourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Source: {source}'**
  String sourceLabel(String source);

  /// No description provided for @nextPrayerLabel.
  ///
  /// In en, this message translates to:
  /// **'Next prayer'**
  String get nextPrayerLabel;

  /// No description provided for @nextPrayerAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'Next prayer: {name} at {time}'**
  String nextPrayerAnnouncement(String name, String time);

  /// No description provided for @ishaPassedAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'Isha has passed; next prayer is tomorrow\'s Fajr'**
  String get ishaPassedAnnouncement;

  /// No description provided for @todayLabel.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get todayLabel;

  /// No description provided for @setLocationPrompt.
  ///
  /// In en, this message translates to:
  /// **'Set your location on the Prayer Times tab to see today\'s schedule here.'**
  String get setLocationPrompt;

  /// No description provided for @notificationsSectionHeader.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsSectionHeader;

  /// No description provided for @locationNameDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Location name'**
  String get locationNameDialogTitle;

  /// No description provided for @editLocationNameHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to edit your location name'**
  String get editLocationNameHint;

  /// No description provided for @locationLabelSemanticValue.
  ///
  /// In en, this message translates to:
  /// **'Location: {label}'**
  String locationLabelSemanticValue(String label);

  /// No description provided for @locationNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Amman, Jordan'**
  String get locationNameHint;

  /// No description provided for @qiblaLabel.
  ///
  /// In en, this message translates to:
  /// **'Qibla'**
  String get qiblaLabel;

  /// No description provided for @calendarLabel.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendarLabel;

  /// No description provided for @calendarRemindersTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get calendarRemindersTitle;

  /// No description provided for @calendarReminderEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'No reminders on this day yet.'**
  String get calendarReminderEmptyMessage;

  /// No description provided for @calendarReminderNoteHint.
  ///
  /// In en, this message translates to:
  /// **'What\'s this reminder for?'**
  String get calendarReminderNoteHint;

  /// No description provided for @calendarReminderAddButton.
  ///
  /// In en, this message translates to:
  /// **'Add reminder'**
  String get calendarReminderAddButton;

  /// No description provided for @calendarReminderDeleteHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to delete this reminder'**
  String get calendarReminderDeleteHint;

  /// No description provided for @zakatCalculatorLabel.
  ///
  /// In en, this message translates to:
  /// **'Zakat calculator'**
  String get zakatCalculatorLabel;

  /// No description provided for @aboutLabel.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutLabel;

  /// No description provided for @calculationSectionHeader.
  ///
  /// In en, this message translates to:
  /// **'Calculation'**
  String get calculationSectionHeader;

  /// No description provided for @manualAdjustmentsSectionHeader.
  ///
  /// In en, this message translates to:
  /// **'Manual adjustments (minutes)'**
  String get manualAdjustmentsSectionHeader;

  /// No description provided for @iqamathOffsetsSectionHeader.
  ///
  /// In en, this message translates to:
  /// **'Iqamath offsets (minutes after adhan)'**
  String get iqamathOffsetsSectionHeader;

  /// No description provided for @preReminderSectionHeader.
  ///
  /// In en, this message translates to:
  /// **'Pre-adhan reminder'**
  String get preReminderSectionHeader;

  /// No description provided for @batteryOptimizationSectionHeader.
  ///
  /// In en, this message translates to:
  /// **'Reliable notifications'**
  String get batteryOptimizationSectionHeader;

  /// No description provided for @batteryOptimizationExemptedMessage.
  ///
  /// In en, this message translates to:
  /// **'This app is exempt from battery optimization — prayer notifications can fire reliably even when the app is closed.'**
  String get batteryOptimizationExemptedMessage;

  /// No description provided for @batteryOptimizationNotExemptedMessage.
  ///
  /// In en, this message translates to:
  /// **'Some phones (especially Samsung, Xiaomi, and Huawei) silently stop scheduled prayer notifications to save battery unless this app is exempted.'**
  String get batteryOptimizationNotExemptedMessage;

  /// No description provided for @grantBatteryOptimizationExemptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Allow unrestricted battery use'**
  String get grantBatteryOptimizationExemptionLabel;

  /// No description provided for @sunnahFastingCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Sunnah Fasting Today'**
  String get sunnahFastingCardTitle;

  /// No description provided for @sunnahFastingWeekdayReason.
  ///
  /// In en, this message translates to:
  /// **'Fasting today is a recommended Sunnah — Mondays and Thursdays are among the Prophet\'s ﷺ regular fasting days.'**
  String get sunnahFastingWeekdayReason;

  /// No description provided for @sunnahFastingWhiteDayReason.
  ///
  /// In en, this message translates to:
  /// **'Today is a White Day (the 13th-15th of the Hijri month) — a recommended day to fast.'**
  String get sunnahFastingWhiteDayReason;

  /// No description provided for @sunnahFastingWhiteDayAndWeekdayReason.
  ///
  /// In en, this message translates to:
  /// **'Today is both a White Day and a recommended weekday fast — an especially favoured day to fast.'**
  String get sunnahFastingWhiteDayAndWeekdayReason;

  /// No description provided for @locationSectionHeader.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get locationSectionHeader;

  /// No description provided for @manageLocationInSettingsLabel.
  ///
  /// In en, this message translates to:
  /// **'Manage location in Settings'**
  String get manageLocationInSettingsLabel;

  /// No description provided for @locationResolveFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Could not resolve your location. Try again, or pick a district below.'**
  String get locationResolveFailedMessage;

  /// No description provided for @usingGpsAutoResolveMessage.
  ///
  /// In en, this message translates to:
  /// **'Using GPS — resolves automatically each time you open the app.'**
  String get usingGpsAutoResolveMessage;

  /// No description provided for @silentModeSectionHeader.
  ///
  /// In en, this message translates to:
  /// **'Silent mode'**
  String get silentModeSectionHeader;

  /// No description provided for @displaySectionHeader.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get displaySectionHeader;

  /// No description provided for @languageSectionHeader.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSectionHeader;

  /// No description provided for @countrySectionHeader.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get countrySectionHeader;

  /// No description provided for @countryPickerSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get countryPickerSemanticLabel;

  /// No description provided for @comingSoonLabel.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoonLabel;

  /// No description provided for @countryComingSoonHint.
  ///
  /// In en, this message translates to:
  /// **'Not available yet — Sri Lanka is the only fully working country right now'**
  String get countryComingSoonHint;

  /// No description provided for @countrySriLanka.
  ///
  /// In en, this message translates to:
  /// **'Sri Lanka'**
  String get countrySriLanka;

  /// No description provided for @countryIndia.
  ///
  /// In en, this message translates to:
  /// **'India'**
  String get countryIndia;

  /// No description provided for @countryMalaysia.
  ///
  /// In en, this message translates to:
  /// **'Malaysia'**
  String get countryMalaysia;

  /// No description provided for @countryUnitedKingdom.
  ///
  /// In en, this message translates to:
  /// **'United Kingdom'**
  String get countryUnitedKingdom;

  /// No description provided for @countryUnitedStates.
  ///
  /// In en, this message translates to:
  /// **'United States'**
  String get countryUnitedStates;

  /// No description provided for @themeSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeSemanticLabel;

  /// No description provided for @arabicTextSizeSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Arabic text size'**
  String get arabicTextSizeSemanticLabel;

  /// No description provided for @hijriOffsetLabel.
  ///
  /// In en, this message translates to:
  /// **'Hijri offset'**
  String get hijriOffsetLabel;

  /// No description provided for @decreaseHijriOffsetLabel.
  ///
  /// In en, this message translates to:
  /// **'Decrease Hijri offset'**
  String get decreaseHijriOffsetLabel;

  /// No description provided for @increaseHijriOffsetLabel.
  ///
  /// In en, this message translates to:
  /// **'Increase Hijri offset'**
  String get increaseHijriOffsetLabel;

  /// No description provided for @decreaseOffsetLabel.
  ///
  /// In en, this message translates to:
  /// **'Decrease {label} offset'**
  String decreaseOffsetLabel(String label);

  /// No description provided for @increaseOffsetLabel.
  ///
  /// In en, this message translates to:
  /// **'Increase {label} offset'**
  String increaseOffsetLabel(String label);

  /// No description provided for @decreaseIqamathOffsetLabel.
  ///
  /// In en, this message translates to:
  /// **'Decrease {label} iqamath offset'**
  String decreaseIqamathOffsetLabel(String label);

  /// No description provided for @increaseIqamathOffsetLabel.
  ///
  /// In en, this message translates to:
  /// **'Increase {label} iqamath offset'**
  String increaseIqamathOffsetLabel(String label);

  /// No description provided for @extraMinutesAfterIqamathLabel.
  ///
  /// In en, this message translates to:
  /// **'Extra minutes after iqamath'**
  String get extraMinutesAfterIqamathLabel;

  /// No description provided for @decreaseExtraSilentMinutesLabel.
  ///
  /// In en, this message translates to:
  /// **'Decrease extra silent minutes'**
  String get decreaseExtraSilentMinutesLabel;

  /// No description provided for @increaseExtraSilentMinutesLabel.
  ///
  /// In en, this message translates to:
  /// **'Increase extra silent minutes'**
  String get increaseExtraSilentMinutesLabel;

  /// No description provided for @grantDndAccessLabel.
  ///
  /// In en, this message translates to:
  /// **'Grant Do Not Disturb access'**
  String get grantDndAccessLabel;

  /// No description provided for @grantDndAccessHint.
  ///
  /// In en, this message translates to:
  /// **'Required for Silent Mode to change the ringer automatically'**
  String get grantDndAccessHint;

  /// No description provided for @silentModeToggleSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'{label} silent mode'**
  String silentModeToggleSemanticLabel(String label);

  /// No description provided for @notificationToggleSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'{label} notification'**
  String notificationToggleSemanticLabel(String label);

  /// No description provided for @previewAdhanSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Preview {label} Adhan'**
  String previewAdhanSemanticLabel(String label);

  /// No description provided for @playPreviewHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to play'**
  String get playPreviewHint;

  /// No description provided for @stopPreviewHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to stop'**
  String get stopPreviewHint;

  /// No description provided for @aboutNoorSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'About noor'**
  String get aboutNoorSemanticLabel;

  /// No description provided for @supportNoorTitle.
  ///
  /// In en, this message translates to:
  /// **'Support noor'**
  String get supportNoorTitle;

  /// No description provided for @supportNoorMessage.
  ///
  /// In en, this message translates to:
  /// **'noor is offline and ad-free — always. If you would like to support its development, details are on the project page. JazakAllahu khairan.'**
  String get supportNoorMessage;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'A clean, privacy-first, ad-free Islamic utility app. Fully offline: no ads, no analytics, no remote telemetry.'**
  String get appTagline;

  /// No description provided for @typefacesHeader.
  ///
  /// In en, this message translates to:
  /// **'Typefaces'**
  String get typefacesHeader;

  /// No description provided for @fontRoleDisplay.
  ///
  /// In en, this message translates to:
  /// **'Display — prayer times, the Bismillah, headers'**
  String get fontRoleDisplay;

  /// No description provided for @fontRoleBody.
  ///
  /// In en, this message translates to:
  /// **'Body — labels, settings, controls'**
  String get fontRoleBody;

  /// No description provided for @fontRoleArabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic text'**
  String get fontRoleArabic;

  /// No description provided for @fontRoleTamil.
  ///
  /// In en, this message translates to:
  /// **'Tamil UI text'**
  String get fontRoleTamil;

  /// No description provided for @fontRoleSinhala.
  ///
  /// In en, this message translates to:
  /// **'Sinhala UI text'**
  String get fontRoleSinhala;

  /// No description provided for @fontLicenceNotice.
  ///
  /// In en, this message translates to:
  /// **'Each is licensed under the SIL Open Font Licence 1.1 and bundled with the app for fully offline use.'**
  String get fontLicenceNotice;

  /// No description provided for @openSourceLicencesLabel.
  ///
  /// In en, this message translates to:
  /// **'Open source licences'**
  String get openSourceLicencesLabel;

  /// No description provided for @openLicencesHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to view third-party licences'**
  String get openLicencesHint;

  /// No description provided for @noLicencesMessage.
  ///
  /// In en, this message translates to:
  /// **'No third-party licences to show.'**
  String get noLicencesMessage;

  /// No description provided for @licenceExpandHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to expand'**
  String get licenceExpandHint;

  /// No description provided for @licenceCollapseHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to collapse'**
  String get licenceCollapseHint;

  /// No description provided for @packageLicenceSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'{package} licence'**
  String packageLicenceSemanticLabel(String package);

  /// No description provided for @textSourcesHeader.
  ///
  /// In en, this message translates to:
  /// **'Text sources'**
  String get textSourcesHeader;

  /// No description provided for @quranSourceAttribution.
  ///
  /// In en, this message translates to:
  /// **'Quran text: Tanzil Quran Text (Uthmani, version 1.0.2), Copyright © Tanzil.net, licensed under Creative Commons Attribution 3.0. Unmodified verbatim copy; see assets/quran/README.md for full provenance and verification details.'**
  String get quranSourceAttribution;

  /// No description provided for @copyTanzilLinkSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Copy tanzil.net link'**
  String get copyTanzilLinkSemanticLabel;

  /// No description provided for @copyTanzilLinkHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to copy the Tanzil Project web address'**
  String get copyTanzilLinkHint;

  /// No description provided for @copiedTanzilMessage.
  ///
  /// In en, this message translates to:
  /// **'Copied tanzil.net'**
  String get copiedTanzilMessage;

  /// No description provided for @englishTranslationAttribution.
  ///
  /// In en, this message translates to:
  /// **'English translation: Saheeh International (Umm Muhammad), via Tanzil.net. Tanzil restricts translations to non-commercial use; see assets/quran_translations/README.md for full provenance and license detail.'**
  String get englishTranslationAttribution;

  /// No description provided for @goldSilverHeader.
  ///
  /// In en, this message translates to:
  /// **'Gold & silver'**
  String get goldSilverHeader;

  /// No description provided for @goldGramsLabel.
  ///
  /// In en, this message translates to:
  /// **'Gold (grams)'**
  String get goldGramsLabel;

  /// No description provided for @goldPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Gold price per gram (today)'**
  String get goldPriceLabel;

  /// No description provided for @silverGramsLabel.
  ///
  /// In en, this message translates to:
  /// **'Silver (grams)'**
  String get silverGramsLabel;

  /// No description provided for @silverPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Silver price per gram (today)'**
  String get silverPriceLabel;

  /// No description provided for @otherAssetsHeader.
  ///
  /// In en, this message translates to:
  /// **'Other assets & liabilities'**
  String get otherAssetsHeader;

  /// No description provided for @cashSavingsLabel.
  ///
  /// In en, this message translates to:
  /// **'Cash & savings'**
  String get cashSavingsLabel;

  /// No description provided for @receivablesLabel.
  ///
  /// In en, this message translates to:
  /// **'Receivables owed to you'**
  String get receivablesLabel;

  /// No description provided for @businessInventoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Business inventory value'**
  String get businessInventoryLabel;

  /// No description provided for @liabilitiesLabel.
  ///
  /// In en, this message translates to:
  /// **'Liabilities (debts due now)'**
  String get liabilitiesLabel;

  /// No description provided for @netWealthLabel.
  ///
  /// In en, this message translates to:
  /// **'Net wealth'**
  String get netWealthLabel;

  /// No description provided for @zakatDueLabel.
  ///
  /// In en, this message translates to:
  /// **'Zakat due (2.5%)'**
  String get zakatDueLabel;

  /// No description provided for @nisabPromptMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter a gold or silver price to see the nisab threshold.'**
  String get nisabPromptMessage;

  /// No description provided for @nisabThresholdMessage.
  ///
  /// In en, this message translates to:
  /// **'Nisab threshold: {threshold} — {met}.'**
  String nisabThresholdMessage(String threshold, String met);

  /// No description provided for @nisabMetLabel.
  ///
  /// In en, this message translates to:
  /// **'met'**
  String get nisabMetLabel;

  /// No description provided for @nisabNotMetLabel.
  ///
  /// In en, this message translates to:
  /// **'not yet met'**
  String get nisabNotMetLabel;

  /// No description provided for @zakatSummarySemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Net wealth {netWealth}. {nisabLabel} Zakat due: {zakatDue}.'**
  String zakatSummarySemanticLabel(
      String netWealth, String nisabLabel, String zakatDue);

  /// No description provided for @previousMonthLabel.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get previousMonthLabel;

  /// No description provided for @nextMonthLabel.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get nextMonthLabel;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageTamil.
  ///
  /// In en, this message translates to:
  /// **'தமிழ்'**
  String get languageTamil;

  /// No description provided for @languageSinhala.
  ///
  /// In en, this message translates to:
  /// **'සිංහල'**
  String get languageSinhala;

  /// No description provided for @languagePickerSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get languagePickerSemanticLabel;

  /// No description provided for @switchLanguageHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to switch the app\'s language to this'**
  String get switchLanguageHint;

  /// No description provided for @themeToggleSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeToggleSemanticLabel;

  /// No description provided for @themeToggleHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to switch between dark, light, and system theme'**
  String get themeToggleHint;

  /// No description provided for @pilgrimageLabel.
  ///
  /// In en, this message translates to:
  /// **'Hajj & Umrah'**
  String get pilgrimageLabel;

  /// No description provided for @pilgrimageMoreRowHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to open the Hajj and Umrah tracker'**
  String get pilgrimageMoreRowHint;

  /// No description provided for @profilePickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a pilgrim'**
  String get profilePickerTitle;

  /// No description provided for @profilePickerEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'No profiles yet. Add one to begin tracking.'**
  String get profilePickerEmptyMessage;

  /// No description provided for @addProfileLabel.
  ///
  /// In en, this message translates to:
  /// **'Add pilgrim'**
  String get addProfileLabel;

  /// No description provided for @addProfileHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to add a new pilgrim profile'**
  String get addProfileHint;

  /// No description provided for @profileNameFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get profileNameFieldLabel;

  /// No description provided for @profileNameFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Enter a name for this profile'**
  String get profileNameFieldHint;

  /// No description provided for @experienceLevelLabel.
  ///
  /// In en, this message translates to:
  /// **'Experience level'**
  String get experienceLevelLabel;

  /// No description provided for @beginnerLabel.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get beginnerLabel;

  /// No description provided for @experiencedLabel.
  ///
  /// In en, this message translates to:
  /// **'Experienced'**
  String get experiencedLabel;

  /// No description provided for @createProfileButtonLabel.
  ///
  /// In en, this message translates to:
  /// **'Create profile'**
  String get createProfileButtonLabel;

  /// No description provided for @createProfileButtonHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to save this profile'**
  String get createProfileButtonHint;

  /// No description provided for @selectProfileHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to continue as {name}'**
  String selectProfileHint(String name);

  /// No description provided for @sessionSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Start a session'**
  String get sessionSetupTitle;

  /// No description provided for @pilgrimageTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get pilgrimageTypeLabel;

  /// No description provided for @umrahLabel.
  ///
  /// In en, this message translates to:
  /// **'Umrah'**
  String get umrahLabel;

  /// No description provided for @hajjLabel.
  ///
  /// In en, this message translates to:
  /// **'Hajj'**
  String get hajjLabel;

  /// No description provided for @genderLabel.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get genderLabel;

  /// No description provided for @maleLabel.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get maleLabel;

  /// No description provided for @femaleLabel.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get femaleLabel;

  /// No description provided for @startSessionButtonLabel.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get startSessionButtonLabel;

  /// No description provided for @startSessionButtonHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to begin a new session'**
  String get startSessionButtonHint;

  /// No description provided for @resumeSessionMessage.
  ///
  /// In en, this message translates to:
  /// **'You have an unfinished session in progress.'**
  String get resumeSessionMessage;

  /// No description provided for @resumeSessionButtonLabel.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resumeSessionButtonLabel;

  /// No description provided for @resumeSessionButtonHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to continue your unfinished session'**
  String get resumeSessionButtonHint;

  /// No description provided for @tawafScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Tawaf'**
  String get tawafScreenTitle;

  /// No description provided for @tawafCounterSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Tawaf circuit'**
  String get tawafCounterSemanticLabel;

  /// No description provided for @tawafIncrementHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to count one circuit'**
  String get tawafIncrementHint;

  /// No description provided for @circuitProgressLabel.
  ///
  /// In en, this message translates to:
  /// **'Circuit {count} of 7'**
  String circuitProgressLabel(int count);

  /// No description provided for @tawafCompleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Tawaf complete.'**
  String get tawafCompleteMessage;

  /// No description provided for @continueToSaiButtonLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue to Sa\'i'**
  String get continueToSaiButtonLabel;

  /// No description provided for @continueToSaiButtonHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to move on to Sa\'i'**
  String get continueToSaiButtonHint;

  /// No description provided for @idtibaTitle.
  ///
  /// In en, this message translates to:
  /// **'Idtiba'**
  String get idtibaTitle;

  /// No description provided for @idtibaExplanation.
  ///
  /// In en, this message translates to:
  /// **'Men keep the right shoulder uncovered throughout Tawaf, re-covering it once the 7th circuit is complete.'**
  String get idtibaExplanation;

  /// No description provided for @idtibaBadgeLabel.
  ///
  /// In en, this message translates to:
  /// **'Idtiba: shoulder bare'**
  String get idtibaBadgeLabel;

  /// No description provided for @ramalTitle.
  ///
  /// In en, this message translates to:
  /// **'Ramal'**
  String get ramalTitle;

  /// No description provided for @ramalExplanation.
  ///
  /// In en, this message translates to:
  /// **'Men walk briskly with short steps for the first three circuits, then return to a normal pace from the fourth circuit onward.'**
  String get ramalExplanation;

  /// No description provided for @ramalBadgeLabel.
  ///
  /// In en, this message translates to:
  /// **'Ramal: brisk pace'**
  String get ramalBadgeLabel;

  /// No description provided for @saiScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Sa\'i'**
  String get saiScreenTitle;

  /// No description provided for @saiCounterSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Sa\'i round'**
  String get saiCounterSemanticLabel;

  /// No description provided for @saiIncrementHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to count one round'**
  String get saiIncrementHint;

  /// No description provided for @roundProgressLabel.
  ///
  /// In en, this message translates to:
  /// **'Round {count} of 7'**
  String roundProgressLabel(int count);

  /// No description provided for @saiDirectionSafaToMarwah.
  ///
  /// In en, this message translates to:
  /// **'Safa to Marwah'**
  String get saiDirectionSafaToMarwah;

  /// No description provided for @saiDirectionMarwahToSafa.
  ///
  /// In en, this message translates to:
  /// **'Marwah to Safa'**
  String get saiDirectionMarwahToSafa;

  /// No description provided for @saiDirectionExplanation.
  ///
  /// In en, this message translates to:
  /// **'Sa\'i is walking seven times between the hills of Safa and Marwah, alternating direction each round.'**
  String get saiDirectionExplanation;

  /// No description provided for @completeSessionButtonLabel.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get completeSessionButtonLabel;

  /// No description provided for @completeSessionButtonHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to finish this session'**
  String get completeSessionButtonHint;

  /// No description provided for @completionScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Alhamdulillah'**
  String get completionScreenTitle;

  /// No description provided for @completionMessage.
  ///
  /// In en, this message translates to:
  /// **'May Allah accept your {type}.'**
  String completionMessage(String type);

  /// No description provided for @completionUmrahCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Umrah completed: {count}'**
  String completionUmrahCountLabel(int count);

  /// No description provided for @completionHajjCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Hajj completed: {count}'**
  String completionHajjCountLabel(int count);

  /// No description provided for @doneButtonLabel.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneButtonLabel;

  /// No description provided for @doneButtonHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to return'**
  String get doneButtonHint;

  /// No description provided for @ofSevenSuffix.
  ///
  /// In en, this message translates to:
  /// **'of 7'**
  String get ofSevenSuffix;

  /// No description provided for @selectOptionHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to select'**
  String get selectOptionHint;

  /// No description provided for @umrahGuideLabel.
  ///
  /// In en, this message translates to:
  /// **'Umrah Guide'**
  String get umrahGuideLabel;

  /// No description provided for @umrahGuideMoreRowHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to open the Umrah guide'**
  String get umrahGuideMoreRowHint;

  /// No description provided for @hajjGuideLabel.
  ///
  /// In en, this message translates to:
  /// **'Hajj Guide'**
  String get hajjGuideLabel;

  /// No description provided for @hajjGuideMoreRowHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to open the Hajj guide'**
  String get hajjGuideMoreRowHint;

  /// No description provided for @scholarConfirmationNotice.
  ///
  /// In en, this message translates to:
  /// **'Confirm all ritual details with your scholar or Hajj group.'**
  String get scholarConfirmationNotice;

  /// No description provided for @guideTextNotLoadedMessage.
  ///
  /// In en, this message translates to:
  /// **'Guide text not yet loaded from a verified source'**
  String get guideTextNotLoadedMessage;

  /// No description provided for @guideBodyEnglishOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Full description available in English only for now'**
  String get guideBodyEnglishOnlyNote;

  /// No description provided for @umrahStep1Title.
  ///
  /// In en, this message translates to:
  /// **'1. Ghusl and ihram'**
  String get umrahStep1Title;

  /// No description provided for @umrahStep2Title.
  ///
  /// In en, this message translates to:
  /// **'2. Niyyah (intention)'**
  String get umrahStep2Title;

  /// No description provided for @umrahStep3Title.
  ///
  /// In en, this message translates to:
  /// **'3. Talbiyah'**
  String get umrahStep3Title;

  /// No description provided for @umrahStep4Title.
  ///
  /// In en, this message translates to:
  /// **'4. Tawaf (seven circuits)'**
  String get umrahStep4Title;

  /// No description provided for @umrahStep5Title.
  ///
  /// In en, this message translates to:
  /// **'5. Prayer at Maqam Ibrahim'**
  String get umrahStep5Title;

  /// No description provided for @umrahStep6Title.
  ///
  /// In en, this message translates to:
  /// **'6. Zamzam water'**
  String get umrahStep6Title;

  /// No description provided for @umrahStep7Title.
  ///
  /// In en, this message translates to:
  /// **'7. Sa\'i (seven passages)'**
  String get umrahStep7Title;

  /// No description provided for @umrahStep8Title.
  ///
  /// In en, this message translates to:
  /// **'8. Halq or taqsir'**
  String get umrahStep8Title;

  /// No description provided for @guideStepLabel.
  ///
  /// In en, this message translates to:
  /// **'Step {number}'**
  String guideStepLabel(int number);

  /// No description provided for @guideDayLabel.
  ///
  /// In en, this message translates to:
  /// **'Day {number}'**
  String guideDayLabel(int number);

  /// No description provided for @talbiyahSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Talbiyah'**
  String get talbiyahSectionTitle;

  /// No description provided for @guideReferenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get guideReferenceLabel;

  /// No description provided for @rabbanaSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Suggested supplication — Qur\'an 2:201'**
  String get rabbanaSectionTitle;

  /// No description provided for @womenTawafNote.
  ///
  /// In en, this message translates to:
  /// **'Women walk at a normal pace throughout Tawaf, with both shoulders covered — Idtiba and Ramal do not apply to them.'**
  String get womenTawafNote;

  /// No description provided for @tawafDuaSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Dua to recite'**
  String get tawafDuaSectionTitle;

  /// No description provided for @saiDuaSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Dhikr to recite'**
  String get saiDuaSectionTitle;

  /// No description provided for @reciteCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Recite ×{count}'**
  String reciteCountLabel(int count);

  /// No description provided for @todaysPrayersLabel.
  ///
  /// In en, this message translates to:
  /// **'Today\'s prayers'**
  String get todaysPrayersLabel;

  /// No description provided for @assalamuAlaikumGreeting.
  ///
  /// In en, this message translates to:
  /// **'Assalamu Alaikum'**
  String get assalamuAlaikumGreeting;

  /// No description provided for @dayStreakBadgeLabel.
  ///
  /// In en, this message translates to:
  /// **'{days} DAY STREAK'**
  String dayStreakBadgeLabel(int days);

  /// No description provided for @goalsProgressLabel.
  ///
  /// In en, this message translates to:
  /// **'{completed}/{total} goals · {percent}%'**
  String goalsProgressLabel(int completed, int total, int percent);

  /// No description provided for @suhoorLabel.
  ///
  /// In en, this message translates to:
  /// **'Suhoor'**
  String get suhoorLabel;

  /// No description provided for @iftarLabel.
  ///
  /// In en, this message translates to:
  /// **'Iftar'**
  String get iftarLabel;

  /// No description provided for @ayahOfTheDayTitle.
  ///
  /// In en, this message translates to:
  /// **'Ayah of the Day'**
  String get ayahOfTheDayTitle;

  /// No description provided for @copyLabel.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copyLabel;

  /// No description provided for @copiedConfirmationLabel.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedConfirmationLabel;

  /// No description provided for @fullQuranCtaLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Quran'**
  String get fullQuranCtaLabel;

  /// No description provided for @dailyGoalsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Spiritual Goals'**
  String get dailyGoalsSectionTitle;

  /// No description provided for @noPrayerStreakMessage.
  ///
  /// In en, this message translates to:
  /// **'No current prayer streak'**
  String get noPrayerStreakMessage;

  /// No description provided for @prayerStreakLabel.
  ///
  /// In en, this message translates to:
  /// **'Prayer streak: {count}d'**
  String prayerStreakLabel(int count);

  /// No description provided for @fastingTodayLabel.
  ///
  /// In en, this message translates to:
  /// **'Fasting today'**
  String get fastingTodayLabel;

  /// No description provided for @markFastingHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to mark today as fasted'**
  String get markFastingHint;

  /// No description provided for @unmarkFastingHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to unmark today as fasted'**
  String get unmarkFastingHint;

  /// No description provided for @noFastingStreakMessage.
  ///
  /// In en, this message translates to:
  /// **'No current fasting streak'**
  String get noFastingStreakMessage;

  /// No description provided for @fastingStreakLabel.
  ///
  /// In en, this message translates to:
  /// **'Fasting streak: {count}d'**
  String fastingStreakLabel(int count);

  /// No description provided for @markPrayerDoneHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to mark {label} done'**
  String markPrayerDoneHint(String label);

  /// No description provided for @unmarkPrayerHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to unmark {label}'**
  String unmarkPrayerHint(String label);

  /// No description provided for @locationSetViaGpsLabel.
  ///
  /// In en, this message translates to:
  /// **'Location: current (GPS)'**
  String get locationSetViaGpsLabel;

  /// No description provided for @locationSetLabel.
  ///
  /// In en, this message translates to:
  /// **'Location set'**
  String get locationSetLabel;

  /// No description provided for @changeLocationSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'Change location'**
  String get changeLocationSemanticLabel;

  /// No description provided for @changeLocationHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to change how your location is set'**
  String get changeLocationHint;

  /// No description provided for @changeLabel.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get changeLabel;

  /// No description provided for @enterManuallyLabel.
  ///
  /// In en, this message translates to:
  /// **'Enter manually (advanced)'**
  String get enterManuallyLabel;

  /// No description provided for @hideManualEntryLabel.
  ///
  /// In en, this message translates to:
  /// **'Hide manual entry'**
  String get hideManualEntryLabel;

  /// No description provided for @turnOffNotificationHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to turn off'**
  String get turnOffNotificationHint;

  /// No description provided for @turnOnNotificationHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to turn on'**
  String get turnOnNotificationHint;

  /// No description provided for @setLocationOnPrayerTabMessage.
  ///
  /// In en, this message translates to:
  /// **'Set your location on the Prayer Times tab to see today\'s schedule here.'**
  String get setLocationOnPrayerTabMessage;

  /// No description provided for @religiousContentNoteHeader.
  ///
  /// In en, this message translates to:
  /// **'A note on religious content'**
  String get religiousContentNoteHeader;

  /// No description provided for @religiousContentNoteBody.
  ///
  /// In en, this message translates to:
  /// **'Qur\'an text is sourced from the Tanzil Project, and Azkar text from Hisn al-Muslim. Both are checked against those sources and remain under ongoing scholarly review. If you notice anything that needs correction, please contact us via Support noor.'**
  String get religiousContentNoteBody;

  /// No description provided for @religiousContentQuietNote.
  ///
  /// In en, this message translates to:
  /// **'This content is sourced and checked carefully, and is under continuing scholarly review. Found something that needs correcting? Please let us know.'**
  String get religiousContentQuietNote;

  /// No description provided for @themeMushaf.
  ///
  /// In en, this message translates to:
  /// **'Mushaf'**
  String get themeMushaf;

  /// No description provided for @themeEmeraldNight.
  ///
  /// In en, this message translates to:
  /// **'Emerald Night'**
  String get themeEmeraldNight;

  /// No description provided for @progressCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer progress'**
  String get progressCardTitle;

  /// No description provided for @progressHelpButton.
  ///
  /// In en, this message translates to:
  /// **'How is this calculated?'**
  String get progressHelpButton;

  /// No description provided for @progressHelpHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to open an explanation'**
  String get progressHelpHint;

  /// No description provided for @progressHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'How your progress is worked out'**
  String get progressHelpTitle;

  /// No description provided for @progressHelpBody.
  ///
  /// In en, this message translates to:
  /// **'The percentage is the prayers you ticked in the last 7 days divided by the prayers possible in those days (5 per day). If you only started recently, only the days since your first tick count, so a new install does not start at 0%.'**
  String get progressHelpBody;

  /// No description provided for @progressHelpStreak.
  ///
  /// In en, this message translates to:
  /// **'A streak is the number of days in a row with all five prayers ticked. Today does not break your streak while it is still in progress. Best streak is your longest run ever.'**
  String get progressHelpStreak;

  /// No description provided for @progressHelpPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Everything here is worked out on your phone from your own ticks. Nothing is sent anywhere.'**
  String get progressHelpPrivacy;

  /// No description provided for @progressHelpClose.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get progressHelpClose;

  /// No description provided for @progressPercentCaption.
  ///
  /// In en, this message translates to:
  /// **'of prayers kept, last 7 days'**
  String get progressPercentCaption;

  /// No description provided for @progressCurrentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current streak (days)'**
  String get progressCurrentStreak;

  /// No description provided for @progressBestStreak.
  ///
  /// In en, this message translates to:
  /// **'Best streak (days)'**
  String get progressBestStreak;

  /// No description provided for @progressPrayersKept.
  ///
  /// In en, this message translates to:
  /// **'Prayers kept this week'**
  String get progressPrayersKept;

  /// No description provided for @progressMsgStart.
  ///
  /// In en, this message translates to:
  /// **'Tick a prayer on Home to see your progress grow.'**
  String get progressMsgStart;

  /// No description provided for @progressMsgKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going, every prayer counts.'**
  String get progressMsgKeepGoing;

  /// No description provided for @progressMsgAlmost.
  ///
  /// In en, this message translates to:
  /// **'Almost there, you are doing well today.'**
  String get progressMsgAlmost;

  /// No description provided for @progressMsgPerfect.
  ///
  /// In en, this message translates to:
  /// **'All five prayers today. May Allah accept them.'**
  String get progressMsgPerfect;

  /// No description provided for @progressMsgStreak.
  ///
  /// In en, this message translates to:
  /// **'{count} days in a row. Keep it going.'**
  String progressMsgStreak(int count);

  /// No description provided for @progressTodaySemantics.
  ///
  /// In en, this message translates to:
  /// **'{count} of 5 prayers done today'**
  String progressTodaySemantics(int count);

  /// No description provided for @progressPercentSemantics.
  ///
  /// In en, this message translates to:
  /// **'{percent} percent of prayers kept in the last 7 days'**
  String progressPercentSemantics(int percent);

  /// No description provided for @progressBarSemantics.
  ///
  /// In en, this message translates to:
  /// **'{day}: {count} of 5 prayers'**
  String progressBarSemantics(String day, int count);

  /// No description provided for @trackerPreviousDay.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get trackerPreviousDay;

  /// No description provided for @trackerNextDay.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get trackerNextDay;

  /// No description provided for @trackerViewProgress.
  ///
  /// In en, this message translates to:
  /// **'View your progress'**
  String get trackerViewProgress;

  /// No description provided for @settingsThemeLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsThemeLabel;

  /// No description provided for @settingsQuranTextSize.
  ///
  /// In en, this message translates to:
  /// **'Quran text size'**
  String get settingsQuranTextSize;

  /// No description provided for @zakatNisabBasisLabel.
  ///
  /// In en, this message translates to:
  /// **'Nisab based on'**
  String get zakatNisabBasisLabel;

  /// No description provided for @zakatNisabBasisLowest.
  ///
  /// In en, this message translates to:
  /// **'Lower of the two'**
  String get zakatNisabBasisLowest;

  /// No description provided for @zakatNisabBasisGold.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get zakatNisabBasisGold;

  /// No description provided for @zakatNisabBasisSilver.
  ///
  /// In en, this message translates to:
  /// **'Silver'**
  String get zakatNisabBasisSilver;

  /// No description provided for @zakatMissingPriceNote.
  ///
  /// In en, this message translates to:
  /// **'Heads-up: enter the price per gram for the gold or silver you added, or it counts as 0.'**
  String get zakatMissingPriceNote;

  /// No description provided for @zakatRulesNote.
  ///
  /// In en, this message translates to:
  /// **'Zakat is due on wealth held for one full lunar year (hawl). Under debts, enter only what you must pay now. Scholars differ on which nisab to use and on adding gold and silver together, so please confirm with your local scholar (ACJU: +94 117 490 490).'**
  String get zakatRulesNote;

  /// No description provided for @settingsRichVisuals.
  ///
  /// In en, this message translates to:
  /// **'Rich visuals'**
  String get settingsRichVisuals;

  /// No description provided for @settingsRichVisualsHint.
  ///
  /// In en, this message translates to:
  /// **'Dark and gold colours, glow and animations. Off = plain and fast.'**
  String get settingsRichVisualsHint;

  /// No description provided for @settingsHijriOffset.
  ///
  /// In en, this message translates to:
  /// **'Hijri offset'**
  String get settingsHijriOffset;

  /// No description provided for @settingsHijriDecrease.
  ///
  /// In en, this message translates to:
  /// **'Decrease Hijri offset'**
  String get settingsHijriDecrease;

  /// No description provided for @settingsHijriIncrease.
  ///
  /// In en, this message translates to:
  /// **'Increase Hijri offset'**
  String get settingsHijriIncrease;

  /// No description provided for @themeNebula.
  ///
  /// In en, this message translates to:
  /// **'Nebula'**
  String get themeNebula;

  /// No description provided for @themeDawn.
  ///
  /// In en, this message translates to:
  /// **'Dawn'**
  String get themeDawn;

  /// No description provided for @themeFollowSystem.
  ///
  /// In en, this message translates to:
  /// **'Follow system'**
  String get themeFollowSystem;

  /// No description provided for @quickSilentMode.
  ///
  /// In en, this message translates to:
  /// **'Silent Mode'**
  String get quickSilentMode;

  /// No description provided for @supportHomeMessage.
  ///
  /// In en, this message translates to:
  /// **'noor stays free for everyone. If it helps you, consider supporting its upkeep.'**
  String get supportHomeMessage;

  /// No description provided for @supportHomeSemantics.
  ///
  /// In en, this message translates to:
  /// **'noor stays free for everyone. If it helps you, consider supporting its upkeep. Opens Support screen.'**
  String get supportHomeSemantics;

  /// No description provided for @supportHomeDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss support message'**
  String get supportHomeDismiss;

  /// No description provided for @loadingPrayerTimes.
  ///
  /// In en, this message translates to:
  /// **'Loading prayer times'**
  String get loadingPrayerTimes;

  /// No description provided for @loadingGeneric.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loadingGeneric;

  /// No description provided for @exactAlarmTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow exact prayer alarms'**
  String get exactAlarmTitle;

  /// No description provided for @exactAlarmBody.
  ///
  /// In en, this message translates to:
  /// **'So the adhan sounds at the exact prayer time, allow \"Alarms & reminders\" for noor on the next screen.'**
  String get exactAlarmBody;

  /// No description provided for @commonNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get commonNotNow;

  /// No description provided for @exactAlarmOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get exactAlarmOpenSettings;

  /// No description provided for @onboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// No description provided for @onboardingNotNowLocation.
  ///
  /// In en, this message translates to:
  /// **'Not now — I\'ll enable location in Settings'**
  String get onboardingNotNowLocation;

  /// No description provided for @azkarNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matching duas found.'**
  String get azkarNoMatches;

  /// No description provided for @nudgeSupportNoor.
  ///
  /// In en, this message translates to:
  /// **'Support noor'**
  String get nudgeSupportNoor;

  /// No description provided for @downloadedAudioTitle.
  ///
  /// In en, this message translates to:
  /// **'Downloaded Audio'**
  String get downloadedAudioTitle;

  /// No description provided for @downloadedAudioChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking...'**
  String get downloadedAudioChecking;

  /// No description provided for @downloadedAudioDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete downloaded audio'**
  String get downloadedAudioDelete;

  /// No description provided for @downloadedAudioDeleting.
  ///
  /// In en, this message translates to:
  /// **'Deleting...'**
  String get downloadedAudioDeleting;

  /// No description provided for @downloadedAudioDeleteHint.
  ///
  /// In en, this message translates to:
  /// **'Frees the storage used by downloaded surah recitations — bundled audio is unaffected'**
  String get downloadedAudioDeleteHint;

  /// No description provided for @currentTimeSemantics.
  ///
  /// In en, this message translates to:
  /// **'Current time {time}'**
  String currentTimeSemantics(String time);

  /// No description provided for @downloadedAudioSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 downloaded surah} other{{count} downloaded surahs}} — {size} of storage'**
  String downloadedAudioSummary(int count, String size);

  /// No description provided for @privacyStatement.
  ///
  /// In en, this message translates to:
  /// **'No ads, no tracking. Your data stays on your phone.'**
  String get privacyStatement;

  /// No description provided for @helpFaqLabel.
  ///
  /// In en, this message translates to:
  /// **'Help & FAQ'**
  String get helpFaqLabel;

  /// No description provided for @helpFaqHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap for answers to common questions'**
  String get helpFaqHint;

  /// No description provided for @privacyPolicyLabel.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicyLabel;

  /// No description provided for @privacyPolicyHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to read the privacy policy'**
  String get privacyPolicyHint;

  /// No description provided for @licencesLabel.
  ///
  /// In en, this message translates to:
  /// **'Open source licences'**
  String get licencesLabel;

  /// No description provided for @licencesHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to view third-party licences'**
  String get licencesHint;

  /// No description provided for @helpQ1.
  ///
  /// In en, this message translates to:
  /// **'Does noor need the internet?'**
  String get helpQ1;

  /// No description provided for @helpA1.
  ///
  /// In en, this message translates to:
  /// **'No. Everything works offline. The only exception is optional Quran audio downloads, which start only when you tap a download icon.'**
  String get helpA1;

  /// No description provided for @helpQ2.
  ///
  /// In en, this message translates to:
  /// **'Where does my data go?'**
  String get helpQ2;

  /// No description provided for @helpA2.
  ///
  /// In en, this message translates to:
  /// **'Nowhere. Your ticked prayers, bookmarks, settings and location stay on your phone in an encrypted database. There are no ads and no tracking.'**
  String get helpA2;

  /// No description provided for @helpQ3.
  ///
  /// In en, this message translates to:
  /// **'Why did the adhan not sound?'**
  String get helpQ3;

  /// No description provided for @helpA3.
  ///
  /// In en, this message translates to:
  /// **'Check that notifications are allowed for noor, that \"Alarms & reminders\" is allowed, that battery optimisation is off for noor, and that the phone is not in Do Not Disturb. Settings has a test button for the adhan.'**
  String get helpA3;

  /// No description provided for @helpQ4.
  ///
  /// In en, this message translates to:
  /// **'How are prayer times calculated?'**
  String get helpQ4;

  /// No description provided for @helpA4.
  ///
  /// In en, this message translates to:
  /// **'On your phone, from your location, using the calculation method and madhab chosen in Settings. You can change them there at any time.'**
  String get helpA4;

  /// No description provided for @helpQ5.
  ///
  /// In en, this message translates to:
  /// **'Why does noor ask for location?'**
  String get helpQ5;

  /// No description provided for @helpA5.
  ///
  /// In en, this message translates to:
  /// **'Only to work out prayer times for where you are. It is used on your phone and never sent anywhere. If location is off, noor uses a default location and tells you so.'**
  String get helpA5;

  /// No description provided for @helpQ6.
  ///
  /// In en, this message translates to:
  /// **'How do I back up my data?'**
  String get helpQ6;

  /// No description provided for @helpA6.
  ///
  /// In en, this message translates to:
  /// **'Open Settings, then Backup & Restore. It creates an encrypted file that you keep. Only you know the passphrase, so keep it safe.'**
  String get helpA6;

  /// No description provided for @helpQ7.
  ///
  /// In en, this message translates to:
  /// **'How is the progress percentage worked out?'**
  String get helpQ7;

  /// No description provided for @helpA7.
  ///
  /// In en, this message translates to:
  /// **'It is the prayers you ticked in the last 7 days divided by the prayers possible (5 per day), counting only days since your first tick. Tap the ? on the progress card for details.'**
  String get helpA7;

  /// No description provided for @helpQ8.
  ///
  /// In en, this message translates to:
  /// **'How do I change the theme?'**
  String get helpQ8;

  /// No description provided for @helpA8.
  ///
  /// In en, this message translates to:
  /// **'Open Settings, then Display, and choose Nebula, Dawn, Mushaf or Emerald Night, or follow the system setting.'**
  String get helpA8;

  /// No description provided for @helpQ9.
  ///
  /// In en, this message translates to:
  /// **'How do I report a problem?'**
  String get helpQ9;

  /// No description provided for @helpA9.
  ///
  /// In en, this message translates to:
  /// **'Open Settings, then Send Feedback. Describe what happened and what you expected.'**
  String get helpA9;

  /// No description provided for @aboutVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String aboutVersion(String version);

  /// No description provided for @prayerNotYetDueHint.
  ///
  /// In en, this message translates to:
  /// **'Not yet due today'**
  String get prayerNotYetDueHint;

  /// No description provided for @qiblaFigure8Hint.
  ///
  /// In en, this message translates to:
  /// **'Move your phone in a figure 8 to calibrate the compass.'**
  String get qiblaFigure8Hint;

  /// No description provided for @qiblaStaticArrowMessage.
  ///
  /// In en, this message translates to:
  /// **'No compass sensor was found on this phone. The arrow shows the Qibla direction measured from north: face north, then turn toward the arrow.'**
  String get qiblaStaticArrowMessage;

  /// No description provided for @qiblaApproxLocationMessage.
  ///
  /// In en, this message translates to:
  /// **'Using an approximate location. Allow location for an exact direction.'**
  String get qiblaApproxLocationMessage;

  /// No description provided for @qiblaAllowLocation.
  ///
  /// In en, this message translates to:
  /// **'Allow location'**
  String get qiblaAllowLocation;

  /// No description provided for @qiblaDistanceToKaaba.
  ///
  /// In en, this message translates to:
  /// **'{km} km to the Kaaba'**
  String qiblaDistanceToKaaba(int km);

  /// No description provided for @qiblaDegreesFromNorth.
  ///
  /// In en, this message translates to:
  /// **'{degrees}° from north'**
  String qiblaDegreesFromNorth(int degrees);

  /// No description provided for @qiblaNeedleSemantics.
  ///
  /// In en, this message translates to:
  /// **'Qibla arrow pointing {degrees} degrees from the top of the phone'**
  String qiblaNeedleSemantics(int degrees);

  /// No description provided for @welcomeLanguageLabel.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get welcomeLanguageLabel;

  /// No description provided for @welcomeLanguageHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to set the app language'**
  String get welcomeLanguageHint;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to noor'**
  String get welcomeTitle;

  /// No description provided for @welcomeIntro.
  ///
  /// In en, this message translates to:
  /// **'One tap sets everything up. You will only be asked once.'**
  String get welcomeIntro;

  /// No description provided for @welcomeReasonLocation.
  ///
  /// In en, this message translates to:
  /// **'Location: to work out prayer times for where you are. It never leaves your phone.'**
  String get welcomeReasonLocation;

  /// No description provided for @welcomeReasonNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications: so the adhan and reminders can alert you.'**
  String get welcomeReasonNotifications;

  /// No description provided for @welcomeReasonAlarms.
  ///
  /// In en, this message translates to:
  /// **'Alarms & reminders: so the adhan sounds on the exact minute (only if your phone asks).'**
  String get welcomeReasonAlarms;

  /// No description provided for @welcomeButton.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get welcomeButton;

  /// No description provided for @welcomeWorking.
  ///
  /// In en, this message translates to:
  /// **'Setting things up...'**
  String get welcomeWorking;

  /// No description provided for @settingsAllowLocation.
  ///
  /// In en, this message translates to:
  /// **'Allow location'**
  String get settingsAllowLocation;

  /// No description provided for @settingsAllowLocationHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to allow location for exact prayer times'**
  String get settingsAllowLocationHint;

  /// No description provided for @settingsLocationAllowedCaption.
  ///
  /// In en, this message translates to:
  /// **'Location is on. Prayer times use your current position.'**
  String get settingsLocationAllowedCaption;

  /// No description provided for @settingsLocationOffCaption.
  ///
  /// In en, this message translates to:
  /// **'Location is off, so prayer times use your last known place. Allow it for exact times.'**
  String get settingsLocationOffCaption;

  /// No description provided for @progressWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get progressWeek;

  /// No description provided for @progressMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get progressMonth;

  /// No description provided for @progressPrevMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get progressPrevMonth;

  /// No description provided for @progressNextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get progressNextMonth;

  /// No description provided for @progressTapForDay.
  ///
  /// In en, this message translates to:
  /// **'Double tap to see this day\'s prayers'**
  String get progressTapForDay;

  /// No description provided for @progressTapRingHint.
  ///
  /// In en, this message translates to:
  /// **'Double tap to see today\'s prayers'**
  String get progressTapRingHint;

  /// No description provided for @progressDayEditHint.
  ///
  /// In en, this message translates to:
  /// **'Prayers can be ticked on Home for today and the last two days.'**
  String get progressDayEditHint;

  /// No description provided for @progressDayDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get progressDayDone;

  /// No description provided for @progressDayNotDone.
  ///
  /// In en, this message translates to:
  /// **'Not ticked'**
  String get progressDayNotDone;

  /// No description provided for @progressGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly goal'**
  String get progressGoalTitle;

  /// No description provided for @progressGoalReached.
  ///
  /// In en, this message translates to:
  /// **'Goal reached. Well done.'**
  String get progressGoalReached;

  /// No description provided for @progressGoalEdit.
  ///
  /// In en, this message translates to:
  /// **'Change weekly goal'**
  String get progressGoalEdit;

  /// No description provided for @progressGoalSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly goal'**
  String get progressGoalSheetTitle;

  /// No description provided for @progressGoalSheetBody.
  ///
  /// In en, this message translates to:
  /// **'Choose how many of the 35 prayers in a week you are aiming for.'**
  String get progressGoalSheetBody;

  /// No description provided for @progressGoalSheetDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get progressGoalSheetDone;

  /// No description provided for @progressGoalDecrease.
  ///
  /// In en, this message translates to:
  /// **'Lower the goal'**
  String get progressGoalDecrease;

  /// No description provided for @progressGoalIncrease.
  ///
  /// In en, this message translates to:
  /// **'Raise the goal'**
  String get progressGoalIncrease;

  /// No description provided for @progressBadgesTitle.
  ///
  /// In en, this message translates to:
  /// **'Badges'**
  String get progressBadgesTitle;

  /// No description provided for @progressMilestone3.
  ///
  /// In en, this message translates to:
  /// **'3 days in a row. A good start, keep going.'**
  String get progressMilestone3;

  /// No description provided for @progressMilestone7.
  ///
  /// In en, this message translates to:
  /// **'A whole week with all five prayers. Well done.'**
  String get progressMilestone7;

  /// No description provided for @progressMilestone30.
  ///
  /// In en, this message translates to:
  /// **'30 days in a row. This is a real habit now.'**
  String get progressMilestone30;

  /// No description provided for @progressMilestone100.
  ///
  /// In en, this message translates to:
  /// **'100 days in a row. What a journey.'**
  String get progressMilestone100;

  /// No description provided for @settingsYourName.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get settingsYourName;

  /// No description provided for @settingsAddName.
  ///
  /// In en, this message translates to:
  /// **'Add your name'**
  String get settingsAddName;

  /// No description provided for @settingsNameExplain.
  ///
  /// In en, this message translates to:
  /// **'Shown in your greeting on Home. Kept on this device only.'**
  String get settingsNameExplain;

  /// No description provided for @settingsNameFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get settingsNameFieldHint;

  /// No description provided for @settingsRemoveName.
  ///
  /// In en, this message translates to:
  /// **'Remove name'**
  String get settingsRemoveName;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @progressDayTitle.
  ///
  /// In en, this message translates to:
  /// **'{date}'**
  String progressDayTitle(String date);

  /// No description provided for @progressDaySummary.
  ///
  /// In en, this message translates to:
  /// **'{count} of 5 prayers'**
  String progressDaySummary(int count);

  /// No description provided for @progressBarTapSemantics.
  ///
  /// In en, this message translates to:
  /// **'{day}: {count} of 5 prayers'**
  String progressBarTapSemantics(String day, int count);

  /// No description provided for @progressGoalLine.
  ///
  /// In en, this message translates to:
  /// **'{done} of {goal} prayers this week'**
  String progressGoalLine(int done, int goal);

  /// No description provided for @progressGoalValue.
  ///
  /// In en, this message translates to:
  /// **'{goal} prayers a week'**
  String progressGoalValue(int goal);

  /// No description provided for @progressBadgeLabel.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String progressBadgeLabel(int days);

  /// No description provided for @progressBadgeEarned.
  ///
  /// In en, this message translates to:
  /// **'{days} day streak badge, earned'**
  String progressBadgeEarned(int days);

  /// No description provided for @progressBadgeLocked.
  ///
  /// In en, this message translates to:
  /// **'{days} day streak badge, not earned yet'**
  String progressBadgeLocked(int days);

  /// No description provided for @progressStreakSemantics.
  ///
  /// In en, this message translates to:
  /// **'Current streak {days} days'**
  String progressStreakSemantics(int days);

  /// No description provided for @progressNextBadge.
  ///
  /// In en, this message translates to:
  /// **'Next badge at {days} days'**
  String progressNextBadge(int days);

  /// No description provided for @nextPrayerInLabel.
  ///
  /// In en, this message translates to:
  /// **'Next prayer in'**
  String get nextPrayerInLabel;

  /// No description provided for @offLabel.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get offLabel;

  /// No description provided for @couldNotOpenPlayStore.
  ///
  /// In en, this message translates to:
  /// **'Could not open the Play Store.'**
  String get couldNotOpenPlayStore;

  /// No description provided for @checkForUpdateLabel.
  ///
  /// In en, this message translates to:
  /// **'Check for update'**
  String get checkForUpdateLabel;

  /// No description provided for @advancedTimingLabel.
  ///
  /// In en, this message translates to:
  /// **'Advanced timing'**
  String get advancedTimingLabel;

  /// No description provided for @privacyPolicyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicyTitle;

  /// No description provided for @backupAndRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup & Restore'**
  String get backupAndRestoreTitle;

  /// No description provided for @yourNameOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Your name (kept on this device only)'**
  String get yourNameOnDevice;

  /// No description provided for @progressTitle.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressTitle;

  /// No description provided for @fullQuranTitle.
  ///
  /// In en, this message translates to:
  /// **'The Full Quran'**
  String get fullQuranTitle;

  /// No description provided for @downloadFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Download failed. Please try again.'**
  String get downloadFailedRetry;

  /// No description provided for @sendFeedbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Send Feedback'**
  String get sendFeedbackTitle;

  /// No description provided for @couldNotOpenApp.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open {appName} — is it installed?'**
  String couldNotOpenApp(String appName);

  /// No description provided for @preAdhanReminderLabel.
  ///
  /// In en, this message translates to:
  /// **'Pre-adhan reminder'**
  String get preAdhanReminderLabel;

  /// No description provided for @preAdhanReminderMinutesBefore.
  ///
  /// In en, this message translates to:
  /// **'{m} minutes before'**
  String preAdhanReminderMinutesBefore(int m);

  /// No description provided for @backupPassphraseTitleChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose a backup passphrase'**
  String get backupPassphraseTitleChoose;

  /// No description provided for @backupPassphraseTitleEnter.
  ///
  /// In en, this message translates to:
  /// **'Enter the backup passphrase'**
  String get backupPassphraseTitleEnter;

  /// No description provided for @backupPassphraseHint.
  ///
  /// In en, this message translates to:
  /// **'You\'ll need this to restore the backup later — noor doesn\'t store it anywhere, so if it\'s lost, the backup can\'t be recovered.'**
  String get backupPassphraseHint;

  /// No description provided for @backupPassphraseLabel.
  ///
  /// In en, this message translates to:
  /// **'Passphrase'**
  String get backupPassphraseLabel;

  /// No description provided for @backupPassphraseConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm passphrase'**
  String get backupPassphraseConfirmLabel;

  /// No description provided for @backupPassphraseTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 6 characters.'**
  String get backupPassphraseTooShort;

  /// No description provided for @backupPassphraseMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passphrases don\'t match.'**
  String get backupPassphraseMismatch;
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
      <String>['en', 'si', 'ta'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'si':
      return AppLocalizationsSi();
    case 'ta':
      return AppLocalizationsTa();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
