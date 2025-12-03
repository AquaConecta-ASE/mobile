import '../entities/event.dart';

/// Returns a map of deviceId -> latest Event for all events
/// This groups events by deviceId and returns the most recent one for each device
/// Since Event doesn't have timestamp, we return the last event in the list for each device
Map<String, Event> getLatestEventsByTank(List<Event> events) {
  final Map<String, Event> latestEvents = {};

  for (final event in events) {
    final deviceId = event.deviceId.toString();

    // Since we don't have timestamps, we'll just keep the last event for each device
    // Assuming events are returned in chronological order from the API
    latestEvents[deviceId] = event;
  }

  return latestEvents;
}

