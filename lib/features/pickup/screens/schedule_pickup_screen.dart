import 'package:flutter/material.dart';

import '../widgets/scrap_category_card.dart';
import '../widgets/date_chip.dart';
import '../widgets/time_slot_chip.dart';
import '../services/pickup_service.dart';
import 'track_pickup_screen.dart';

class SchedulePickupScreen extends StatefulWidget {
  const SchedulePickupScreen({super.key});

  @override
  State<SchedulePickupScreen> createState() => _SchedulePickupScreenState();
}

class _SchedulePickupScreenState extends State<SchedulePickupScreen> {
  final PickupService _pickupService = PickupService();

  String selectedCategory = 'Paper';
  int weight = 5;
  int selectedDateIndex = 0;
  int selectedSlotIndex = 1;
  bool loading = false;

  final categories = [
    ('Paper', Icons.description),
    ('Plastic', Icons.local_drink),
    ('Metal', Icons.settings),
    ('E-Waste', Icons.laptop),
  ];

  final dates = [
    ('Mon', '18'),
    ('Tue', '19'),
    ('Wed', '20'),
    ('Thu', '21'),
    ('Fri', '22'),
  ];

  final slots = [
    '9 AM - 11 AM',
    '11 AM - 1 PM',
    '1 PM - 3 PM',
  ];

  double get estimatedPrice => weight * 15.0;

//  Future<void> submit() async {
//   try {
//     setState(() => loading = true);

//     final payload = {
//       "address": "123 Green St, Eco City",
//       "city": "Mumbai",
//       "location": {
//         "coordinates": [72.8777, 19.0760], // lng, lat
//       },
//       "scheduleDate": DateTime.now().toUtc().toIso8601String(),
//       "items": [
//         {
//           "type": "Paper",
//           "estimatedWeight": 1,
//         }
//       ]
//   };


//     await _pickupService.schedulePickup(payload);

//     if (!mounted) return;

//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text('✅ Pickup scheduled successfully'),
//         backgroundColor: Colors.green,
//       ),
//     );

//     Navigator.pop(context);
//   } catch (e) {
//     if (!mounted) return;

//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text('❌ Failed to schedule pickup'),
//         backgroundColor: Colors.red,
//       ),
//     );
//   } finally {
//     if (mounted) setState(() => loading = false);
//   }
// }


Future<void> submit() async {
  try {
    setState(() => loading = true);

    final payload = {
      "address": "123 Green St, Eco City",
      "city": "Mumbai",
      "location": {
        "coordinates": [72.8777, 19.0760],
      },
      "scheduleDate": DateTime.now().toUtc().toIso8601String(),
      "items": [
        {
          "type": selectedCategory,
          "estimatedWeight": weight,
        }
      ]
    };

    final response = await _pickupService.schedulePickup(payload);
    final pickupId = response['data']['pickup_id']; // ✅ FIXED

    // console.log("post request",response);
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => TrackPickupScreen(pickupId: pickupId),
      ),
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('❌ Failed to schedule pickup'),
        backgroundColor: Colors.red,
      ),
    );
  } finally {
    if (mounted) setState(() => loading = false);
  }
}






  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Schedule Pickup'),
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(height: 1, color: Colors.grey.shade300),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: loading ? null : submit,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            minimumSize: const Size.fromHeight(50),
          ),
          child: loading
              ? const CircularProgressIndicator(color: Colors.white)
              : const Text(
                  'Schedule Pickup',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select Scrap Category',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Row(
              children: categories.map((c) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ScrapCategoryCard(
                    title: c.$1,
                    icon: c.$2,
                    isSelected: selectedCategory == c.$1,
                    onTap: () {
                      setState(() => selectedCategory = c.$1);
                    },
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            const Text(
              'Approx. Weight (kg)',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    if (weight > 1) setState(() => weight--);
                  },
                  icon: const Icon(Icons.remove),
                ),
                Text(
                  '$weight',
                  style: const TextStyle(fontSize: 20),
                ),
                IconButton(
                  onPressed: () {
                    setState(() => weight++);
                    
                  },
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Select Pickup Slot',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 90,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: dates.length,
                itemBuilder: (_, i) {
                  return DateChip(
                    day: dates[i].$1,
                    date: dates[i].$2,
                    selected: selectedDateIndex == i,
                    onTap: () {
                      setState(() => selectedDateIndex = i);
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: slots.length,
                itemBuilder: (_, i) {
                  return TimeSlotChip(
                    label: slots[i],
                    selected: selectedSlotIndex == i,
                    onTap: () {
                      setState(() => selectedSlotIndex = i);
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Estimated Price: ₹${estimatedPrice.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
