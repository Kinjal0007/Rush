import 'package:flutter/material.dart';
import '../home/home_screen.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  String? selectedReason;
  bool showCancelOverlay = false;

  final List<String> reasons = [
    'Long wait time',
    'Unable to contact the restaurant',
    'Restaurant refused to hand over the order',
    'Wrong address shown',
    'The price is not reasonable',
    'I want to order from another restaurant',
    'I accidentally placed the order',
    'The product looked different than shown',
  ];

  void _showCancelOverlay() {
    setState(() {
      showCancelOverlay = true;
    });
  }

  void _hideCancelOverlay() {
    setState(() {
      showCancelOverlay = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBody: true,
      bottomNavigationBar: null,
      body: Stack(
        children: [
          // Background ellipse
          Positioned(
            left: MediaQuery.of(context).size.width / 2 - 1460 / 2 + 195.5,
            top: -498,
            child: Container(
              width: 1460,
              height: 1828,
              decoration: BoxDecoration(
                color: const Color(0xFF5E5F60).withAlpha(13),
                border: Border.all(color: const Color(0xFFD4D4D4), width: 2),
                shape: BoxShape.circle,
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).padding.bottom + 100,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with back button
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            width: 42,
                            height: 42,
                            decoration: const BoxDecoration(
                              color: Color(0xFFD4D4D4),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.arrow_back,
                              color: Color(0xFF1E1E1E),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        const Text(
                          'Cancel Order',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Figtree',
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'Please select the reason for cancellation:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Figtree',
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Radio button list
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...reasons.map(
                        (reason) => RadioListTile(
                          title: Text(
                            reason,
                            style: const TextStyle(
                              fontSize: 16,
                              fontFamily: 'Figtree',
                            ),
                          ),
                          value: reason,
                          groupValue: selectedReason,
                          onChanged: (value) {
                            setState(() {
                              selectedReason = value as String;
                            });
                          },
                          activeColor: const Color(0xFFE62323),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                          ),
                          visualDensity: const VisualDensity(vertical: -4),
                        ),
                      ),

                      // Other reason text field
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Other',
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'Figtree',
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              decoration: InputDecoration(
                                hintText: 'Others reason...',
                                hintStyle: TextStyle(
                                  color: Colors.black.withAlpha(102),
                                  fontSize: 14,
                                  fontFamily: 'Figtree',
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFD4D4D4),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFD4D4D4),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFE62323),
                                  ),
                                ),
                                contentPadding: const EdgeInsets.all(16),
                              ),
                              maxLines: 4,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Fixed bottom button
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Color(0xFFD4D4D4))),
              ),
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                16,
                16 + MediaQuery.of(context).padding.bottom,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _showCancelOverlay,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE62323),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  child: const Text(
                    'Submit',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Figtree',
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Cancel Overlay
          if (showCancelOverlay)
            Positioned.fill(
              child: GestureDetector(
                onTap: _hideCancelOverlay,
                child: Container(
                  color: Colors.black.withAlpha(77),
                  child: Center(
                    child: TweenAnimationBuilder(
                      duration: const Duration(milliseconds: 300),
                      tween: Tween<double>(begin: 0.8, end: 1.0),
                      curve: Curves.easeOut,
                      builder: (context, double value, child) {
                        return Transform.scale(scale: value, child: child);
                      },
                      child: GestureDetector(
                        onTap: () {}, // Prevent taps from reaching background
                        child: Container(
                          width: 356,
                          height: 450,
                          margin: EdgeInsets.only(
                            left: 16,
                            right: 16,
                            bottom: MediaQuery.of(context).padding.bottom + 16,
                            top: 32,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const SizedBox(height: 48),
                              Image.asset(
                                'assets/images/sad.png',
                                width: 166,
                                height: 166,
                                fit: BoxFit.contain,
                              ),
                              const SizedBox(height: 32),
                              const Text(
                                "We're sorry about\nyour cancellation",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 23,
                                  fontWeight: FontWeight.w700,
                                  height: 1.2,
                                  letterSpacing: -0.5,
                                  color: Colors.black,
                                ),
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'We will continue to improve our\nservice & satisfy you on the next order.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  height: 1.2,
                                  color: Colors.black,
                                ),
                              ),
                              const Spacer(),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 32),
                                child: SizedBox(
                                  width: 253,
                                  height: 53,
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      _hideCancelOverlay();
                                      // Add delay before navigation
                                      await Future.delayed(
                                        const Duration(milliseconds: 800),
                                      );
                                      if (!context.mounted) return;
                                      // Navigate to home
                                      Navigator.of(context).pushAndRemoveUntil(
                                        MaterialPageRoute(
                                          builder:
                                              (context) => const HomeScreen(),
                                        ),
                                        (route) => false,
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFE62323),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          26.5,
                                        ),
                                      ),
                                      elevation: 0,
                                    ),
                                    child: const Text(
                                      'OK',
                                      style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontSize: 22,
                                        fontWeight: FontWeight.w700,
                                        height: 20 / 22,
                                        letterSpacing: -0.5,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
