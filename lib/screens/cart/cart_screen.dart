import 'package:flutter/material.dart';
import 'cart_payment_screen.dart';
import '../home/home_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final double subtotal = 12.00;
  final double discountPercentage = 0.10; // 10%
  bool isDiscountApplied = true;
  bool showSuccessOverlay = false;
  bool hasItems = true; // Toggle this to show/hide empty state

  double get discountAmount =>
      isDiscountApplied ? subtotal * discountPercentage : 0.0;
  double get total => subtotal - discountAmount;

  void _removeDiscount() {
    setState(() {
      isDiscountApplied = false;
    });
  }

  void _showSuccessOverlay() {
    setState(() {
      showSuccessOverlay = true;
    });
  }

  void _hideSuccessOverlay() {
    setState(() {
      showSuccessOverlay = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          hasItems ? _buildCartContent() : const EmptyCartState(),

          // Success Overlay
          if (showSuccessOverlay)
            Positioned.fill(
              child: GestureDetector(
                onTap: _hideSuccessOverlay,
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
                        onTap:
                            () {}, // Prevent taps from reaching the background
                        child: Container(
                          width: 341,
                          height: 445,
                          margin: const EdgeInsets.symmetric(horizontal: 26),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const SizedBox(height: 62),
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
                              const Text(
                                'Your order has been placed',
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
                              SizedBox(
                                width: 253,
                                height: 53,
                                child: ElevatedButton(
                                  onPressed: () async {
                                    _hideSuccessOverlay();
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

  Widget _buildCartContent() {
    return Stack(
      children: [
        // Main Scrollable Content
        SafeArea(
          bottom: false,
          child: Column(
            children: [
              // Header
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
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
                      'Checkout Cart',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              // Scrollable Content
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        // Cart Summary Box
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: const Color(0xFFD4D4D4),
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      'Cart Summary',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600,
                                        fontFamily: 'Inter',
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: const Color(0xFFE62323),
                                          width: 1,
                                        ),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: const Text(
                                        'Add Items',
                                        style: TextStyle(
                                          color: Color(0xFFE62323),
                                          fontSize: 14,
                                          fontFamily: 'Inter',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              CustomPaint(
                                painter: DashedLinePainter(),
                                size: const Size(double.infinity, 1),
                              ),
                              _buildCartItem(
                                'Garden salad',
                                '₺12',
                                'assets/images/garden_salad.png',
                                false,
                              ),
                              _buildCartItem(
                                'Döner',
                                '₺8',
                                'assets/images/doner.png',
                                false,
                              ),
                              _buildCartItem(
                                'Döner Tellar',
                                '₺20',
                                'assets/images/doner_tellar.png',
                                true,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Payment and Discounts Container
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFFD4D4D4)),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            children: [
                              _buildSettingsButton(
                                context,
                                icon: 'assets/icons/Wallet.png',
                                title: 'Payment Methods',
                                color: const Color(0xFFE62323),
                                showBorder: false,
                              ),
                              CustomPaint(
                                painter: DashedLinePainter(),
                                size: const Size(double.infinity, 1),
                              ),
                              _buildSettingsButton(
                                context,
                                icon: 'assets/icons/discount.png',
                                title: 'Discounts',
                                color: const Color(0xFFE62323),
                                showBorder: false,
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    if (isDiscountApplied)
                                      Container(
                                        width: 139,
                                        height: 32,
                                        margin: const EdgeInsets.only(
                                          right: 12,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFD12222),
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                        child: Material(
                                          color: Colors.transparent,
                                          child: InkWell(
                                            onTap: _removeDiscount,
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  'Discount 10%',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 16,
                                                    height: 19 / 16,
                                                    fontFamily: 'Sen',
                                                    fontWeight: FontWeight.w400,
                                                    textBaseline:
                                                        TextBaseline.alphabetic,
                                                  ),
                                                ),
                                                const SizedBox(width: 4),
                                                const Text(
                                                  'x',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 16,
                                                    fontFamily: 'Sen',
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    const Icon(
                                      Icons.chevron_right,
                                      size: 20,
                                      color: Color(0xFFE62323),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Cart Summary
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFFD4D4D4)),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            children: [
                              _buildSummaryRow(
                                'Subtotal',
                                '₺${subtotal.toStringAsFixed(2)}',
                                showDashedLine: false,
                              ),
                              const SizedBox(height: 8),
                              _buildSummaryRow(
                                'Discount',
                                isDiscountApplied
                                    ? '₺${discountAmount.toStringAsFixed(2)}'
                                    : 'Not Applied',
                                showDashedLine: true,
                                isDiscount: isDiscountApplied,
                              ),
                              const SizedBox(height: 8),
                              _buildSummaryRow(
                                'Total',
                                '₺${total.toStringAsFixed(2)}',
                                isTotal: true,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Fixed Bottom Button
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                  child: SizedBox(
                    width: 376,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _showSuccessOverlay,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD12222),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(23),
                        ),
                      ),
                      child: const Text(
                        'Checkout',
                        style: TextStyle(
                          fontSize: 20,
                          fontFamily: 'Actor',
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                // Home Indicator Space
                SizedBox(height: MediaQuery.of(context).padding.bottom),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCartItem(
    String title,
    String price,
    String imagePath,
    bool isLastItem,
  ) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  imagePath,
                  width: 64,
                  height: 64,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 64,
                      height: 64,
                      color: const Color(0xFFF5F5F5),
                      child: const Icon(Icons.restaurant, color: Colors.grey),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFFE62323),
                        fontFamily: 'Inter',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFE62323),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  '1x',
                  style: TextStyle(
                    fontSize: 14,
                    fontFamily: 'Inter',
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 24,
                height: 24,
                child: Image.asset(
                  'assets/icons/edit.png',
                  width: 20,
                  height: 20,
                ),
              ),
            ],
          ),
        ),
        if (!isLastItem)
          CustomPaint(
            painter: DashedLinePainter(),
            size: const Size(double.infinity, 1),
          ),
      ],
    );
  }

  Widget _buildSettingsButton(
    BuildContext context, {
    required String icon,
    required String title,
    required Color color,
    bool showBorder = true,
    Widget? trailing,
  }) {
    return GestureDetector(
      onTap: () {
        if (title == 'Payment Methods') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CartPaymentScreen()),
          );
        }
      },
      child: Container(
        height: 56,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border:
              showBorder ? Border.all(color: const Color(0xFFD4D4D4)) : null,
          borderRadius: showBorder ? BorderRadius.circular(14) : null,
        ),
        child: Row(
          children: [
            Image.asset(
              icon,
              width: 24,
              height: 24,
              color: const Color(0xFFE62323),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Inter',
                ),
              ),
            ),
            if (trailing != null) trailing,
            if (trailing == null)
              const Icon(
                Icons.chevron_right,
                size: 20,
                color: Color(0xFFE62323),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(
    String title,
    String value, {
    bool isTotal = false,
    bool showDashedLine = false,
    bool isDiscount = false,
  }) {
    final valueStyle = TextStyle(
      fontSize: isTotal ? 16 : 14,
      fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
      fontFamily: 'Inter',
      color: isDiscount ? const Color(0xFFE62323) : null,
    );

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: isTotal ? 16 : 14,
                fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
                fontFamily: 'Inter',
              ),
            ),
            Text(isDiscount ? '-$value' : value, style: valueStyle),
          ],
        ),
        if (showDashedLine) ...[
          const SizedBox(height: 8),
          CustomPaint(
            painter: DashedLinePainter(),
            size: const Size(double.infinity, 1),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

class EmptyCartState extends StatelessWidget {
  const EmptyCartState({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          // Main Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/empty_cart.png',
                  width: 300,
                  height: 300,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 24),
                const Text(
                  'Empty',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Inter',
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'You do not have any items in your cart.',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF7D8592),
                    fontFamily: 'Inter',
                  ),
                ),
              ],
            ),
          ),

          // Top Bar with Back Button and Title
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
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
                  Expanded(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          right: 42,
                        ), // To center the title accounting for back button
                        child: const Text(
                          'Cart',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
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

    const dashWidth = 3.0;
    const dashSpace = 3.0;
    double startX = 0;
    final double endX = size.width;

    while (startX < endX) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
