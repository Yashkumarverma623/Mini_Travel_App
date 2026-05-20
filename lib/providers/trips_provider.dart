import 'package:flutter/foundation.dart';
import '../models/trip.dart';

class TripsProvider extends ChangeNotifier {
  final List<Trip> _trips = [
    Trip.fromJson({
      "id": 1,
      "title": "Downtown Seattle to Sea-Tac",
      "date": "2026-01-20",
      "status": "Booked",
      "pickup": "Hotel A",
      "drop": "Sea-Tac"
    }),
    Trip.fromJson({
      "id": 2,
      "title": "Sea-Tac to Downtown Seattle",
      "date": "2026-01-22",
      "status": "Completed",
      "pickup": "Sea-Tac",
      "drop": "Hotel B"
    }),
    Trip.fromJson({
      "id": 3,
      "title": "Private Car: Bellevue to Sea-Tac",
      "date": "2026-01-25",
      "status": "Booked",
      "pickup": "Bellevue",
      "drop": "Sea-Tac"
    }),
  ];

  String _searchQuery = '';

  List<Trip> get allTrips => List.unmodifiable(_trips);

  List<Trip> get filteredTrips {
    if (_searchQuery.isEmpty) return allTrips;
    return _trips
        .where((t) =>
            t.title.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  String get searchQuery => _searchQuery;

  void setSearch(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void updateTripStatus(int id, TripStatus newStatus) {
    final index = _trips.indexWhere((t) => t.id == id);
    if (index != -1) {
      _trips[index] = _trips[index].copyWith(status: newStatus);
      notifyListeners();
    }
  }

  Trip getTripById(int id) {
    return _trips.firstWhere((t) => t.id == id);
  }
}
