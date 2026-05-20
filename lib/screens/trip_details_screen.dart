import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/trips_provider.dart';
import '../models/trip.dart';
import '../widgets/status_badge.dart';

class TripDetailsScreen extends StatefulWidget {
  final int tripId;

  const TripDetailsScreen({super.key, required this.tripId});

  @override
  State<TripDetailsScreen> createState() => _TripDetailsScreenState();
}

class _TripDetailsScreenState extends State<TripDetailsScreen> {
  TripStatus? _selectedStatus;

  List<TripStatus> _allowedTransitions(TripStatus current) {
    if (current == TripStatus.booked) {
      return [TripStatus.completed, TripStatus.cancelled];
    }
    return [];
  }

  void _applyStatusChange(TripsProvider provider, Trip trip) {
    if (_selectedStatus == null || _selectedStatus == trip.status) return;
    provider.updateTripStatus(trip.id, _selectedStatus!);
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Status updated to ${_selectedStatus!.label}',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF1DB954),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      ),
    );
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) Navigator.of(context).pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TripsProvider>(
      builder: (_, provider, __) {
        final trip = provider.getTripById(widget.tripId);
        final transitions = _allowedTransitions(trip.status);
        _selectedStatus ??= trip.status;

        return Scaffold(
          backgroundColor: const Color(0xFF0D1117),
          body: SafeArea(
            child: Column(
              children: [
                _buildAppBar(context, trip),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeroCard(trip),
                        const SizedBox(height: 16),
                        _buildRouteCard(trip),
                        const SizedBox(height: 16),
                        _buildDetailsCard(trip),
                        if (transitions.isNotEmpty) ...[
                          const SizedBox(height: 16),
                          _buildStatusChangeCard(trip, transitions, provider),
                        ],
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAppBar(BuildContext context, Trip trip) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 12, 16, 4),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Colors.white70, size: 20),
            onPressed: () => Navigator.of(context).pop(),
          ),
          const Expanded(
            child: Text(
              'Trip Details',
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.2,
              ),
            ),
          ),
          StatusBadge(status: trip.status, fontSize: 11),
        ],
      ),
    );
  }

  Widget _buildHeroCard(Trip trip) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF1DB954).withOpacity(0.15),
            const Color(0xFF161B22),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: const Color(0xFF1DB954).withOpacity(0.2), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.flight_takeoff_rounded,
              color: Color(0xFF1DB954), size: 28),
          const SizedBox(height: 14),
          Text(
            trip.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w700,
              height: 1.3,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.calendar_month_outlined,
                  color: Colors.white38, size: 14),
              const SizedBox(width: 6),
              Text(
                _formatDate(trip.date),
                style: const TextStyle(color: Colors.white54, fontSize: 13),
              ),
              const SizedBox(width: 14),
              Container(
                  width: 1, height: 12, color: Colors.white12),
              const SizedBox(width: 14),
              Text(
                'Trip #${trip.id}',
                style: const TextStyle(color: Colors.white38, fontSize: 13),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRouteCard(Trip trip) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF30363D)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'ROUTE',
            style: TextStyle(
              color: Colors.white30,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 16),
          _RouteStop(
            icon: Icons.radio_button_checked_rounded,
            iconColor: const Color(0xFF1DB954),
            label: 'Pickup',
            value: trip.pickup,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Container(
              width: 1.5,
              height: 28,
              color: Colors.white10,
            ),
          ),
          _RouteStop(
            icon: Icons.location_on_rounded,
            iconColor: const Color(0xFFFF5555),
            label: 'Drop-off',
            value: trip.drop,
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsCard(Trip trip) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF30363D)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'BOOKING INFO',
            style: TextStyle(
              color: Colors.white30,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 14),
          _DetailRow(label: 'Trip ID', value: '#${trip.id}'),
          _DetailRow(label: 'Date', value: _formatDate(trip.date)),
          _DetailRow(label: 'Pickup', value: trip.pickup),
          _DetailRow(label: 'Drop-off', value: trip.drop),
          _DetailRow(
            label: 'Status',
            value: trip.status.label,
            valueColor: _statusColor(trip.status),
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChangeCard(
      Trip trip, List<TripStatus> transitions, TripsProvider provider) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF30363D)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'CHANGE STATUS',
            style: TextStyle(
              color: Colors.white30,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<TripStatus>(
            value: _selectedStatus,
            dropdownColor: const Color(0xFF1C2128),
            style: const TextStyle(color: Colors.white),
            icon: const Icon(Icons.expand_more_rounded,
                color: Colors.white38, size: 20),
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFF0D1117),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Color(0xFF30363D)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Color(0xFF30363D)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide:
                    const BorderSide(color: Color(0xFF1DB954), width: 1.5),
              ),
            ),
            items: [
              DropdownMenuItem(
                value: trip.status,
                child: Row(children: [
                  Icon(Icons.do_not_disturb_on_outlined,
                      size: 16, color: Colors.white38),
                  const SizedBox(width: 8),
                  Text('Keep as ${trip.status.label}',
                      style: const TextStyle(color: Colors.white54)),
                ]),
              ),
              ...transitions.map((s) => DropdownMenuItem(
                    value: s,
                    child: Row(children: [
                      Icon(
                        s == TripStatus.completed
                            ? Icons.check_circle_outline_rounded
                            : Icons.cancel_outlined,
                        size: 16,
                        color: _statusColor(s),
                      ),
                      const SizedBox(width: 8),
                      Text('Mark as ${s.label}',
                          style: const TextStyle(color: Colors.white)),
                    ]),
                  )),
            ],
            onChanged: (value) {
              if (value != null) setState(() => _selectedStatus = value);
            },
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: _selectedStatus != null && _selectedStatus != trip.status
                  ? () => _applyStatusChange(provider, trip)
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1DB954),
                foregroundColor: Colors.black,
                disabledBackgroundColor: const Color(0xFF30363D),
                disabledForegroundColor: Colors.white24,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Apply Change',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _statusColor(TripStatus status) {
    switch (status) {
      case TripStatus.booked:
        return const Color(0xFF3B8BF5);
      case TripStatus.completed:
        return const Color(0xFF1DB954);
      case TripStatus.cancelled:
        return const Color(0xFFFF5555);
    }
  }

  String _formatDate(String raw) {
    try {
      final parts = raw.split('-');
      const months = [
        '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      return '${parts[2]} ${months[int.parse(parts[1])]} ${parts[0]}';
    } catch (_) {
      return raw;
    }
  }
}

class _RouteStop extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  const _RouteStop({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 20),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(color: Colors.white30, fontSize: 11)),
            Text(value,
                style: const TextStyle(
                    color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
          ],
        ),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool isLast;

  const _DetailRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 9),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label,
                  style: const TextStyle(color: Colors.white38, fontSize: 13)),
              Text(value,
                  style: TextStyle(
                    color: valueColor ?? Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  )),
            ],
          ),
        ),
        if (!isLast)
          const Divider(color: Color(0xFF21262D), height: 1, thickness: 1),
      ],
    );
  }
}
