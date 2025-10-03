import 'package:flutter/material.dart';
import 'transaction_history_screen.dart';
import 'top_up_methods_screen.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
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
                  ],
                ),
              ),

              // Balance Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  width: double.infinity,
                  height: 167,
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFFD4D4D4)),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: const Color(0xFFD4D4D4),
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: Image.asset(
                                    'assets/icons/Wallet.png',
                                    color: const Color(0xFFD12222),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              'Balance',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Inter',
                                letterSpacing: -0.3,
                              ),
                            ),
                            const Spacer(),
                            const Text(
                              '₺ 1,434.34',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Inter',
                                letterSpacing: -0.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.fromLTRB(20, 20, 20, 10),
                        child: Row(
                          children: [
                            Text(
                              'Wallet and gift card balance',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Inter',
                                letterSpacing: -0.3,
                                color: Color(0xFF7D8590),
                              ),
                            ),
                            Icon(
                              Icons.info_outline,
                              size: 16,
                              color: Color(0xFF7D8590),
                            ),
                            Spacer(),
                            Text(
                              '₺ 34.34',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Inter',
                                letterSpacing: -0.3,
                                color: Color(0xFF7D8590),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        child: const CustomDashedDivider(),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const TopUpMethodsScreen(),
                            ),
                          );
                        },
                        child: const Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            child: Text(
                              'Add Money',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Inter',
                                letterSpacing: -0.3,
                                color: Color(0xFFD12222),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Transaction History Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    const Expanded(child: CustomDashedDivider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'Transaction History',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Inter',
                          letterSpacing: -0.3,
                          color: Color(0xFF7D8590),
                        ),
                      ),
                    ),
                    const Expanded(child: CustomDashedDivider()),
                  ],
                ),
              ),

              const SizedBox(height: 8),
              // Transaction List (Limited to 4 items)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Column(
                  children: [
                    _buildTransactionItem(
                      title: 'Big Garden Salad',
                      image: 'assets/images/garden-salad.png',
                      isOrder: true,
                    ),
                    _buildTransactionItem(
                      title: 'Top Up E- Wallet',
                      image: 'assets/icons/Wallet.png',
                      isTopUp: true,
                    ),
                    _buildTransactionItem(
                      title: 'Jamaica La Salad',
                      image: 'assets/images/garden-salad.png',
                      isOrder: true,
                    ),
                    _buildTransactionItem(
                      title: 'Top Up E- Wallet',
                      image: 'assets/icons/Wallet.png',
                      isTopUp: true,
                    ),
                    _buildTransactionItem(
                      title: 'Big Garden Salad',
                      image: 'assets/images/garden-salad.png',
                      isOrder: true,
                    ),
                    _buildTransactionItem(
                      title: 'Top Up E- Wallet',
                      image: 'assets/icons/Wallet.png',
                      isTopUp: true,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => const TransactionHistoryScreen(),
                          ),
                        );
                      },
                      child: const Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 10),
                          child: Text(
                            'View all transactions',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Inter',
                              letterSpacing: -0.3,
                              color: Color(0xFFD12222),
                            ),
                          ),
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

  Widget _buildTransactionItem({
    required String title,
    required String image,
    bool isOrder = false,
    bool isTopUp = false,
  }) {
    return Container(
      height: 56,
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFD4D4D4)),
              shape: BoxShape.circle,
            ),
            child:
                isOrder
                    ? ClipOval(
                      child: Image.asset(
                        image,
                        width: 48,
                        height: 48,
                        fit: BoxFit.cover,
                      ),
                    )
                    : Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: Image.asset(
                          image,
                          color: const Color(0xFFD12222),
                        ),
                      ),
                    ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                    letterSpacing: -0.5,
                  ),
                ),
                const Text(
                  'Jan 15,2025 | 12:00 PM',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w300,
                    fontFamily: 'Inter',
                    letterSpacing: -0.5,
                    color: Color(0xFF4A525F),
                  ),
                ),
              ],
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                '₺ 24.00',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Inter',
                  letterSpacing: -0.3,
                ),
              ),
              Row(
                children: [
                  Text(
                    isOrder ? 'Orders' : 'Top up',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w300,
                      fontFamily: 'Inter',
                      letterSpacing: -0.5,
                      color: Color(0xFF4A525F),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Image.asset(
                    isOrder
                        ? 'assets/icons/ordered.png'
                        : 'assets/icons/top-up-arrow-down-circle.png',
                    width: 20,
                    height: 20,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CustomDashedDivider extends StatelessWidget {
  const CustomDashedDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(double.infinity, 1),
      painter: DashedLinePainter(),
    );
  }
}

class DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = const Color(0xFFD4D4D4)
          ..strokeWidth = 1;

    const dashWidth = 5.0;
    const dashSpace = 5.0;
    double startX = 0;
    final y = size.height / 2;

    while (startX < size.width) {
      canvas.drawLine(Offset(startX, y), Offset(startX + dashWidth, y), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
