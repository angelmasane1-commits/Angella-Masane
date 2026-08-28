import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';
import '../models/app_models.dart';
import 'products_screen.dart';
import 'cart_screen.dart';
import 'orders_screen.dart';
import 'profile_screen.dart';
import 'diagnosis_select_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
    _pages.addAll([
      const _HomeTab(),
      const ProductsScreen(),
      const CartScreen(),
      const OrdersScreen(),
      const ProfileScreen(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: SpiroBottomNav(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // App Bar
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Hello, Angella 👋',
                              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.textDark)),
                          const SizedBox(height: 2),
                          Text('What would you like to do today?',
                              style: TextStyle(fontSize: 13, color: AppColors.textGrey)),
                        ],
                      ),
                    ),
                    Stack(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.notifications_outlined, size: 26),
                          onPressed: () {},
                        ),
                        Positioned(
                          right: 8, top: 8,
                          child: Container(
                            width: 8, height: 8,
                            decoration: const BoxDecoration(color: AppColors.error, shape: BoxShape.circle),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Search bar
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                child: Container(
                  height: 46,
                  decoration: BoxDecoration(
                    color: AppColors.inputBg,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Row(
                    children: [
                      SizedBox(width: 12),
                      Icon(Icons.search, color: AppColors.textGrey, size: 20),
                      SizedBox(width: 8),
                      Text('Search Spiro products...', style: TextStyle(color: AppColors.textLight, fontSize: 13)),
                    ],
                  ),
                ),
              ),
            ),
            // Hero banner
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Container(
                  height: 160,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF0D0D0D), Color(0xFF1A1200)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        right: 16, top: 0, bottom: 0,
                        child: Center(
                          child: const Text('🏍️', style: TextStyle(fontSize: 80)),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('POWER', style: TextStyle(color: AppColors.white, fontSize: 22, fontWeight: FontWeight.w900, height: 1.1)),
                            const Text('PERFORMANCE', style: TextStyle(color: AppColors.white, fontSize: 22, fontWeight: FontWeight.w900, height: 1.1)),
                            const Text('FUTURE', style: TextStyle(color: AppColors.primary, fontSize: 22, fontWeight: FontWeight.w900, height: 1.1)),
                            const SizedBox(height: 12),
                            SizedBox(
                              height: 34,
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (_) => const ProductsScreen()));
                                },
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(horizontal: 16),
                                  minimumSize: Size.zero,
                                  textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                                ),
                                child: const Text('Explore Now'),
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Category pills
            SliverToBoxAdapter(
              child: SizedBox(
                height: 90,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  scrollDirection: Axis.horizontal,
                  children: const [
                    _CategoryItem(emoji: '🏍️', label: 'Motorcycles'),
                    _CategoryItem(emoji: '🔩', label: 'Spare Parts'),
                    _CategoryItem(emoji: '🎁', label: 'Accessories'),
                    _CategoryItem(emoji: '⛑️', label: 'Helmets'),
                    _CategoryItem(emoji: '🔋', label: 'Batteries'),
                  ],
                ),
              ),
            ),
            // Buy / Diagnose quick actions
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: _QuickAction(
                        icon: Icons.storefront_outlined,
                        title: 'Buy',
                        subtitle: 'Quality Sales Products',
                        color: const Color(0xFFFFF8E1),
                        iconColor: AppColors.primary,
                        btnText: 'Shop Now',
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProductsScreen())),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _QuickAction(
                        icon: Icons.build_outlined,
                        title: 'Diagnose',
                        subtitle: 'Fix a Problem on your Bike',
                        color: const Color(0xFFE8F4FD),
                        iconColor: const Color(0xFF2196F3),
                        btnText: 'Start Diagnosis',
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DiagnosisSelectScreen())),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Featured Products
            SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Featured Products',
                actionLabel: 'View all',
                onAction: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProductsScreen())),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) {
                  final p = MockData.products[i];
                  return ProductCard(
                    name: p.name,
                    type: p.type,
                    price: p.price,
                    rating: p.rating,
                    emoji: p.imageEmoji,
                    onAddToCart: () {
                      ScaffoldMessenger.of(ctx).showSnackBar(
                        SnackBar(content: Text('${p.name} added to cart'), backgroundColor: AppColors.primary,
                            behavior: SnackBarBehavior.floating),
                      );
                    },
                  );
                },
                childCount: MockData.products.length,
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
          ],
        ),
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final String emoji;
  final String label;
  const _CategoryItem({required this.emoji, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          Container(
            width: 50, height: 50,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: Center(child: Text(emoji, style: const TextStyle(fontSize: 24))),
          ),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textDark)),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final Color iconColor;
  final String btnText;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon, required this.title, required this.subtitle,
    required this.color, required this.iconColor, required this.btnText, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 28),
          const SizedBox(height: 6),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
          const SizedBox(height: 2),
          Text(subtitle, style: const TextStyle(color: AppColors.textGrey, fontSize: 11)),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.dark,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(btnText, style: const TextStyle(color: AppColors.white, fontSize: 11, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }
}
