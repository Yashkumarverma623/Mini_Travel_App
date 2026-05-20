# Trips & Bookings — Flutter App

A mini Flutter app built for the developer test. Implements 3 screens with form validation, state management, and live UI updates.

---

## Features

### Screen 1 — Login
- Email format validation via `RegExp`
- Password minimum 6 characters
- Loading state on button during navigation
- Fade-in entrance animation

### Screen 2 — Home (Trips List)
- Displays all trips from mock JSON data
- Each card shows: Title, Date, Status badge, Pickup → Drop route
- Real-time search bar (case-insensitive `contains` filter on title)
- Clear button on search field
- Empty state when no results found

### Screen 3 — Trip Details
- All trip fields displayed in structured cards
- Route visualization (Pickup → Drop)
- "Change Status" dropdown — only shows valid transitions:
  - Booked → Completed
  - Booked → Cancelled
  - (Completed / Cancelled trips show no change option)
- "Apply Change" button is disabled unless a different status is selected
- Updates state instantly via `ChangeNotifier`
- Shows a SnackBar confirmation, then auto-navigates back to Home

---

## State Management

Uses `provider` package with `ChangeNotifier` (`TripsProvider`):
- Holds the source-of-truth trip list
- Exposes `filteredTrips` based on search query
- `updateTripStatus(id, newStatus)` mutates in-place and calls `notifyListeners()`

---

## Project Structure

```
lib/
├── main.dart
├── models/
│   └── trip.dart           # Trip model + TripStatus enum
├── providers/
│   └── trips_provider.dart # ChangeNotifier with trips state
├── screens/
│   ├── login_screen.dart
│   ├── home_screen.dart
│   └── trip_details_screen.dart
└── widgets/
    └── status_badge.dart   # Reusable colored status chip
```

---

## Setup & Run

```bash
flutter pub get
flutter run
```

To build APK:
```bash
flutter build apk --release
```

APK will be at: `build/app/outputs/flutter-apk/app-release.apk`

---

## Design Notes

- Dark theme with `#0D1117` background (GitHub-style dark)
- Accent: `#1DB954` green for primary actions and active states
- Status colors: Blue (Booked), Green (Completed), Red (Cancelled)
- Smooth page transitions: fade on login → home, slide on home → details
- No external UI packages pure Flutter Material widgets
