import 'package:flutter/material.dart';
import '../support/support_screen.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background ellipse
          Positioned(
            left: -325,
            top: -300,
            child: Container(
              width: 1200,
              height: 1400,
              decoration: BoxDecoration(
                color: const Color(0xFF5E5F60).withAlpha(13),
                border: Border.all(color: const Color(0xFFD4D4D4), width: 2),
                shape: BoxShape.circle,
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Header with back button
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 8),
                  child: Center(
                    child: Text(
                      'Orders',
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'SF Pro Text',
                      ),
                    ),
                  ),
                ),

                // Search Bar with exact specifications
                Container(
                  margin: const EdgeInsets.only(top: 20),
                  child: Container(
                    height: 41,
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFD4D4D4)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              const SizedBox(width: 8),
                              Image.asset(
                                'assets/icons/search.png',
                                width: 24,
                                height: 24,
                                color: const Color(0xFFE62323),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextField(
                                  controller: _searchController,
                                  onChanged: (value) {
                                    setState(() {
                                      _isSearching = value.isNotEmpty;
                                    });
                                  },
                                  decoration: InputDecoration(
                                    hintText: 'Search all orders',
                                    hintStyle: const TextStyle(
                                      fontFamily: 'SF Pro Text',
                                      fontSize: 17,
                                      fontWeight: FontWeight.w400,
                                      letterSpacing: -0.408,
                                      color: Colors.black,
                                    ),
                                    border: InputBorder.none,
                                    isDense: true,
                                    contentPadding: const EdgeInsets.only(
                                      top: 4,
                                      bottom: 4,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (!_isSearching)
                          Container(
                            height: 41,
                            decoration: const BoxDecoration(
                              border: Border(
                                left: BorderSide(color: Color(0xFFD4D4D4)),
                              ),
                            ),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: Center(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Filter',
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontFamily: 'SF Pro Text',
                                        color: Colors.black,
                                        letterSpacing: -0.408,
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    Icon(
                                      Icons.chevron_right,
                                      color: Colors.black,
                                      size: 20,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                // Orders List
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.only(top: 20),
                    children: [
                      _buildOrderCard(
                        image: 'assets/images/dish.png',
                        title: 'Döner Kebab',
                        itemCount: '1 item | 1.3 km',
                        price: '20.00',
                        status: 'Pending',
                      ),
                      const SizedBox(height: 16),
                      _buildOrderCard(
                        image: 'assets/images/dish1.png',
                        title: 'Döner Tellar',
                        itemCount: '1 item | 1.3 km',
                        price: '20.00',
                        status: 'Completed',
                        isCompleted: true,
                      ),
                      const SizedBox(height: 16),
                      _buildOrderCard(
                        image: 'assets/images/dish2.png',
                        title: 'Döner Kebab',
                        itemCount: '1 item | 1.3 km',
                        price: '20.00',
                        status: 'Completed',
                        isCompleted: true,
                      ),
                      const SizedBox(height: 16),
                      _buildOrderCard(
                        image: 'assets/images/dish3.png',
                        title: 'Döner Kebab',
                        itemCount: '1 item | 1.3 km',
                        price: '20.00',
                        status: 'Cancelled',
                        isCancelled: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: buildBottomNavigationBar(context),
    );
  }

  Widget _buildOrderCard({
    required String image,
    required String title,
    required String itemCount,
    required String price,
    required String status,
    bool isCompleted = false,
    bool isCancelled = false,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) => OrderSummaryScreen(
                  title: title,
                  image: image,
                  price: price,
                  status: status,
                ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 23),
        width: 348,
        height: 133,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFD4D4D4)),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Stack(
          children: [
            // Image
            Positioned(
              left: 11,
              top: 11,
              child: Container(
                width: 110,
                height: 111,
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFBABABA)),
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: AssetImage(image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            // Title
            Positioned(
              left: 132,
              top: 25,
              child: Text(
                title,
                style: const TextStyle(
                  fontFamily: 'SF Pro Text',
                  fontSize: 17,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.408,
                  height: 22 / 17,
                  color: Colors.black,
                ),
              ),
            ),
            // Item count and distance
            Positioned(
              left: 132,
              top: 56,
              child: Text(
                itemCount,
                style: TextStyle(
                  fontFamily: 'SF Pro Text',
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.408,
                  height: 22 / 12,
                  color: Colors.black.withAlpha(179),
                ),
              ),
            ),
            // Price
            Positioned(
              left: 132,
              top: 87,
              child: Text(
                '₺ $price',
                style: const TextStyle(
                  fontFamily: 'Figtree',
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  height: 24 / 20,
                  color: Color(0xFFE62323),
                ),
              ),
            ),
            // Status
            Positioned(
              right: 20,
              top: 87,
              child: Container(
                width: 85,
                height: 23,
                decoration: BoxDecoration(
                  border: Border.all(
                    color:
                        isCancelled
                            ? const Color(0xFFE62323)
                            : isCompleted
                            ? const Color(0xFF2EA843)
                            : Colors.black,
                  ),
                  borderRadius: BorderRadius.circular(7),
                  color: isCompleted ? Colors.white : Colors.transparent,
                ),
                child: Center(
                  child: Text(
                    status,
                    maxLines: 1,
                    style: TextStyle(
                      fontFamily: 'Figtree',
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      height: 14 / 12,
                      color:
                          isCompleted
                              ? const Color(0xFF2EA843)
                              : isCancelled
                              ? const Color(0xFFE62323)
                              : Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildBottomNavigationBar(BuildContext context) {
    return Container(
      height: 83,
      decoration: const BoxDecoration(
        color: Color(0xFFD9D9D9),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavItem(
            context,
            icon: 'assets/icons/home.png',
            label: 'Home',
            onTap: () {
              Navigator.pushReplacementNamed(context, '/home');
            },
          ),
          _buildNavItem(
            context,
            icon: 'assets/icons/Explore.png',
            label: 'Explore',
            onTap: () {
              Navigator.pushReplacementNamed(context, '/explore');
            },
          ),
          _buildNavItem(
            context,
            icon: 'assets/icons/@OrdersC.png',
            label: 'Orders',
            isSelected: true,
            onTap: () {},
          ),
          _buildNavItem(
            context,
            icon: 'assets/icons/Profile.png',
            label: 'Profile',
            onTap: () {
              Navigator.pushReplacementNamed(context, '/profile');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required String icon,
    required String label,
    required VoidCallback onTap,
    bool isSelected = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            icon,
            width: 24,
            height: 24,
            color:
                isSelected ? const Color(0xFFE62323) : const Color(0xFF5E5F60),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontFamily: 'Figtree',
              color:
                  isSelected
                      ? const Color(0xFFE62323)
                      : const Color(0xFF5E5F60),
            ),
          ),
        ],
      ),
    );
  }
}

class OrderSummaryScreen extends StatelessWidget {
  final String title;
  final String image;
  final String price;
  final String status;

  const OrderSummaryScreen({
    super.key,
    required this.title,
    required this.image,
    required this.price,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBody: true,
      bottomNavigationBar: null,
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).padding.bottom + 100,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header with back button and support
                    Padding(
                      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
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
                          const SizedBox(width: 21),
                          const Text(
                            'Order Summary',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Figtree',
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const SupportScreen(),
                                ),
                              );
                            },
                            child: const Text(
                              'Support',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Figtree',
                                color: Color(0xFFE62323),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Restaurant Info
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Supreme Kabab',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Figtree',
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Kardeşler Market İstiklal,Caddesi No:123',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Inter',
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Download buttons
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 36, 14, 16),
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 28,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: const Color(0xFFD4D4D4),
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset(
                                    'assets/icons/pdf.png',
                                    width: 16,
                                    height: 16,
                                    color: const Color(0xFFE62323),
                                  ),
                                  const SizedBox(width: 4),
                                  const Text(
                                    'Download invoice',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Inter',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 7),
                          Expanded(
                            child: Container(
                              height: 28,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: const Color(0xFFD4D4D4),
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset(
                                    'assets/icons/pdf.png',
                                    width: 16,
                                    height: 16,
                                    color: const Color(0xFFE62323),
                                  ),
                                  const SizedBox(width: 4),
                                  const Text(
                                    'Download Summary',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Inter',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 14),
                      child: CustomDashedDivider(),
                    ),

                    // Your order section
                    const Padding(
                      padding: EdgeInsets.fromLTRB(13, 18, 13, 12),
                      child: Text(
                        'Your order',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Figtree',
                        ),
                      ),
                    ),

                    // Order items
                    _buildOrderItem('Döner Teller', 1, 23, 23),
                    _buildOrderItem('Döner Kebab', 2, 13, 26),

                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 14),
                      child: CustomDashedDivider(),
                    ),

                    // Order summary
                    Padding(
                      padding: const EdgeInsets.fromLTRB(13, 16, 13, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildSummaryRow('Item total', '₺ 49'),
                          const SizedBox(height: 7),
                          _buildDiscountRow(
                            'Coupon - (SUNDAY20)',
                            'You saved ₺ 9.8',
                          ),
                          const SizedBox(height: 11),
                          _buildSummaryRow('Taxes', '₺ 12.00', isSmall: true),
                          const SizedBox(height: 10),
                          _buildSummaryRow(
                            'Platform fee',
                            '₺ 2.00',
                            isSmall: true,
                          ),
                          const SizedBox(height: 35),
                          _buildSummaryRow('Grand total', '₺ 49'),
                        ],
                      ),
                    ),

                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 14),
                      child: CustomDashedDivider(),
                    ),

                    // Total savings box
                    Padding(
                      padding: const EdgeInsets.fromLTRB(13, 16, 13, 24),
                      child: Container(
                        height: 34,
                        decoration: BoxDecoration(
                          color: const Color(0x1A1C3256),
                          border: Border.all(color: const Color(0xFF0400FF)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 9),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Your total savings',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Figtree',
                                  color: Color(0xFF0400FF),
                                ),
                              ),
                              Text(
                                '₺ 9.8',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Figtree',
                                  color: Color(0xFF0400FF),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Order details section
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 11),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Order details',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Figtree',
                            ),
                          ),
                          SizedBox(height: 12),
                          CustomDashedDivider(),
                          SizedBox(height: 8),
                          OrderDetailsSection(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Fixed bottom button
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Colors.grey[300]!)),
              ),
              padding: EdgeInsets.fromLTRB(
                8,
                16,
                8,
                16 + MediaQuery.of(context).padding.bottom,
              ),
              child: SizedBox(
                width: 376,
                height: 62,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE62323),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(56),
                    ),
                  ),
                  child: const Text(
                    'Order Again',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Inter',
                      letterSpacing: -0.5,
                      color: Colors.white,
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

  Widget _buildOrderItem(
    String title,
    int quantity,
    double price,
    double total,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(13, 0, 13, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFE62323)),
                ),
                child: const Center(
                  child: CircleAvatar(
                    radius: 2,
                    backgroundColor: Color(0xFFE62323),
                  ),
                ),
              ),
              const SizedBox(width: 5),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Figtree',
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Container(
                width: 21,
                height: 20,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFE62323)),
                ),
                child: Text(
                  quantity.toString(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Figtree',
                  ),
                ),
              ),
              const SizedBox(width: 9),
              const Text(
                'x',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Figtree',
                ),
              ),
              const SizedBox(width: 9),
              Text(
                '₺ $price',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Figtree',
                ),
              ),
              const Spacer(),
              Text(
                '₺ $total',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Figtree',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String title, String amount, {bool isSmall = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isSmall ? 15 : 18,
            fontWeight: FontWeight.w600,
            fontFamily: 'Figtree',
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            fontSize: isSmall ? 13 : 18,
            fontWeight: FontWeight.w600,
            fontFamily: 'Figtree',
          ),
        ),
      ],
    );
  }

  Widget _buildDiscountRow(String title, String savings) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            fontFamily: 'Figtree',
            color: Color(0xFF0400FF),
          ),
        ),
        Text(
          savings,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            fontFamily: 'Figtree',
            color: Color(0xFF0400FF),
          ),
        ),
      ],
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

class OrderDetailsSection extends StatelessWidget {
  const OrderDetailsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DetailItem(label: 'Order number', value: '4347374322'),
        SizedBox(height: 12),
        DetailItem(label: 'Payment', value: 'Mode of payment : My wallet'),
        SizedBox(height: 12),
        DetailItem(label: 'Date', value: 'March 22,2025 at 06:00 PM'),
        SizedBox(height: 12),
        DetailItem(label: 'Phone number', value: '+90 532 123 45 67'),
      ],
    );
  }
}

class DetailItem extends StatelessWidget {
  final String label;
  final String value;

  const DetailItem({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            fontFamily: 'Figtree',
          ),
        ),
        const SizedBox(height: 1),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: 'Figtree',
          ),
        ),
      ],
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

    const dashWidth = 5;
    const dashSpace = 5;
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
