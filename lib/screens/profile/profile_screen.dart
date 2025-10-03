import 'package:flutter/material.dart';
import 'edit_profile_screen.dart';
import '../wallet/wallet_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  void _showLogoutDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => Container(
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(color: Colors.black.withAlpha(102)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  height: 291,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(62),
                      topRight: Radius.circular(62),
                    ),
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 12),
                      // Gray bar indicator
                      Container(
                        width: 38,
                        height: 3,
                        decoration: BoxDecoration(
                          color: const Color(0xFFD9D9D9),
                          borderRadius: BorderRadius.circular(1.5),
                        ),
                      ),
                      const SizedBox(height: 32),
                      const Text(
                        'Logout',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Figtree',
                          color: Color(0xFFE62323),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Container(height: 1, color: const Color(0xFFD9D9D9)),
                      const SizedBox(height: 26),
                      const Text(
                        'Are you sure you want to log out?',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Figtree',
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 34),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 11),
                        child: Row(
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 56,
                                child: ElevatedButton(
                                  onPressed: () => Navigator.pop(context),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.black.withAlpha(
                                      102,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(26),
                                    ),
                                  ),
                                  child: const Text(
                                    'CANCEL',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      fontFamily: 'Inter',
                                      letterSpacing: -0.5,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: SizedBox(
                                height: 56,
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    Navigator.pushReplacementNamed(
                                      context,
                                      '/',
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.black,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(26),
                                    ),
                                  ),
                                  child: const Text(
                                    'Yes, Logout',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      fontFamily: 'Inter',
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
                    ],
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
      extendBody: true,
      bottomNavigationBar: buildBottomNavigationBar(context),
      body: Stack(
        children: [
          // Background ellipse
          Positioned(
            left: MediaQuery.of(context).size.width / 2 - 1460 / 2 + 19.5,
            top: -488,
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
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    // Profile section
                    Row(
                      children: [
                        Container(
                          width: 74,
                          height: 74,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0x337D8590),
                              width: 2,
                            ),
                            image: const DecorationImage(
                              image: AssetImage(
                                'assets/images/profile-pic.png',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 30),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Ash Brown',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'SF Pro Text',
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              '+90 123 XXX XX XX',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Inter',
                                color: Color(0x66000000),
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const EditProfileScreen(),
                              ),
                            );
                          },
                          child: Image.asset(
                            'assets/icons/edit-profile.png',
                            width: 24,
                            height: 24,
                            color: const Color(0xFFE62323),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    // Stats section
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            title: 'Co2 Avoided',
                            value: '0',
                            unit: 'KwH',
                            icon: 'assets/icons/bolt.png',
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildStatCard(
                            title: 'Money Saved',
                            value: '0',
                            unit: 'lira',
                            icon: 'assets/icons/money.png',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Settings section
                    _buildSection(
                      title: 'Settings',
                      items: [
                        MenuItem(
                          icon: 'assets/icons/Wallet.png',
                          title: 'Wallet',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const WalletScreen(),
                              ),
                            );
                          },
                        ),
                        MenuItem(
                          icon: 'assets/icons/Credit card.png',
                          title: 'Payment Methods',
                        ),
                        MenuItem(
                          icon: 'assets/icons/Address.png',
                          title: 'Address',
                        ),
                        MenuItem(
                          icon: 'assets/icons/Gift.png',
                          title: 'Special Rewards',
                        ),
                        MenuItem(
                          icon: 'assets/icons/coupon.png',
                          title: 'Coupons',
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    // Community section
                    _buildSection(
                      title: 'Community',
                      items: [
                        MenuItem(
                          icon: 'assets/icons/user-plus.png',
                          title: 'Invite friends',
                        ),
                        MenuItem(
                          icon: 'assets/icons/starB.png',
                          title: 'Your Reviews & Favourties',
                        ),
                        MenuItem(
                          icon: 'assets/icons/folder-plus.png',
                          title: 'Recommend a store',
                        ),
                        MenuItem(
                          icon: 'assets/icons/plus-circle.png',
                          title: 'Sign up your store',
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    // Support section
                    _buildSection(
                      title: 'Support',
                      items: [
                        MenuItem(
                          icon: 'assets/icons/shopping-bag.png',
                          title: 'Help with an order?',
                        ),
                        MenuItem(
                          icon: 'assets/icons/Circle_Help.png',
                          title: 'How does Rush works?',
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    // Logout button
                    GestureDetector(
                      onTap: _showLogoutDialog,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            'assets/icons/Logout.png',
                            width: 24,
                            height: 24,
                            color: const Color(0xFFE62323),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Log Out',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Figtree',
                              color: Color(0xFFE62323),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String unit,
    required String icon,
  }) {
    return Container(
      height: 170,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFD4D4D4)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              fontFamily: 'SF Pro Text',
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 16),
          Image.asset(icon, height: 68),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              fontFamily: 'SF Pro Text',
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            unit,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w300,
              fontFamily: 'SF Pro Text',
              letterSpacing: -0.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({required String title, required List<MenuItem> items}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFD4D4D4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                fontFamily: 'SF Pro Text',
              ),
            ),
          ),
          ...items.map((item) => _buildMenuItem(item)),
        ],
      ),
    );
  }

  Widget _buildMenuItem(MenuItem item) {
    return GestureDetector(
      onTap: item.onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Image.asset(
              item.icon,
              width: 24,
              height: 24,
              color: const Color(0xFF2F363D),
            ),
            const SizedBox(width: 12),
            Text(
              item.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                fontFamily: 'Figtree',
              ),
            ),
            const Spacer(),
            const Icon(Icons.chevron_right, color: Color(0xFF2F363D), size: 24),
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
            icon: 'assets/icons/orders.png',
            label: 'Orders',
            onTap: () {
              Navigator.pushReplacementNamed(context, '/orders');
            },
          ),
          _buildNavItem(
            context,
            icon: 'assets/icons/ProfileC.png',
            label: 'Profile',
            isSelected: true,
            onTap: () {},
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

class MenuItem {
  final String icon;
  final String title;
  final VoidCallback? onTap;

  MenuItem({required this.icon, required this.title, this.onTap});
}
