import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';

/// Maps water quality status to an approximate pH value
///
/// This function provides estimated pH values based on water quality:
/// - Acceptable: pH 7.0 (neutral, safe for consumption)
/// - Alert: pH 6.0 (slightly acidic, approaching unsafe levels)
/// - Critical: pH 5.0 (acidic, potentially unsafe)
/// - Without Water: pH 0.0 (no water available)
///
/// Parameters:
/// - context: BuildContext for localization
/// - status: The water quality status string
///
/// Returns an approximate pH value as a double
double getPhFromStatus(BuildContext context, String status) {
  final loc = AppLocalizations.of(context)!;
  final normalizedStatus = status.trim().toLowerCase();

  if (normalizedStatus == loc.acceptable.toLowerCase()) {
    return 7.0; // Neutral pH, safe for consumption
  } else if (normalizedStatus == loc.alert.toLowerCase()) {
    return 6.0; // Slightly acidic
  } else if (normalizedStatus == loc.critical.toLowerCase()) {
    return 5.0; // Acidic, potentially unsafe
  } else if (normalizedStatus == loc.withoutWater.toLowerCase() ||
             normalizedStatus.contains('without water')) {
    return 0.0; // No water
  }

  // Default to neutral if status is unknown
  return 7.0;
}

/// Returns a localized water status string
///
/// This function translates status strings to the appropriate localized version
///
/// Parameters:
/// - context: BuildContext for localization
/// - status: The water quality status string to translate
///
/// Returns the localized status string
String getLocalizedWaterStatus(BuildContext context, String status) {
  final loc = AppLocalizations.of(context)!;
  final normalizedStatus = status.trim().toLowerCase();

  if (normalizedStatus == 'acceptable' || normalizedStatus == loc.acceptable.toLowerCase()) {
    return loc.acceptable;
  } else if (normalizedStatus == 'alert' || normalizedStatus == 'warning' || normalizedStatus == loc.alert.toLowerCase()) {
    return loc.alert;
  } else if (normalizedStatus == 'critical' || normalizedStatus == 'danger' || normalizedStatus == loc.critical.toLowerCase()) {
    return loc.critical;
  } else if (normalizedStatus == 'without water' || normalizedStatus == loc.withoutWater.toLowerCase()) {
    return loc.withoutWater;
  }

  // Return original status if no translation found
  return status;
}

