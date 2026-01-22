import 'package:flutter/material.dart';
import '../services/feedback_service.dart';

class RatePickupScreen extends StatefulWidget {
  final String pickupId;
  final String agentName;

  const RatePickupScreen({
    super.key,
    required this.pickupId,
    required this.agentName,
  });

  @override
  State<RatePickupScreen> createState() => _RatePickupScreenState();
}

class _RatePickupScreenState extends State<RatePickupScreen> {
  final FeedbackService _service = FeedbackService();
  final TextEditingController _commentCtrl = TextEditingController();

  int rating = 0;
  bool loading = false;

  final List<String> options = [
    "On Time",
    "Polite & Professional",
    "Quick Service",
    "Helpful",
    "Agent was late",
    "Unprofessional",
  ];

  final Set<String> selectedTags = {};

  Future<void> submitFeedback() async {
    if (rating == 0) return;

    try {
      setState(() => loading = true);

      await _service.submitFeedback(
        pickupId: widget.pickupId,
        rating: rating,
        tags: selectedTags.toList(),
        comment: _commentCtrl.text.isEmpty ? null : _commentCtrl.text,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("✅ Thank you for your feedback"),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context); // or go to History/Home
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("❌ Failed to submit feedback"),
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
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text("Rate Your Pickup"),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: rating == 0 || loading ? null : submitFeedback,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            minimumSize: const Size.fromHeight(50),
          ),
          child: loading
              ? const CircularProgressIndicator(color: Colors.white)
              : const Text(
                  "Submit Feedback",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 45,
              backgroundImage: AssetImage("assets/images/agent.png"),
            ),
            const SizedBox(height: 16),

            const Text(
              "Thank you for using our service!",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            Text(
              "Please rate your experience with our agent, ${widget.agentName}",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 8),
            Text(
              "Pickup ID: ${widget.pickupId}",
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            /// STAR RATING
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Text(
                    "How was the pickup agent?",
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return IconButton(
                        icon: Icon(
                          Icons.star,
                          size: 36,
                          color: rating > index
                              ? Colors.orange
                              : Colors.grey.shade300,
                        ),
                        onPressed: () {
                          setState(() => rating = index + 1);
                        },
                      );
                    }),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// TAGS
            const Text(
              "Tell us more (Optional)",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: options.map((tag) {
                final selected = selectedTags.contains(tag);
                return ChoiceChip(
                  label: Text(tag),
                  selected: selected,
                  selectedColor: Colors.green.shade100,
                  onSelected: (_) {
                    setState(() {
                      selected
                          ? selectedTags.remove(tag)
                          : selectedTags.add(tag);
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            /// COMMENT
            const Text(
              "Report an Issue or Add Comments",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _commentCtrl,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Share your experience...",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
