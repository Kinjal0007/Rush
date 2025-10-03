import 'package:flutter/material.dart';

class CancelOrderScreen extends StatefulWidget {
  const CancelOrderScreen({super.key});

  @override
  State<CancelOrderScreen> createState() => _CancelOrderScreenState();
}

class _CancelOrderScreenState extends State<CancelOrderScreen> {
  int? selectedReason;
  final TextEditingController _otherReasonController = TextEditingController();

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

  @override
  void dispose() {
    _otherReasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(50),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with back button
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 16, 18, 8),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 42,
                        height: 42,
                        margin: const EdgeInsets.only(left: 4),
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
                    const SizedBox(width: 80),
                    const Text(
                      'Cancel Order',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Figtree',
                        letterSpacing: -0.408,
                      ),
                    ),
                  ],
                ),
              ),

              const Padding(
                padding: EdgeInsets.fromLTRB(25, 24, 25, 16),
                child: Text(
                  'Please select the reason for cancellation:',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Figtree',
                    letterSpacing: -0.408,
                  ),
                ),
              ),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 19),
                child: Divider(color: Color(0xFFD4D4D4)),
              ),

              // Reasons list
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...List.generate(
                        reasons.length,
                        (index) => _buildReasonItem(index),
                      ),
                      const Padding(
                        padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                        child: Text(
                          'Other',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'SF Pro Text',
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFFD4D4D4)),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: TextField(
                          controller: _otherReasonController,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Others reason...',
                            hintStyle: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Inter',
                              letterSpacing: -0.5,
                              color: Color(0xFFBABABA),
                            ),
                          ),
                          maxLines: 4,
                        ),
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),

              // Submit button
              Container(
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
                child: Column(
                  children: [
                    SizedBox(
                      width: 376,
                      height: 57,
                      child: ElevatedButton(
                        onPressed: () {
                          // Handle submit
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE62323),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(56),
                          ),
                        ),
                        child: const Text(
                          'Submit',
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
                    Container(
                      height: 5,
                      width: 144,
                      margin: const EdgeInsets.only(top: 8),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(100),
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

  Widget _buildReasonItem(int index) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(19, 12, 19, 12),
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedReason = selectedReason == index ? null : index;
          });
        },
        child: Row(
          children: [
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFE62323), width: 1),
              ),
              child:
                  selectedReason == index
                      ? Container(
                        margin: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: Color(0xFFE62323),
                          shape: BoxShape.circle,
                        ),
                      )
                      : null,
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Text(
                reasons[index],
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Figtree',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
