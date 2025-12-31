import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'terms_and_condtions.dart'; // Make sure this matches your file name exactly

// void main() {
//   runApp(const MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: CreateAccountScreen(),
//   ));
// }

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isChecked = false;
  bool _isPasswordVisible = false;
  bool _isLoading = false;

  // Controllers
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  // Colors
  final Color _backgroundColor = const Color(0xFFF5F5F5);
  final Color _cardColor = Colors.white;
  final Color _textColor = const Color(0xFF1E2339);
  final Color _labelColor = const Color(0xFF5A6175);
  final Color _primaryColor = const Color(0xFF2762EA);

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignup() async {
    if (!_isChecked) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('You must agree to the Terms and Conditions'), backgroundColor: Colors.red),
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      // TODO: BACKEND - Add your Firebase Registration Logic Here
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Frontend Demo: Account Created!'), backgroundColor: Colors.green),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // 1. Get Screen Size
    final size = MediaQuery.of(context).size;
    final double screenWidth = size.width;

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: Center(
        child: SingleChildScrollView(
          // 2. Reduce outer padding to make it fit better on small screens
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05, vertical: 20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),
            child: Container(
              // 3. REDUCED PADDING: Changed from 24.0 to 16.0 to save space
              padding: const EdgeInsets.all(16.0), 
              decoration: BoxDecoration(
                color: _cardColor,
                borderRadius: BorderRadius.circular(24.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        'Create Account',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: _textColor),
                      ),
                    ),
                    const SizedBox(height: 20), 

                    // Names Row
                    Row(
                      children: [
                        Expanded(
                          child: _buildLabelAndField(
                            label: 'FIRST NAME', hint: 'First', controller: _firstNameController,
                            validator: (value) => value!.isEmpty ? 'Required' : null,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildLabelAndField(
                            label: 'LAST NAME', hint: 'Last', controller: _lastNameController,
                            validator: (value) => value!.isEmpty ? 'Required' : null,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12), 

                    // Email
                    _buildLabelAndField(
                      label: 'EMAIL', hint: 'kirby@example.com', controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Please enter your email';
                        if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) return 'Enter a valid email address';
                        return null;
                      },
                    ),
                    const SizedBox(height: 12), 

                    // Password
                    _buildLabelAndField(
                      label: 'PASSWORD', hint: 'Create a strong password', controller: _passwordController,
                      isPassword: true, isVisible: _isPasswordVisible,
                      onVisibilityChanged: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Password is required';
                        if (value.length < 8) return 'Must be at least 8 characters';
                        return null;
                      },
                    ),
                    const SizedBox(height: 12), 

                    // Confirm Password
                    _buildLabelAndField(
                      label: 'CONFIRM PASSWORD', hint: 'Confirm your password', controller: _confirmPasswordController,
                      isPassword: true, isVisible: _isPasswordVisible,
                      onVisibilityChanged: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Please confirm your password';
                        if (value != _passwordController.text) return 'Passwords do not match';
                        return null;
                      },
                    ),
                    const SizedBox(height: 15),

                    // Checkbox & Terms Navigation
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 24, width: 24,
                          child: Checkbox(
                            value: _isChecked, activeColor: _primaryColor,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                            onChanged: (bool? value) => setState(() => _isChecked = value ?? false),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: RichText(
                            text: TextSpan(
                              text: 'I agree to the ',
                              style: TextStyle(color: _labelColor, fontSize: 13), 
                              children: [
                                TextSpan(
                                  text: 'Terms and Conditions!',
                                  style: const TextStyle(
                                    color: Colors.blueAccent, fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.underline, decorationColor: Colors.blueAccent,
                                  ),
                                  // --- UPDATED NAVIGATION LOGIC HERE ---
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const TermsAndConditionsScreen(),
                                        ),
                                      );
                                    },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Create Account Button
                    SizedBox(
                      width: double.infinity, height: 50, 
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _handleSignup,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primaryColor, foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          elevation: 0,
                        ),
                        child: _isLoading
                            ? const CircularProgressIndicator(color: Colors.white)
                            : const Text('CREATE ACCOUNT', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    
                    const SizedBox(height: 15),

                    // SSO Divider
                    Row(
                      children: [
                        Expanded(child: Divider(thickness: 0.5, color: Colors.grey[400])),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text('Or continue with', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                        ),
                        Expanded(child: Divider(thickness: 0.5, color: Colors.grey[400])),
                      ],
                    ),
                    const SizedBox(height: 15),

                    // SSO Buttons (Compact)
                    _buildBigSocialButton("Google", 'assets/google.png', Icons.g_mobiledata, () { debugPrint("Google Sign Up"); }),
                    const SizedBox(height: 10),
                    _buildBigSocialButton("Facebook", 'assets/facebook.png', Icons.facebook, () { debugPrint("Facebook Sign Up"); }),

                    const SizedBox(height: 15),

                    // Login Footer
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Already have an account?', 
                        style: TextStyle(color: _labelColor, 
                        fontSize: 13)),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Log In', style: TextStyle(color: Colors.blueAccent, 
                          fontWeight: FontWeight.bold, 
                          fontSize: 13)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildLabelAndField({
    required String label, required String hint, required TextEditingController controller,
    String? Function(String?)? validator,
    bool isPassword = false, bool isVisible = false,
    VoidCallback? onVisibilityChanged, TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: _labelColor, fontSize: 11, fontWeight: FontWeight.bold)), 
        const SizedBox(height: 6), 
        TextFormField(
          controller: controller, validator: validator,
          obscureText: isPassword ? !isVisible : false,
          keyboardType: keyboardType,
          style: TextStyle(color: _textColor, fontSize: 14), 
          autovalidateMode: AutovalidateMode.onUserInteraction,
          decoration: InputDecoration(
            hintText: hint, hintStyle: TextStyle(color: _labelColor.withOpacity(0.7), fontSize: 14),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12), 
            isDense: true, 
            suffixIcon: isPassword
                ? IconButton(
                    icon: Icon(isVisible ? Icons.visibility : Icons.visibility_off, color: _labelColor, size: 20),
                    onPressed: onVisibilityChanged,
                  )
                : null,
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _labelColor.withOpacity(0.3))),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _primaryColor, width: 2)),
            errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.red, width: 1)),
            focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.red, width: 2)),
            filled: true, fillColor: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildBigSocialButton(String text, String imagePath, IconData fallbackIcon, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity, height: 45, 
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: Colors.grey.shade300),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          backgroundColor: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(imagePath, height: 20, errorBuilder: (ctx, err, stack) => Icon(fallbackIcon, size: 20, color: const Color(0xFF2762EA))),
            const SizedBox(width: 10),
            Text(text, style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 14)),
          ],
        ),
      ),
    );
  }
}