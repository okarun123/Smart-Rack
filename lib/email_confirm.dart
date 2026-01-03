import 'package:flutter/material.dart';
import 'dart:async';
import 'signup.dart'; // Ensure this points to your actual Login Screen file

class EmailVerificationScreen extends StatefulWidget {
  final String email;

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

  // --- LOGIC: VERIFY CODE ---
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

    // 2. SIMULATE API CALL (Wait 2 seconds)
    // In a real app, you would verify against Firebase/Database here
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;
    setState(() => _isLoading = false);

    // 3. SHOW SUCCESS MODAL (Instead of SnackBar)
    _showSuccessModal();
  }

  // --- LOGIC: SHOW SUCCESS MODAL & REDIRECT ---
  void _showSuccessModal() {
    showDialog(
      context: context,
      barrierDismissible: false, // User cannot click outside to close
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Shrink to fit content
              children: [
                // Green Checkmark Circle
                Container(
                  width: 80,
                  height: 80,
                  decoration: const BoxDecoration(
                    color: Color(0xFF22C55E), // Success Green
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: Colors.white, size: 40),
                ),
                const SizedBox(height: 24),
                
                // Title
                const Text(
                  "Account Verified!",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E2339),
                  ),
                ),
                const SizedBox(height: 12),
                
                // Subtitle
                const Text(
                  "Redirecting to login...",
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF5A6175),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    // 4. AUTO NAVIGATION AFTER DELAY
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      
      // Close the dialog first
      Navigator.pop(context); 
      
      // Navigate to Login Screen (Remove all back history)
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const CreateAccountScreen()), 
        (route) => false,
      );
    });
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
      backgroundColor: const Color(0xFFF8F9FB), 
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
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1E2339)),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "Enter the 6-digit code sent to\n${widget.email}",
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 14, color: Color(0xFF5A6175), height: 1.5),
                    ),
                    const SizedBox(height: 32),

                    // Input Field
                    TextField(
                      controller: _codeController,
                      keyboardType: TextInputType.number,
                      maxLength: 6,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24, 
                        fontWeight: FontWeight.bold, 
                        letterSpacing: 8, 
                        color: Color(0xFF1E2339)
                      ),
                      decoration: InputDecoration(
                        counterText: "", 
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

                    // Verify Button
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

                    // Resend Code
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