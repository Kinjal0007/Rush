import 'package:flutter/material.dart';
import '../home/home_screen.dart';

class CartSuccessScreen extends StatelessWidget {
  const CartSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white.withAlpha(153),
      body: Stack(
        children: [
          // Background ellipse
          Positioned(
            left: MediaQuery.of(context).size.width / 2 - 730,
            top: -488,
            child: Container(
              width: 1460,
              height: 1744,
              decoration: BoxDecoration(
                color: const Color(0xFF5E5F60).withAlpha(13),
                border: Border.all(color: const Color(0xFFD4D4D4), width: 2),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // Main Content
          SafeArea(
            child: Column(
              children: [
                // Back Button
                Padding(
                  padding: const EdgeInsets.only(left: 21, top: 16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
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
                  ),
                ),

                // Success Card
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 38),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // White Card Background
                          Container(
                            width: 311,
                            height: 415,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(50),
                            ),
                          ),

                          // Success Icon and Dots
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                width: 196,
                                height: 166,
                                child: Stack(
                                  children: [
                                    // Red dots
                                    ...List.generate(10, (index) {
                                      final positions = [
                                        [113.0, 398.0, 4.0],
                                        [266.0, 281.0, 12.0],
                                        [95.0, 340.0, 7.0],
                                        [256.0, 416.0, 9.0],
                                        [144.0, 435.0, 6.0],
                                        [255.0, 354.0, 5.0],
                                        [288.0, 378.0, 3.0],
                                        [124.0, 275.0, 17.0],
                                        [199.0, 281.0, 2.0],
                                      ];
                                      if (index >= positions.length) {
                                        return const SizedBox();
                                      }
                                      return Positioned(
                                        left: positions[index][0].toDouble(),
                                        top: positions[index][1].toDouble(),
                                        child: Container(
                                          width: positions[index][2],
                                          height: positions[index][2],
                                          decoration: const BoxDecoration(
                                            color: Color(0xFFD12222),
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                      );
                                    }),

                                    // Success Check Icon
                                    Center(
                                      child: Image.asset(
                                        'assets/images/check.png',
                                        width: 196,
                                        height: 166,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 40),
                              // Success Text
                              const Text(
                                'Your cart has been checked out',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 23,
                                  fontWeight: FontWeight.w700,
                                  height: 20 / 23,
                                  letterSpacing: -0.5,
                                  color: Colors.black,
                                ),
                              ),
                              const SizedBox(height: 37),
                              // OK Button
                              SizedBox(
                                width: 253,
                                height: 53,
                                child: ElevatedButton(
                                  onPressed: () async {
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
                                    backgroundColor: const Color(0xFFD12222),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(26.5),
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
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
