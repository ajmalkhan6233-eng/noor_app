// Bismillahir Rahmanir Raheem — watermark: ALLAH
//
// Presentation only dispatches and reads state — GPS calls and prayer
// math stay out of the widget tree. Calculation settings are read
// once from Settings on load; change them there, not here.

import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/location/location_service.dart';
import '../../../settings/data/settings_repository.dart';
import '../../data/coordinate_bounds.dart';
import '../../data/sri_lanka_district.dart';
import '../../data/prayer_notification_coordinator.dart';
import '../../data/prayer_repository.dart';
import 'notification_horizon_scheduler.dart';
import 'prayer_state.dart';
import '../../../../core/location/last_known_location.dart';

class PrayerCubit extends Cubit<PrayerState> {
  PrayerCubit({
    PrayerRepository? repository,
    LocationService? locationService,
    SettingsRepository? settingsRepository,
    PrayerNotificationCoordinator? notificationCoordinator,
    DateTime Function()? clock,
    LastKnownLocationStore? lastKnownLocation,
  }) : _lastKnown = lastKnownLocation ?? const LastKnownLocationStore(),
        _clock = clock ?? DateTime.now,
       _repository = repository ?? const PrayerRepository(),
       _locationService = locationService ?? const LocationService(),
       _settingsRepository = settingsRepository ?? SettingsRepository(),
       _notificationCoordinator = notificationCoordinator ?? PrayerNotificationCoordinator(),
       super(PrayerState(date: (clock ?? DateTime.now)()));

  final PrayerRepository _repository;
  final LocationService _locationService;
  final SettingsRepository _settingsRepository;
  final PrayerNotificationCoordinator _notificationCoordinator;
  final DateTime Function() _clock;
  final LastKnownLocationStore _lastKnown;
  Future<void> _horizon = Future<void>.value();

  /// `state.date` is set once at construction; without this the cubit
  /// keeps showing (and scheduling from) the launch day after midnight.
  /// Returns true when the day had changed and times were recalculated.
  bool refreshIfDayChanged() {
    final now = _clock();
    final d = state.date;
    if (d.year == now.year && d.month == now.month && d.day == now.day) return false;
    emit(state.copyWith(date: now, locationError: state.locationError));
    _recalculate();
    return true;
  }

  /// Re-reads every setting from the DB and re-resolves location —
  /// called on first load (HomeDashboard mount) and every time the
  /// Settings screen closes, since Settings is the only place location
  /// is ever changed now and doesn't share this cubit. If a district
  /// is selected in settings, use its coordinates (no GPS needed);
  /// otherwise fall back to GPS as before.
  Future<void> loadSettings() async {
    final appSettings = await _settingsRepository.load();
    emit(
      state.copyWith(
        settings: appSettings.prayerSettings,
        notifications: appSettings.notifications,
        iqamathOffsets: appSettings.iqamathOffsets,
        silentMode: appSettings.silentMode,
        preReminderEnabled: appSettings.preReminderEnabled,
        preReminderMinutes: appSettings.preReminderMinutes,
        adhanReciter: appSettings.adhanReciter,
      ),
    );
    // If a district is selected, use its coordinates (no GPS needed).
    final district = findSriLankaDistrict(appSettings.selectedDistrict);
    if (district != null) {
      emit(
        state.copyWith(
          latitude: district.latitude,
          longitude: district.longitude,
          usingGps: false,
          isResolvingLocation: false,
          locationError: null,
        ),
      );
      _recalculate();
      return;
    }
    await _autoFetchLocation();
  }

  /// Called when the app returns to the foreground: if prayer times are
  /// running on a fallback location, try again, so enabling location in
  /// the phone's settings is picked up without any button.
  Future<void> retryLocationIfFallback() async {
    if (state.usingGps || state.isResolvingLocation) return;
    await _resolveLocation(forceFresh: false);
  }

  /// Explicit tap — forces a fresh reading, bypassing the auto cache.
  Future<void> useGps() => _resolveLocation(forceFresh: true);

  /// On first open: cached fix if known, else a bounded GPS attempt
  /// that never hangs — the Colombo fallback below covers the rest.
  Future<void> _autoFetchLocation() => _resolveLocation(forceFresh: false);

  /// GPS resolution. When GPS genuinely fails or permission is denied,
  /// falls back to Colombo's coordinates rather than leaving the screen
  /// blank — [gpsFailedFallbackMessage] tells the user why and invites
  /// them to check permissions.
  Future<void> _resolveLocation({required bool forceFresh}) async {
    emit(state.copyWith(isResolvingLocation: true, locationError: null));
    final coordinates = forceFresh
        ? await _locationService.getCurrentCoordinates()
        : await _locationService.autoFetchCoordinates();
    if (coordinates == null) {
      // Quiet fallback, no error text: the last real fix if there ever
      // was one, otherwise Colombo. Settings keeps an "Allow location"
      // button, and resuming the app retries (retryLocationIfFallback).
      final last = await _lastKnown.load();
      emit(
        state.copyWith(
          latitude: last?.latitude ?? colomboFallbackLatitude,
          longitude: last?.longitude ?? colomboFallbackLongitude,
          usingGps: false,
          isResolvingLocation: false,
          locationError: null,
        ),
      );
      _recalculate();
      return;
    }
    emit(
      state.copyWith(
        latitude: coordinates.latitude,
        longitude: coordinates.longitude,
        usingGps: true,
        isResolvingLocation: false,
        locationError: null,
      ),
    );
    _recalculate();
  }

  /// Fully sufficient on its own — no GPS permission ever required.
  void setManualLocation(double latitude, double longitude) {
    if (!isValidCoordinate(latitude, longitude)) {
      emit(state.copyWith(locationError: invalidCoordinateMessage));
      return;
    }
    emit(
      state.copyWith(
        latitude: latitude,
        longitude: longitude,
        usingGps: false,
        locationError: null,
      ),
    );
    _recalculate();
  }

  void _recalculate() {
    if (!state.hasCoordinates) return;
    final coordinates = Coordinates(
      latitude: state.latitude!,
      longitude: state.longitude!,
    );
    final result = _repository.calculate(
      coordinates: coordinates,
      date: state.date,
      settings: state.settings,
    );
    // locationError passed through explicitly: copyWith resets it to
    // null when omitted (by design, so a fresh resolve attempt clears
    // a stale error), but that would otherwise wipe out the Colombo-
    // fallback message the moment this recalculates the result right
    // after setting it.
    emit(state.copyWith(result: result, locationError: state.locationError));
    // Fire-and-forget, but queued: overlapping runs used to interleave,
    // so an older run could re-schedule a prayer the person had just
    // switched off. Each run now waits for the previous one.
    final snapshot = state;
    _horizon = _horizon
        .then((_) => scheduleNotificationHorizon(
              repository: _repository,
              notificationCoordinator: _notificationCoordinator,
              state: snapshot,
              coordinates: coordinates,
            ))
        .catchError((Object _) {});
    unawaited(_horizon);
  }
}
