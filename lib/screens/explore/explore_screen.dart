import 'package:flutter/material.dart';
import '../product/product_detail_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  final FocusNode _searchFocusNode = FocusNode();
  bool _isListView = true; // Add state for List/Map toggle
  String _selectedSort = 'Relevance'; // Add state for sort selection

  // Add sorting options
  final List<String> _sortOptions = [
    'Relevance',
    'Distance',
    'Rating',
    'Price: Low to High',
    'Price: High to Low',
  ];

  void _toggleView() {
    setState(() {
      _isListView = !_isListView;
    });
  }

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
                      fontFamily: 'SF Pro Text',
                    ),
                  ),
                ),
                ...List.generate(
                  _sortOptions.length,
                  (index) => ListTile(
                    title: Text(
                      _sortOptions[index],
                      style: TextStyle(
                        fontFamily: 'SF Pro Text',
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
  void initState() {
    super.initState();
    _searchFocusNode.addListener(() {
      setState(() {
        _isSearching = _searchFocusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Search Bar with exact specifications
            Container(
              margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              height: 41,
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFD4D4D4)),
                  borderRadius: BorderRadius.circular(100),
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
                              focusNode: _searchFocusNode,
                              decoration: const InputDecoration(
                                hintText: 'Search',
                                hintStyle: TextStyle(
                                  fontFamily: 'SF Pro Text',
                                  fontSize: 17,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: -0.408,
                                  color: Colors.black,
                                ),
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: EdgeInsets.only(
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
                          child: Icon(
                            Icons.tune,
                            color: Color(0xFFE62323),
                            size: 24,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // List/Map toggle and Sort section
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // List/Map toggle
                  GestureDetector(
                    onTap: _toggleView,
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEEEEEE),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Stack(
                        children: [
                          // Sliding indicator
                          AnimatedPositioned(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                            left:
                                _isListView
                                    ? 0
                                    : MediaQuery.of(context).size.width / 2 -
                                        16,
                            child: Container(
                              width: MediaQuery.of(context).size.width / 2 - 16,
                              height: 48,
                              decoration: BoxDecoration(
                                color: const Color(0xFFE62323),
                                borderRadius: BorderRadius.circular(100),
                              ),
                            ),
                          ),
                          // Text labels
                          Row(
                            children: [
                              Expanded(
                                child: Center(
                                  child: Text(
                                    'List',
                                    style: TextStyle(
                                      color:
                                          _isListView
                                              ? Colors.white
                                              : Colors.black.withAlpha(179),
                                      fontSize: 17,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'SF Pro Text',
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Center(
                                  child: Text(
                                    'Map',
                                    style: TextStyle(
                                      color:
                                          !_isListView
                                              ? Colors.white
                                              : Colors.black.withAlpha(179),
                                      fontSize: 17,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'SF Pro Text',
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
                  if (_isListView) const SizedBox(height: 16),
                  if (_isListView)
                    GestureDetector(
                      onTap: _showSortingOptions,
                      child: Row(
                        children: [
                          const Text(
                            'Sort by: ',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'SF Pro Text',
                              color: Colors.black,
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                _selectedSort,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'SF Pro Text',
                                  color: Color(0xFFE62323),
                                ),
                              ),
                              const Icon(
                                Icons.keyboard_arrow_down,
                                color: Color(0xFFE62323),
                                size: 24,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),

            // Rest of the content
            Expanded(
              child:
                  _isListView
                      ? ListView.builder(
                        padding: const EdgeInsets.only(bottom: 16),
                        itemCount: 10,
                        itemBuilder: (context, index) {
                          return ExploreCard(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => const ProductDetailScreen(),
                                ),
                              );
                            },
                          );
                        },
                      )
                      : Stack(
                        children: [
                          // Map image
                          Container(
                            width: double.infinity,
                            height: double.infinity,
                            margin: const EdgeInsets.only(top: 6),
                            child: Image.asset(
                              'assets/images/istanbul_map.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                          // Navigation button at bottom right
                          Positioned(
                            right: 16,
                            bottom: 100,
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withAlpha(25),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Image.asset(
                                  'assets/icons/navigation.png',
                                  width: 24,
                                  height: 24,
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
      bottomNavigationBar: buildBottomNavigationBar(context),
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
            icon: 'assets/icons/ExploreC.png',
            label: 'Explore',
            isSelected: true,
            onTap: () {},
          ),
          _buildNavItem(
            context,
            icon: 'assets/icons/orders.png',
            label: 'Orders',
            onTap: () {
              Navigator.pushReplacementNamed(context, '/orders');
            },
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

class ExploreCard extends StatelessWidget {
  final VoidCallback onTap;

  const ExploreCard({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 346,
        height: 213,
        margin: const EdgeInsets.fromLTRB(19, 8, 19, 8),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFD4D4D4)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          children: [
            // Main image
            Positioned(
              left: -2,
              top: 0,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                child: Image.asset(
                  'assets/images/food_item.png',
                  width: 350,
                  height: 125,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Selling fast label
            Positioned(
              left: 15,
              top: 6,
              child: Container(
                width: 75,
                height: 20,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: Text(
                    'Selling fast',
                    style: TextStyle(
                      fontFamily: 'Roboto',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),

            // Restaurant name on image
            const Positioned(
              left: 63,
              top: 90,
              child: Text(
                'Supreme Kebab',
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ),

            // Restaurant logo
            Positioned(
              left: 9,
              top: 76,
              child: Image.asset(
                'assets/icons/restaurant_icon.png',
                width: 46.45,
                height: 45,
              ),
            ),

            // Surprise Bag text
            const Positioned(
              left: 10,
              top: 133,
              child: Text(
                'Surprise Bag',
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                ),
              ),
            ),

            // Collection time
            const Positioned(
              left: 10,
              top: 157,
              child: Text(
                'Collect tomorrow: 12:00 PM - 03:30 PM',
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
              ),
            ),

            // Rating and distance
            Positioned(
              left: 13,
              top: 190,
              child: Row(
                children: [
                  const Icon(Icons.star, color: Color(0xFFEEA734), size: 14),
                  const SizedBox(width: 4),
                  const Text(
                    '4.9 | 200 m',
                    style: TextStyle(
                      fontFamily: 'Roboto',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),

            // Original price
            Positioned(
              right: 8,
              top: 172,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '₺12.50',
                    style: TextStyle(
                      fontFamily: 'Figtree',
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.black.withAlpha(135),
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  const Text(
                    '₺3.50',
                    style: TextStyle(
                      fontFamily: 'Figtree',
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFE62323),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
