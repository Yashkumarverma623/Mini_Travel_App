enum TripStatus { booked, cancelled, completed }

extension TripStatusExtension on TripStatus {
  String get label {
    switch (this) {
      case TripStatus.booked:
        return 'Booked';
      case TripStatus.cancelled:
        return 'Cancelled';
      case TripStatus.completed:
        return 'Completed';
    }
  }

  static TripStatus fromString(String value) {
    switch (value.toLowerCase()) {
      case 'booked':
        return TripStatus.booked;
      case 'cancelled':
        return TripStatus.cancelled;
      case 'completed':
        return TripStatus.completed;
      default:
        return TripStatus.booked;
    }
  }
}

class Trip {
  final int id;
  final String title;
  final String date;
  TripStatus status;
  final String pickup;
  final String drop;

  Trip({
    required this.id,
    required this.title,
    required this.date,
    required this.status,
    required this.pickup,
    required this.drop,
  });

  factory Trip.fromJson(Map<String, dynamic> json) {
    return Trip(
      id: json['id'],
      title: json['title'],
      date: json['date'],
      status: TripStatusExtension.fromString(json['status']),
      pickup: json['pickup'],
      drop: json['drop'],
    );
  }

  Trip copyWith({TripStatus? status}) {
    return Trip(
      id: id,
      title: title,
      date: date,
      status: status ?? this.status,
      pickup: pickup,
      drop: drop,
    );
  }
}
