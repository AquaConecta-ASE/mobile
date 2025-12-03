/// Formats a percentage value for display in the dashboard
///
/// This function takes a raw percentage value and formats it
/// for consistent display across the dashboard UI.
///
/// Examples:
/// - 0.0 -> "0%"
/// - 45.5 -> "45.5%"
/// - 100.0 -> "100%"
/// - 33.333 -> "33.3%"
///
/// Parameters:
/// - percentage: The percentage value to format (0-100 range)
///
/// Returns a formatted string with the percentage symbol
String formatDashboardPercentage(double percentage) {
  // Handle edge cases
  if (percentage.isNaN || percentage.isInfinite) {
    return "0%";
  }

  // Round to 1 decimal place if needed
  if (percentage % 1 == 0) {
    // Whole number, no decimal needed
    return "${percentage.toInt()}%";
  } else {
    // Has decimal, show 1 decimal place
    return "${percentage.toStringAsFixed(1)}%";
  }
}

/// Formats a percentage value for display in reports or detailed views
///
/// Similar to formatDashboardPercentage but may include additional formatting
/// options for different contexts.
///
/// Parameters:
/// - percentage: The percentage value to format (0-100 range)
///
/// Returns a formatted string with the percentage symbol
String formatReportPercentage(double percentage) {
  if (percentage.isNaN || percentage.isInfinite) {
    return "0.0%";
  }

  return "${percentage.toStringAsFixed(1)}%";
}

