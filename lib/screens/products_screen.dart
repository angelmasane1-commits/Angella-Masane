import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';
import '../models/app_models.dart';
import 'cart_screen.dart';

// Simple global cart state
List<CartItem> globalCart = [];

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  String _search = '';
  final _searchController = TextEditingController();

  List<Product> get _filtered => MockData.products
      .where((p) => p.name.toLowerCase().contains(_search.toLowerCase()) ||
          p.type.toLowerCase().contains(_search.toLowerCase()))
      .toList();

  void _addToCart(Product p) {
    final existing = globalCart.where((c) => c.product.id == p.id);
    if (existing.isNotEmpty) {
      existing.first.qty++;
    } else {
      globalCart.add(CartItem(product: p));
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${p.name} added to cart'),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(
          label: 'View Cart',
          textColor: AppColors.dark,
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen())),
        ),
      ),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('All Motorcycles', style: TextStyle(fontWeight: FontWeight.w800)),
        leading: Navigator.canPop(context)
            ? IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20), onPressed: () => Navigator.pop(context))
            : null,
        actions: [
          IconButton(
            icon: const Icon(Icons.tune_rounded, size: 22),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: TextField(
              controller: _searchController,
              onChanged: (v) => setState(() => _search = v),
              decoration: const InputDecoration(
                hintText: 'Search products...',
                prefixIcon: Icon(Icons.search, color: AppColors.textGrey, size: 20),
              ),
            ),
          ),
          // List
          Expanded(
            child: _filtered.isEmpty
                ? const Center(child: Text('No products found', style: TextStyle(color: AppColors.textGrey)))
                : ListView.builder(
                    itemCount: _filtered.length,
                    itemBuilder: (ctx, i) {
                      final p = _filtered[i];
                      return ProductCard(
                        name: p.name,
                        type: p.type,
                        price: p.price,
                        rating: p.rating,
                        emoji: p.imageEmoji,
                        onAddToCart: () => _addToCart(p),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
