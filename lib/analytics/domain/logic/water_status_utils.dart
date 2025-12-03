import '../../../l10n/app_localizations.dart';

/// Returns the worst status from a list of water quality statuses
/// Priority order: Critical > Alert > Acceptable
///
/// Parameters:
/// - statuses: List of status strings to compare
/// - loc: Localization object for translated status strings
///
/// Returns the worst status string from the list
String getWorstStatus(List<String> statuses, AppLocalizations loc) {
  if (statuses.isEmpty) return loc.withoutWater;

  // Check for critical statuses first
  for (final status in statuses) {
    if (status.trim().toLowerCase() == loc.critical.toLowerCase()) {
      return loc.critical;
    }
  }

  // Then check for alert/warning statuses
  for (final status in statuses) {
    if (status.trim().toLowerCase() == loc.alert.toLowerCase()) {
      return loc.alert;
    }
  }

  // Finally return acceptable or first status
  for (final status in statuses) {
    if (status.trim().toLowerCase() == loc.acceptable.toLowerCase()) {
      return loc.acceptable;
    }
  }

  return statuses.first;
}

/// Returns the average of a list of doubles, or 0.0 if the list is empty.
double average(List<double> values) {
  if (values.isEmpty) return 0.0;

  double sum = 0.0;
  for (final value in values) {
    sum += value;
  }

  return sum / values.length;
}

