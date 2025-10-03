import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_app/screens/auth/signup_screens.dart';
import 'package:my_app/screens/auth/forgot_password_screens.dart';
import 'package:my_app/screens/home/home_screen.dart';
import 'package:my_app/widgets/auth_components.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool obscurePassword = true;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String? emailError;
  String? passwordError;
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleContinue() {
    setState(() {
      emailError = null;
      passwordError = null;
    });

    if (_emailController.text.isEmpty) {
      setState(() {
        emailError = 'Please enter your email';
      });
      return;
    }
    if (!_emailController.text.contains('@')) {
      setState(() {
        emailError = 'Please enter a valid email';
      });
      return;
    }
    if (_passwordController.text.isEmpty) {
      setState(() {
        passwordError = 'Please enter your password';
      });
      return;
    }
    if (_passwordController.text.length < 6) {
      setState(() {
        passwordError = 'Password must be at least 6 characters';
      });
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LoginScreen1(phoneNumber: _emailController.text),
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
                // Background wave
                Positioned(
                  top: -98,
                  left: 0,
                  right: 0,
                  child: Image.asset(
                    'assets/images/background_1.png',
                    fit: BoxFit.fitWidth,
                    width: constraints.maxWidth,
                  ),
                ),

                // Main content
                SafeArea(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 20),
                            // Login/Signup toggle
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Column(
                                  children: [
                                    const Text(
                                      'Log in',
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
                                const SizedBox(width: 85),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) => const SignupScreen(),
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    'Sign up',
                                    style: TextStyle(
                                      color: Color(0xFFD9D9D9),
                                      fontSize: 20,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: -0.5,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 24),
                            AuthTextField(
                              controller: _emailController,
                              hint: 'Email',
                              keyboardType: TextInputType.emailAddress,
                              errorText: emailError,
                            ),
                            const SizedBox(height: 16),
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
                            ),

                            // Error and Forgot password
                            Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (context) =>
                                                  const ForgotPasswordScreen1(),
                                        ),
                                      );
                                    },
                                    style: TextButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      minimumSize: const Size(0, 0),
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                    child: const Text(
                                      'Forgot password?',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                        fontFamily: 'Inter',
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 16),
                            // Continue button
                            AuthButton(
                              text: 'Continue',
                              onPressed: _handleContinue,
                              width: 359,
                            ),

                            const SizedBox(height: 32),
                            // Or divider
                            const OrDivider(),

                            const SizedBox(height: 32),
                            // Login buttons
                            SocialLoginButton(
                              text: 'Login with Google',
                              iconPath: 'assets/icons/google.png',
                              backgroundColor: Colors.black,
                              onPressed: () {},
                            ),
                            const SizedBox(height: 16),
                            SocialLoginButton(
                              text: 'Login with Apple',
                              iconPath: 'assets/icons/apple.png',
                              backgroundColor: Colors.white,
                              onPressed: () {},
                            ),
                            const SizedBox(height: 16),
                            SocialLoginButton(
                              text: 'Login with Facebook',
                              iconPath: 'assets/icons/facebook.png',
                              backgroundColor: Colors.white,
                              onPressed: () {},
                            ),
                            const SizedBox(height: 16),
                            SocialLoginButton(
                              text: 'Login with Number',
                              iconPath: 'assets/icons/Phone_call.png',
                              backgroundColor: Colors.white,
                              onPressed: () {},
                            ),

                            const SizedBox(height: 32),
                            // Don't have an account
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  "Don't have an account? ",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) => const SignupScreen(),
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    'Sign up',
                                    style: TextStyle(
                                      color: Color(0xFFD12222),
                                      fontSize: 14,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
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
}

class LoginScreen1 extends StatefulWidget {
  final String phoneNumber;
  final VerificationType type;
  const LoginScreen1({
    super.key,
    required this.phoneNumber,
    this.type = VerificationType.login,
  });

  @override
  State<LoginScreen1> createState() => _LoginScreen1State();
}

enum VerificationType { login, forgotPassword }

class _LoginScreen1State extends State<LoginScreen1> {
  final List<TextEditingController> controllers = List.generate(
    5,
    (index) => TextEditingController(),
  );
  bool isComplete = false;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    for (var i = 0; i < controllers.length; i++) {
      controllers[i].addListener(() {
        setState(() {
          isComplete = controllers.every(
            (controller) => controller.text.length == 1,
          );
        });
      });
    }
  }

  @override
  void dispose() {
    for (var controller in controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _handleVerification() async {
    if (!isComplete) return;

    setState(() {
      isLoading = true;
    });

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return; // Add mounted check before using context

    // Add your verification logic here
    if (widget.type == VerificationType.login) {
      // Handle login verification
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
        (route) => false,
      );
    } else {
      // Handle forgot password verification
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const ForgotPasswordScreen2()),
      );
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Container(
                width: 42,
                height: 42,
                decoration: const BoxDecoration(
                  color: Color(0xFFD4D4D4),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_ios, size: 20),
                  padding: EdgeInsets.zero,
                ),
              ),
              const SizedBox(height: 32),
              Text(
                widget.type == VerificationType.login
                    ? 'Verify Yourself'
                    : 'Reset Password',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins',
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.type == VerificationType.login
                    ? 'We send a 5 digit code to ${widget.phoneNumber}'
                    : 'Enter the verification code sent to ${widget.phoneNumber}',
                style: const TextStyle(
                  fontSize: 14,
                  fontFamily: 'Inter',
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  5,
                  (index) => Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD4D4D4),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextFormField(
                      controller: controllers[index],
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      onChanged: (value) {
                        if (value.isNotEmpty && index < 4) {
                          FocusScope.of(context).nextFocus();
                        } else if (value.isEmpty && index > 0) {
                          FocusScope.of(context).previousFocus();
                        }
                      },
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(1),
                      ],
                      style: const TextStyle(
                        fontSize: 24,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                      ),
                      decoration: const InputDecoration(
                        counterText: '',
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              AuthButton(
                text:
                    widget.type == VerificationType.login
                        ? 'Verify Code'
                        : 'Reset Password',
                onPressed: _handleVerification,
                isEnabled: isComplete,
                isLoading: isLoading,
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Haven't got the message yet? ",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: 'Inter',
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: const Text(
                      'Resend Code',
                      style: TextStyle(
                        color: Color(0xFFD12222),
                        fontSize: 14,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
