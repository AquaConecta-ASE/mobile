import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_colors.dart';

/// Maps a water quality string to a standardized status
///
/// This function converts various quality strings (acceptable, alert, critical)
/// to a standardized status format for consistent display.
///
/// Parameters:
/// - context: BuildContext for localization
/// - quality: The quality value string from the event
///
/// Returns a standardized status string
String getStatusFromQuality(BuildContext context, String quality) {
  final loc = AppLocalizations.of(context)!;
  final normalizedQuality = quality.trim().toLowerCase();

  if (normalizedQuality == 'acceptable' || normalizedQuality == loc.acceptable.toLowerCase()) {
    return loc.acceptable;
  } else if (normalizedQuality == 'alert' || normalizedQuality == 'warning' || normalizedQuality == loc.alert.toLowerCase()) {
    return loc.alert;
  } else if (normalizedQuality == 'critical' || normalizedQuality == 'danger' || normalizedQuality == loc.critical.toLowerCase()) {
    return loc.critical;
  } else if (normalizedQuality == 'without water' || normalizedQuality == loc.withoutWater.toLowerCase()) {
    return loc.withoutWater;
  }

  // Return original if no match found
  return quality;
}

/// Returns the appropriate color for an event status
///
/// This function maps status strings to their corresponding colors
/// for visual indicators in the UI.
///
/// Parameters:
/// - status: The status string (acceptable, alert, critical, etc.)
///
/// Returns a Color object for the status
Color getEventStatusColor(String status) {
  final normalizedStatus = status.trim().toLowerCase();

  if (normalizedStatus.contains('acceptable') || normalizedStatus.contains('normal')) {
    return AppColors.green;
  } else if (normalizedStatus.contains('alert') || normalizedStatus.contains('warning')) {
    return AppColors.orange;
  } else if (normalizedStatus.contains('critical') || normalizedStatus.contains('danger')) {
    return AppColors.red;
  } else if (normalizedStatus.contains('without water')) {
    return AppColors.mediumGray;
  }

  // Default color
  return AppColors.mediumGray;
}

/// Returns the background color for status badges in reports
///
/// This function provides lighter background colors for status badges
/// to ensure good contrast with text.
///
/// Parameters:
/// - status: The status string
///
/// Returns a Color object for the background
Color getReportStatusBackgroundColor(String status) {
  final normalizedStatus = status.trim().toLowerCase();

  if (normalizedStatus.contains('acceptable') || normalizedStatus.contains('normal')) {
    return AppColors.green.withOpacity(0.1);
  } else if (normalizedStatus.contains('alert') || normalizedStatus.contains('warning')) {
    return AppColors.orange.withOpacity(0.1);
  } else if (normalizedStatus.contains('critical') || normalizedStatus.contains('danger')) {
    return AppColors.red.withOpacity(0.1);
  } else if (normalizedStatus.contains('without water')) {
    return AppColors.mediumGray.withOpacity(0.1);
  }

  return AppColors.mediumGray.withOpacity(0.1);
}

/// Returns the text color for status in reports
///
/// This function provides the appropriate text color for status text
/// to match the visual design system.
///
/// Parameters:
/// - status: The status string
///
/// Returns a Color object for the text
Color getReportStatusTextColor(String status) {
  final normalizedStatus = status.trim().toLowerCase();

  if (normalizedStatus.contains('acceptable') || normalizedStatus.contains('normal')) {
    return AppColors.green;
  } else if (normalizedStatus.contains('alert') || normalizedStatus.contains('warning')) {
    return AppColors.orange;
  } else if (normalizedStatus.contains('critical') || normalizedStatus.contains('danger')) {
    return AppColors.red;
  } else if (normalizedStatus.contains('without water')) {
    return AppColors.mediumGray;
  }

  return AppColors.darkBlue;
}

