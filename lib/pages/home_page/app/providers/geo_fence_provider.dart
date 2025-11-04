import 'dart:math';

import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/domain/entities/geofencing_entity.dart';
import 'package:em_signer_flutter/commons/presenters/providers/location_providers.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

bool isLocationWithinRadius(
  double currentLat,
  double currentLng,
  double fenceLat,
  double fenceLng,
  double radiusKm,
) {
  // Convert radius from kilometers to meters
  final radiusInMeters = radiusKm * 1000;

  // Calculate distance between points using Haversine formula
  var p = pi / 180;
  var a = 0.5 -
      cos((fenceLat - currentLat) * p) / 2 +
      cos(currentLat * p) *
          cos(fenceLat * p) *
          (1 - cos((fenceLng - currentLng) * p)) /
          2;

  // Earth's radius is approximately 6371 km
  final distanceInMeters = 12742000 * asin(sqrt(a));

  return distanceInMeters <= radiusInMeters;
}

class GeoFenceStatusData {
  final GeoFenceStatus status;
  final GeofencingEntity? activeFence; // The fence the user is in, if any

  const GeoFenceStatusData({
    required this.status,
    this.activeFence,
  });

  @override
  String toString() {
    return 'GeoFenceStatusData { status: $status, activeFence: $activeFence }';
  }
}

final geofenceStatusProvider = Provider<GeoFenceStatusData>((ref) {
  final authState = ref.watch(authProvider);
  final geoFences = authState.user?.geofencingDetails ?? [];
  final locationState = ref.watch(locationControllerProvider);
  final currentLocation = ref.watch(currentLocationProvider);
  final isLocationEnabled = authState.user?.isLocationEnabled;

  print('---');
  print('geofenceStatusProvider');
  print('isLocationEnabled: $isLocationEnabled');
  print('geoFences: $geoFences');
  print('currentLocation: $currentLocation');
  print('locationState: $locationState');
  print('---');

  // First check if location is enabled in user settings
  if (isLocationEnabled == false) {
    // If location is not enabled in user settings, follow geofencing flow
    if (geoFences.isEmpty) {
      return const GeoFenceStatusData(
          status: GeoFenceStatus.noGeofenceRequired);
    }
  }

  // If location is enabled in user settings, we need to verify permission
  if (locationState.status == LocationStatus.initial) {
    // Don't show permission dialog yet while initializing
    return const GeoFenceStatusData(status: GeoFenceStatus.initializing);
  }

  // Check if we have the actual position once location is available
  if (locationState.status == LocationStatus.available &&
      currentLocation == null) {
    // We have permission but no position yet - wait a moment
    return const GeoFenceStatusData(status: GeoFenceStatus.initializing);
  }

  // Now check location status
  switch (locationState.status) {
    case LocationStatus.serviceDisabled:
      return geoFences.isNotEmpty
          ? const GeoFenceStatusData(status: GeoFenceStatus.serviceDisabled)
          : const GeoFenceStatusData(status: GeoFenceStatus.noGeofenceRequired);

    case LocationStatus.permissionDenied:
    case LocationStatus.permissionDeniedForever:
      return const GeoFenceStatusData(status: GeoFenceStatus.permissionNeeded);

    case LocationStatus.initial:
      // Already handled above
      return const GeoFenceStatusData(status: GeoFenceStatus.initializing);

    case LocationStatus.available:
      if (currentLocation == null) {
        // Already handled above
        return const GeoFenceStatusData(status: GeoFenceStatus.initializing);
      }

      // If no geofences, we're done
      if (geoFences.isEmpty) {
        return const GeoFenceStatusData(
            status: GeoFenceStatus.noGeofenceRequired);
      }

      // Check if user is within any geofence
      for (final fence in geoFences) {
        if (isLocationWithinRadius(
          currentLocation.latitude,
          currentLocation.longitude,
          fence.latitude,
          fence.longitude,
          fence.radius,
        )) {
          return GeoFenceStatusData(
            status: GeoFenceStatus.withinGeofence,
            activeFence: fence,
          );
        }
      }

      // User is outside all geofences
      return const GeoFenceStatusData(status: GeoFenceStatus.outsideGeofence);
  }
})
  ..registerProvider();
