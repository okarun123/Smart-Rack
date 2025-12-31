import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart'; // TODO: BACKEND - Uncomment when setting up Firebase
// import 'package:firebase_auth/firebase_auth.dart'; // TODO: BACKEND - Uncomment for Auth
import 'signup.dart'; 
import 'forgotpass.dart'; 
import 'terms_and_condtions.dart'; // Ensure this matches your actual filename (e.g. terms_and_conditions.dart)
import 'home.dart'; // Import your Home Screen

void main() async {
  // WidgetsFlutterBinding.ensureInitialized(); 
  // TODO: BACKEND - Initialize Firebase here later
  // await Firebase.initializeApp(); 
  runApp(const SmartRackApp());
}

class SmartRackApp extends StatelessWidget {
  const SmartRackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'sans-serif'),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controllers
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Keys and State Variables
  final _formKey = GlobalKey<FormState>();
  bool _isObscure = true; 
  bool _isLoading = false; 

  // --- Login Simulation Function ---
  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    // TODO: BACKEND - Replace this "Future.delayed" with actual Firebase Auth
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) setState(() => _isLoading = false);

    if (mounted) {
      // Navigate to Home on Success
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double screenHeight = size.height;
    final double screenWidth = size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: screenWidth * 0.08,
            right: screenWidth * 0.08,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20, 
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: screenHeight * 0.05), 
                
                // --- Logo Section ---
                Image.asset('assets/logo.png', height: screenHeight * 0.12), 
                const SizedBox(height: 10),
                const Text(
                  'Smart Rack',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                const Text('Smart Laundry Drying System',
                    style: TextStyle(color: Colors.black54, fontSize: 13)),
                SizedBox(height: screenHeight * 0.03), 

                // --- Form Container ---
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                          color: Colors.black12,
                          blurRadius: 10,
                          offset: Offset(0, 5))
                    ],
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Center(
                            child: Text('Log In',
                                style: TextStyle(
                                    fontSize: 22, fontWeight: FontWeight.bold))),
                        const SizedBox(height: 5),
                        const Center(
                            child: Text('Log in to control your device', style: TextStyle(fontSize: 13, color: Colors.grey))),
                        const SizedBox(height: 25),

                        // --- Email Field ---
                        const Text('EMAIL',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 11, color: Color(0xFF5A6175))),
                        const SizedBox(height: 6),
                        TextFormField(
                          controller: _emailController,
                          style: const TextStyle(fontSize: 14), 
                          decoration: InputDecoration(
                            hintText: 'Enter your email',
                            hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            isDense: true,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) return 'Please enter your email';
                            if (!value.contains('@')) return 'Please enter a valid email';
                            return null;
                          },
                        ),
                        const SizedBox(height: 15),

                        // --- Password Field ---
                        const Text('PASSWORD',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 11, color: Color(0xFF5A6175))),
                        const SizedBox(height: 6),
                        TextFormField(
                          controller: _passwordController,
                          obscureText: _isObscure,
                          style: const TextStyle(fontSize: 14),
                          decoration: InputDecoration(
                            hintText: 'Enter your password',
                            hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            isDense: true,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _isObscure ? Icons.visibility_off : Icons.visibility,
                                color: Colors.grey,
                                size: 20,
                              ),
                              onPressed: () {
                                setState(() {
                                  _isObscure = !_isObscure;
                                });
                              },
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) return 'Please enter your password';
                            if (value.length < 6) return 'Password must be at least 6 characters';
                            return null;
                          },
                        ),

                        // --- Forgot Password ---
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const ForgotPasswordScreen(),
                                ),
                              );
                            },
                            child: const Text('Forgot password?',
                                style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.blue,
                                    fontWeight: FontWeight.bold)),
                          ),
                        ),
                        const SizedBox(height: 5),

                        // --- TEMPORARY DEV BUTTON: Skip to Home ---
                        Center(
                          child: TextButton.icon(
                            onPressed: () {
                               Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (context) => const HomeScreen()),
                              );
                            },
                            icon: const Icon(Icons.developer_mode, size: 16, color: Colors.orange),
                            label: const Text("Skip to Home (Dev Only)", 
                              style: TextStyle(fontSize: 12, color: Colors.orange, fontWeight: FontWeight.bold)
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),

                        // --- Login Button ---
                        SizedBox(
                          width: double.infinity,
                          height: 48, 
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2962FF),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                            onPressed: _isLoading ? null : _login, 
                            child: _isLoading 
                                ? const CircularProgressIndicator(color: Colors.white)
                                : const Text('LOG IN',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15)),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // --- Sign Up Link ---
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Don't have an account? ", style: TextStyle(fontSize: 13)),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          const CreateAccountScreen()),
                                );
                              },
                              child: const Text('Sign Up',
                                  style: TextStyle(
                                      color: Colors.blue,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13)),
                            ),
                          ],
                        ),

                        // --- Divider ---
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(child: Divider(thickness: 0.5, color: Colors.grey[400])),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              child: Text('Or continue with',
                                  style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                            ),
                            Expanded(child: Divider(thickness: 0.5, color: Colors.grey[400])),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // --- Big SSO Buttons ---
                        _buildBigSocialButton(
                          text: "Continue with Google",
                          imagePath: 'assets/google.png',
                          fallbackIcon: Icons.g_mobiledata,
                          onTap: () {
                             debugPrint("Google Login Tapped");
                          },
                        ),
                        const SizedBox(height: 10), 

                        _buildBigSocialButton(
                          text: "Continue with Facebook",
                          imagePath: 'assets/images/facebook.png',
                          fallbackIcon: Icons.facebook,
                          onTap: () {
                             debugPrint("Facebook Login Tapped");
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.03),

                // --- Terms and Conditions ---
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TermsAndConditionsScreen(),
                      ),
                    );
                  },
                  child: const Text.rich(
                    TextSpan(
                      text: 'By signing in, you agree to our ',
                      style: TextStyle(fontSize: 13, color: Colors.black54),
                      children: [
                        TextSpan(
                          text: 'Terms and Conditions',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.blueAccent,
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.blueAccent
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: screenHeight * 0.05), 
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBigSocialButton({
    required String text,
    required String imagePath,
    required VoidCallback onTap,
    required IconData fallbackIcon,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 48, 
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: Colors.grey.shade300),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              imagePath,
              height: 20, 
              errorBuilder: (context, error, stackTrace) {
                return Icon(fallbackIcon, size: 20, color: Colors.blue[800]);
              },
            ),
            const SizedBox(width: 12),
            Text(
              text,
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
                fontSize: 14, 
              ),
            ),
          ],
        ),
      ),
    );
  }
}