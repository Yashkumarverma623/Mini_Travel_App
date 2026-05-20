import 'package:flutter/material.dart';
import '../models/trip.dart';

class StatusBadge extends StatelessWidget {
  final TripStatus status;
  final double fontSize;

  const StatusBadge({super.key, required this.status, this.fontSize = 12});

  Color get _color {
    switch (status) {
      case TripStatus.booked:
        return const Color(0xFF3B8BF5);
      case TripStatus.completed:
        return const Color(0xFF1DB954);
      case TripStatus.cancelled:
        return const Color(0xFFFF5555);
    }
  }

  IconData get _icon {
    switch (status) {
      case TripStatus.booked:
        return Icons.schedule_rounded;
      case TripStatus.completed:
        return Icons.check_circle_outline_rounded;
      case TripStatus.cancelled:
        return Icons.cancel_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _color.withOpacity(0.35), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_icon, color: _color, size: fontSize + 1),
          const SizedBox(width: 5),
          Text(
            status.label,
            style: TextStyle(
              color: _color,
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}
