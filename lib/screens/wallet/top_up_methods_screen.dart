import 'package:flutter/material.dart';
import 'top_up_amount_screen.dart';

class TopUpMethodsScreen extends StatefulWidget {
  const TopUpMethodsScreen({super.key});

  @override
  State<TopUpMethodsScreen> createState() => _TopUpMethodsScreenState();
}

class _TopUpMethodsScreenState extends State<TopUpMethodsScreen> {
  int _selectedCardIndex = 2; // Default to PayPal

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
                        'Top-Up methods',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Inter',
                          letterSpacing: -0.3,
                        ),
                      ),
                    ],
                  ),
                ),

                // Payment Methods List
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        _buildPaymentMethod(
                          0,
                          'assets/icons/mastercard.png',
                          '•••• •••• •••• 2343',
                        ),
                        const SizedBox(height: 12),
                        _buildPaymentMethod(
                          1,
                          'assets/icons/visa.png',
                          '•••• •••• •••• 4389',
                        ),
                        const SizedBox(height: 12),
                        _buildPaymentMethod(
                          2,
                          'assets/icons/papara.png',
                          '•••• •••• •••• 7642',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Fixed bottom section
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF5E5F60).withAlpha(13),
                border: Border(
                  top: BorderSide(color: const Color(0xFFD4D4D4), width: 2),
                ),
              ),
              padding: EdgeInsets.fromLTRB(
                8,
                24,
                8,
                16 + MediaQuery.of(context).padding.bottom,
              ),
              child: SizedBox(
                width: 376,
                height: 62,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TopUpAmountScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(56),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Top Up',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Inter',
                      letterSpacing: -0.5,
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

  Widget _buildPaymentMethod(int index, String icon, String cardNumber) {
    final isSelected = _selectedCardIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCardIndex = index;
        });
      },
      child: Container(
        height: 72,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Colors.black : const Color(0xFFD4D4D4),
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Image.asset(icon, width: 40, height: 40),
            const SizedBox(width: 12),
            Text(
              cardNumber,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                fontFamily: 'Inter',
              ),
            ),
            const Spacer(),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? Colors.black : const Color(0xFFD4D4D4),
                  width: isSelected ? 2 : 1,
                ),
              ),
              child:
                  isSelected
                      ? Container(
                        margin: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: Colors.black,
                          shape: BoxShape.circle,
                        ),
                      )
                      : null,
            ),
          ],
        ),
      ),
    );
  }
}
