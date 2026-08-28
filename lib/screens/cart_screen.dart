import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'products_screen.dart' show globalCart;
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  String _formatPrice(double p) {
    final s = p.toInt().toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return buf.toString();
  }

  double get _subtotal => globalCart.fold(0, (s, c) => s + c.product.price * c.qty);
  double get _delivery => globalCart.isEmpty ? 0 : 50000;
  double get _total => _subtotal + _delivery;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('My Cart', style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          if (globalCart.isNotEmpty)
            TextButton(
              onPressed: () => setState(() => globalCart.clear()),
              child: const Text('Clear', style: TextStyle(color: AppColors.error)),
            ),
        ],
      ),
      body: globalCart.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('🛒', style: TextStyle(fontSize: 60)),
                  const SizedBox(height: 12),
                  const Text('Your cart is empty', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                  const SizedBox(height: 6),
                  const Text('Add products to get started', style: TextStyle(color: AppColors.textGrey)),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: globalCart.length,
                    separatorBuilder: (_, __) => const Divider(height: 24),
                    itemBuilder: (ctx, i) {
                      final item = globalCart[i];
                      return Row(
                        children: [
                          Container(
                            width: 70, height: 70,
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(child: Text(item.product.imageEmoji, style: const TextStyle(fontSize: 36))),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.product.name,
                                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                                Text(item.product.type,
                                    style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
                                const SizedBox(height: 4),
                                Text('UGX ${_formatPrice(item.product.price)}',
                                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AppColors.primary)),
                              ],
                            ),
                          ),
                          // Qty controls
                          Row(
                            children: [
                              _qtyBtn(Icons.remove, () {
                                setState(() {
                                  if (item.qty > 1) { item.qty--; } else { globalCart.removeAt(i); }
                                });
                              }),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                                child: Text('${item.qty}',
                                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                              ),
                              _qtyBtn(Icons.add, () => setState(() => item.qty++)),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                ),
                // Summary card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 16, offset: const Offset(0, -4))],
                  ),
                  child: Column(
                    children: [
                      _summaryRow('Subtotal', 'UGX ${_formatPrice(_subtotal)}'),
                      const SizedBox(height: 8),
                      _summaryRow('Delivery Fee', 'UGX ${_formatPrice(_delivery)}'),
                      const Padding(padding: EdgeInsets.symmetric(vertical: 10), child: Divider()),
                      _summaryRow('Total', 'UGX ${_formatPrice(_total)}', bold: true),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CheckoutScreen())),
                        child: Text('Checkout  •  UGX ${_formatPrice(_total)}'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _qtyBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28, height: 28,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 16),
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool bold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(
          color: bold ? AppColors.textDark : AppColors.textGrey,
          fontWeight: bold ? FontWeight.w700 : FontWeight.normal,
          fontSize: bold ? 16 : 14,
        )),
        Text(value, style: TextStyle(
          color: bold ? AppColors.primary : AppColors.textDark,
          fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
          fontSize: bold ? 16 : 14,
        )),
      ],
    );
  }
}
