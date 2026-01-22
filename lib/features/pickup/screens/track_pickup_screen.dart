import 'dart:async';
import 'package:flutter/material.dart';
import '../services/pickup_service.dart';
import 'rate_pickup_screen.dart';

class TrackPickupScreen extends StatefulWidget {
  final String pickupId;

  const TrackPickupScreen({
    super.key,
    required this.pickupId,
  });

  @override
  State<TrackPickupScreen> createState() => _TrackPickupScreenState();
}

class _TrackPickupScreenState extends State<TrackPickupScreen> {
  final PickupService _service = PickupService();
  Timer? _timer;

  String status = 'Pending';

  @override
  void initState() {
    super.initState();
    fetchStatus();

    /// poll every 10 seconds
    _timer = Timer.periodic(
      const Duration(seconds: 10),
      (_) => fetchStatus(),
    );
  }

  Future<void> fetchStatus() async {
    final response = await _service.getPickupById(widget.pickupId);
    final pickup = response['data'];

    if (!mounted) return;

    setState(() {
      status = pickup['status'];
    });

    /// AUTO OPEN FEEDBACK SCREEN
    if (status == 'Completed') {
      _timer?.cancel();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => RatePickupScreen(
            pickupId: widget.pickupId,
            agentName: "Alex Morgan",
          ),
        ),
      );
    }
  }

  bool get confirmed =>
      ['Pending', 'Assigned', 'Accepted', 'EnRoute', 'InProgress', 'Completed']
          .contains(status);

  bool get onTheWay =>
      ['EnRoute', 'InProgress', 'Completed'].contains(status);

  bool get arriving =>
      ['InProgress', 'Completed'].contains(status);

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Track Your Pickup'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Stack(
        children: [
          /// MAP PLACEHOLDER
          Container(
            height: 350,
            color: Colors.grey.shade300,
            child: const Center(child: Text("Map View")),
          ),

          /// BOTTOM CARD
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 4,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(height: 16),

                  const Text(
                    'Pickup Status',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    status,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// JOURNEY STEPS
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _JourneyStep(
                        icon: Icons.check_circle,
                        label: 'Confirmed',
                        active: confirmed,
                      ),
                      _JourneyStep(
                        icon: Icons.delivery_dining,
                        label: 'On the Way',
                        active: onTheWay,
                      ),
                      _JourneyStep(
                        icon: Icons.location_on,
                        label: 'Arriving',
                        active: arriving,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _JourneyStep extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;

  const _JourneyStep({
    required this.icon,
    required this.label,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: active ? Colors.green : Colors.grey.shade300,
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            color: active ? Colors.green : Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
