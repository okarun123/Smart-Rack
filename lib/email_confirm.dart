import 'package:flutter/material.dart';
import 'dart:async';
import 'home.dart'; // Import your Home/Dashboard screen
// Import your Login screen if you prefer to go there instead

class EmailVerificationScreen extends StatefulWidget {
  final String email; // Pass the email for context (optional)

  const EmailVerificationScreen({super.key, this.email = "your email"});

  @override
  State<EmailVerificationScreen> createState() => _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  final TextEditingController _codeController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  // --- LOGIC: VERIFY CODE (DATABASE READY) ---
  Future<void> _verifyCode() async {
    String code = _codeController.text.trim();

    // 1. Validation
    if (code.length != 6 || int.tryParse(code) == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a valid 6-digit code."), backgroundColor: Colors.red),
      );
      return;
    }

    setState(() => _isLoading = true);

    // 2. TODO: REAL BACKEND - Verify code with Firebase/API
    /*
    try {
      await Auth().verifyEmailCode(widget.email, code);
    } catch (e) {
      // Handle error
    }
    */

    // 3. SIMULATION (Wait 2 seconds)
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;
    setState(() => _isLoading = false);

    // 4. Success -> Navigate to Home or Login
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Email Verified Successfully!"), backgroundColor: Colors.green),
    );

    // Navigate to Home Screen (remove all previous routes to prevent back button issues)
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()), 
      (route) => false,
    );
  }

  // --- LOGIC: RESEND CODE ---
  Future<void> _resendCode() async {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Sending new code...")));
    await Future.delayed(const Duration(seconds: 1));
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("New code sent! Check your inbox.")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB), // Light grey background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // --- WHITE CARD CONTAINER ---
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    )
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      "Verify Email",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E2339),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Enter the 6-digit code sent to your email",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF5A6175),
                      ),
                    ),
                    const SizedBox(height: 32),

                    // --- INPUT FIELD ---
                    TextField(
                      controller: _codeController,
                      keyboardType: TextInputType.number,
                      maxLength: 6,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24, 
                        fontWeight: FontWeight.bold, 
                        letterSpacing: 8, // Spaces out the numbers like the design
                        color: Color(0xFF1E2339)
                      ),
                      decoration: InputDecoration(
                        counterText: "", // Hides the "0/6" counter
                        hintText: "123456",
                        hintStyle: TextStyle(fontSize: 24, letterSpacing: 8, color: Colors.grey.shade300),
                        contentPadding: const EdgeInsets.symmetric(vertical: 16),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.black87),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Color(0xFF2962FF), width: 2),
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // --- VERIFY BUTTON ---
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _verifyCode,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2962FF),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          elevation: 5,
                          shadowColor: const Color(0xFF2962FF).withOpacity(0.4),
                        ),
                        child: _isLoading 
                          ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                          : const Text("VERIFY ACCOUNT", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // --- RESEND CODE ---
                    GestureDetector(
                      onTap: _resendCode,
                      child: const Text(
                        "Resend Code",
                        style: TextStyle(
                          color: Color(0xFF1E2339),
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}