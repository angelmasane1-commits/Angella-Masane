import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'orders_screen.dart';
import 'returns_screen.dart';
import 'diagnosis_select_screen.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      {'icon': Icons.receipt_long_outlined, 'label': 'My Orders', 'screen': const OrdersScreen()},
      {'icon': Icons.build_outlined, 'label': 'Diagnosis History', 'screen': const DiagnosisSelectScreen()},
      {'icon': Icons.keyboard_return_outlined, 'label': 'Return Requests', 'screen': const ReturnsScreen()},
      {'icon': Icons.location_on_outlined, 'label': 'My Addresses', 'screen': null},
      {'icon': Icons.payment_outlined, 'label': 'Payment Methods', 'screen': null},
      {'icon': Icons.notifications_outlined, 'label': 'Notifications', 'screen': null},
    ];

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('My Profile', style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          IconButton(icon: const Icon(Icons.settings_outlined, size: 22), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile card
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.dark, Color(0xFF1A1200)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  // Avatar
                  Container(
                    width: 64, height: 64,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary,
                      border: Border.all(color: AppColors.primary, width: 2),
                    ),
                    child: const Center(
                      child: Text('A', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.dark)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Angella Masune',
                            style: TextStyle(color: AppColors.white, fontWeight: FontWeight.w800, fontSize: 17)),
                        SizedBox(height: 3),
                        Text('+256 700 123456',
                            style: TextStyle(color: AppColors.textLight, fontSize: 13)),
                        Text('angella@gmail.com',
                            style: TextStyle(color: AppColors.textLight, fontSize: 13)),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit_outlined, color: AppColors.primary, size: 20),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
            // Stats row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _statCard('3', 'Orders'),
                  const SizedBox(width: 10),
                  _statCard('1', 'Returns'),
                  const SizedBox(width: 10),
                  _statCard('2', 'Diagnoses'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Menu items
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  ...menuItems.map((item) => _menuTile(
                        context,
                        icon: item['icon'] as IconData,
                        label: item['label'] as String,
                        screen: item['screen'] as Widget?,
                      )),
                  const SizedBox(height: 16),
                  // Logout
                  GestureDetector(
                    onTap: () => Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                      (r) => false,
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF0F0),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFFFCCCC)),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.logout_rounded, color: AppColors.error, size: 22),
                          SizedBox(width: 14),
                          Expanded(child: Text('Logout', style: TextStyle(color: AppColors.error, fontWeight: FontWeight.w700, fontSize: 14))),
                          Icon(Icons.chevron_right, color: AppColors.error, size: 20),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 22, color: AppColors.primary)),
            const SizedBox(height: 3),
            Text(label, style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _menuTile(BuildContext context, {required IconData icon, required String label, Widget? screen}) {
    return GestureDetector(
      onTap: screen != null
          ? () => Navigator.push(context, MaterialPageRoute(builder: (_) => screen))
          : null,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.textDark, size: 22),
            const SizedBox(width: 14),
            Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14))),
            const Icon(Icons.chevron_right, color: AppColors.textLight, size: 20),
          ],
        ),
      ),
    );
  }
}
