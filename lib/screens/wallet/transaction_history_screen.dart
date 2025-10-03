import 'package:flutter/material.dart';

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  String _selectedSort = 'Latest';
  final List<String> _sortOptions = [
    'Latest',
    'Oldest',
    'Amount: High to Low',
    'Amount: Low to High',
  ];

  void _showSortingOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder:
          (context) => Container(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Padding(
                  padding: EdgeInsets.only(bottom: 20),
                  child: Text(
                    'Sort by',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Inter',
                    ),
                  ),
                ),
                ...List.generate(
                  _sortOptions.length,
                  (index) => ListTile(
                    title: Text(
                      _sortOptions[index],
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 17,
                        fontWeight: FontWeight.w400,
                        color:
                            _selectedSort == _sortOptions[index]
                                ? const Color(0xFFE62323)
                                : Colors.black,
                      ),
                    ),
                    trailing:
                        _selectedSort == _sortOptions[index]
                            ? const Icon(Icons.check, color: Color(0xFFE62323))
                            : null,
                    onTap: () {
                      setState(() {
                        _selectedSort = _sortOptions[index];
                      });
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header with back button and sort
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
                  Expanded(
                    child: Text(
                      'Transaction History',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Inter',
                        letterSpacing: -0.3,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _showSortingOptions,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFFD4D4D4)),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _selectedSort,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Inter',
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.keyboard_arrow_down, size: 20),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Transaction List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                itemCount: 20, // Example count
                itemBuilder: (context, index) {
                  // Alternate between order and top-up
                  final isOrder = index % 2 == 0;
                  return _buildTransactionItem(
                    title: isOrder ? 'Big Garden Salad' : 'Top Up E- Wallet',
                    image:
                        isOrder
                            ? 'assets/images/garden-salad.png'
                            : 'assets/icons/Wallet.png',
                    isOrder: isOrder,
                    isTopUp: !isOrder,
                  );
                },
              ),
            ),
          ],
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
