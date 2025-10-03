import 'package:flutter/material.dart';
import 'package:my_app/screens/auth/login_screens.dart';
import 'package:my_app/widgets/auth_components.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool agreeToTerms = false;
  bool obscurePassword = true;
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  String? usernameError;
  String? emailError;
  String? phoneError;
  String? passwordError;

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _validateFields() {
    setState(() {
      usernameError =
          _usernameController.text.isEmpty
              ? 'Please enter your username'
              : null;

      if (_emailController.text.isEmpty) {
        emailError = 'Please enter your email';
      } else if (!_emailController.text.contains('@')) {
        emailError = 'Please enter a valid email';
      } else {
        emailError = null;
      }

      if (_phoneController.text.isEmpty) {
        phoneError = 'Please enter your phone number';
      } else if (_phoneController.text.length < 10) {
        phoneError = 'Please enter a valid phone number';
      } else {
        phoneError = null;
      }

      if (_passwordController.text.isEmpty) {
        passwordError = 'Please enter your password';
      } else if (_passwordController.text.length < 6) {
        passwordError = 'Password must be at least 6 characters';
      } else {
        passwordError = null;
      }
    });
  }

  void _handleContinue() {
    _validateFields();

    if (usernameError != null ||
        emailError != null ||
        phoneError != null ||
        passwordError != null ||
        !agreeToTerms) {
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (context) => LoginScreen1(
              phoneNumber: _phoneController.text,
              type: VerificationType.login,
            ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            width: constraints.maxWidth,
            height: constraints.maxHeight,
            color: const Color(0xFFF6F5F8),
            child: Stack(
              children: [
                Positioned(
                  top: -6,
                  left: 0,
                  right: 0,
                  child: Image.asset(
                    'assets/images/background.png',
                    fit: BoxFit.fitWidth,
                    width: constraints.maxWidth,
                  ),
                ),
                SafeArea(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            SizedBox(height: constraints.maxHeight * 0.03),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) => const LoginScreen(),
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    'Log in',
                                    style: TextStyle(
                                      color: Color(0xFFD9D9D9),
                                      fontSize: 20,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: -0.5,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 85),
                                Column(
                                  children: [
                                    const Text(
                                      'Sign up',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 20,
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: -0.5,
                                      ),
                                    ),
                                    Container(
                                      width: 169,
                                      height: 3,
                                      color: Colors.black,
                                      margin: const EdgeInsets.only(top: 4),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 32),
                            AuthTextField(
                              controller: _usernameController,
                              hint: 'Username',
                              errorText: usernameError,
                              onChanged: (_) => _validateFields(),
                            ),
                            const SizedBox(height: 24),
                            AuthTextField(
                              controller: _emailController,
                              hint: 'Email',
                              keyboardType: TextInputType.emailAddress,
                              errorText: emailError,
                              onChanged: (_) => _validateFields(),
                            ),
                            const SizedBox(height: 24),
                            AuthTextField(
                              controller: _phoneController,
                              hint: 'Phone number',
                              keyboardType: TextInputType.phone,
                              errorText: phoneError,
                              onChanged: (_) => _validateFields(),
                            ),
                            const SizedBox(height: 24),
                            AuthTextField(
                              controller: _passwordController,
                              hint: 'Password',
                              obscureText: obscurePassword,
                              showVisibilityToggle: true,
                              errorText: passwordError,
                              onVisibilityToggle: () {
                                setState(() {
                                  obscurePassword = !obscurePassword;
                                });
                              },
                              onChanged: (_) => _validateFields(),
                            ),
                            const SizedBox(height: 24),
                            Row(
                              children: [
                                SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: Checkbox(
                                    value: agreeToTerms,
                                    onChanged: (value) {
                                      setState(() {
                                        agreeToTerms = value!;
                                      });
                                    },
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                    side: const BorderSide(color: Colors.white),
                                    activeColor: Colors.white,
                                    checkColor: Colors.red,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  'I understood the terms & policy.',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            AuthButton(
                              text: 'Continue',
                              onPressed: _handleContinue,
                              width: 375,
                              height: 59.55,
                            ),
                            const SizedBox(height: 70),
                            const OrDivider(),
                            const SizedBox(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _buildSocialButton('assets/icons/google.png'),
                                const SizedBox(width: 16),
                                _buildSocialButton('assets/icons/apple.png'),
                                const SizedBox(width: 16),
                                _buildSocialButton('assets/icons/facebook.png'),
                              ],
                            ),
                            const SizedBox(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  'Already have an account? ',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontFamily: 'Shippori Mincho',
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) => const LoginScreen(),
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    'Log in',
                                    style: TextStyle(
                                      color: Color(0xFFD12222),
                                      fontSize: 14,
                                      fontFamily: 'Shippori Mincho',
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSocialButton(String iconPath) {
    return Container(
      width: 50,
      height: 50,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.black.withAlpha(31)),
        boxShadow: [
          const BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Image.asset(iconPath, fit: BoxFit.contain),
    );
  }
}
