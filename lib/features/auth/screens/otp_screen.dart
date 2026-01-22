import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/routes/app_routes.dart';

class OtpScreen extends StatefulWidget {
  final String userId;
  final String mobile;

  const OtpScreen({
    super.key,
    required this.userId,
    required this.mobile,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController otpController = TextEditingController();
  bool isLoading = false;

  Future<void> verifyOtp() async {
  final prefs = await SharedPreferences.getInstance();

  final response = await http.post(
    Uri.parse('https://scrapmanagement.techlanditsolutions.com/auth/verify-otp'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      'userId': widget.userId,
      'otp': otpController.text,
    }),
  );

  debugPrint('⬅️ VERIFY OTP RESPONSE');
  debugPrint('STATUS: ${response.statusCode}');
  debugPrint('BODY: ${response.body}');

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);

    await prefs.setString('token', data['token']);
    await prefs.setString('role', data['role']);
    await prefs.setInt('userId', data['_id']);

    debugPrint('✅ USER SAVED LOCALLY');

    if (!mounted) return;
    Navigator.pushReplacementNamed(context, AppRoutes.home);
  } else {
    debugPrint('❌ OTP VERIFICATION FAILED');
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Verify OTP")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("OTP sent to +91 ${widget.mobile}"),

            const SizedBox(height: 20),

            TextField(
              controller: otpController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: const InputDecoration(
                hintText: "Enter 6 digit OTP",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: isLoading ? null : verifyOtp,
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Verify OTP"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
