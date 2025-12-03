/// Represents a water reading entry for display in the dashboard
///
/// This entity contains the essential information for displaying
/// water tank readings in the recent activity section.
class WaterReading {
  /// The time when the reading was taken
  final String time;

  /// The quantity of water (e.g., "1000L")
  final String quantity;

  /// The type or name of the reading (e.g., "Tank 1")
  final String type;

  /// Creates a water reading instance
  ///
  /// Parameters:
  /// - [time]: The time string for the reading
  /// - [quantity]: The quantity string with units
  /// - [type]: The type or identifier of the reading
  WaterReading({
    required this.time,
    required this.quantity,
    required this.type,
  });

  /// Creates a WaterReading from a JSON map
  ///
  /// Parameters:
  /// - [json]: The JSON map containing reading data
  ///
  /// Returns a new WaterReading instance
  factory WaterReading.fromJson(Map<String, dynamic> json) {
    return WaterReading(
      time: json['time']?.toString() ?? '',
      quantity: json['quantity']?.toString() ?? '',
      type: json['type']?.toString() ?? '',
    );
  }

  /// Converts the reading to a JSON map
  ///
  /// Returns a Map containing all reading properties
  Map<String, dynamic> toJson() {
    return {
      'time': time,
      'quantity': quantity,
      'type': type,
    };
  }
}

