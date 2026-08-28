import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class OrderTrackingScreen extends StatelessWidget {
  final String orderId;
  const OrderTrackingScreen({super.key, this.orderId = 'SP12345'});

  @override
  Widget build(BuildContext context) {
    final steps = [
      {'label': 'Order Received', 'date': '10 May 2024 – 10:13 AM', 'done': true},
      {'label': 'Processing', 'date': '10 May 2024 – 02:00 PM', 'done': true},
      {'label': 'Dispatched', 'date': '15 May 2024 – 08:45 AM', 'done': true},
      {'label': 'Delivered', 'date': 'Expected: 15 May 2024', 'done': false},
    ];

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Order Tracking', style: TextStyle(fontWeight: FontWeight.w800)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text('Order #$orderId',
                            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                      ),
                      const StatusChip(label: 'Processing'),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text('Order Date: 10 May 2024',
                      style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
                  const Text('Total: UGX 5,350,000',
                      style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const Text('Tracking', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
            const SizedBox(height: 16),
            // Timeline
            Expanded(
              child: ListView.builder(
                itemCount: steps.length,
                itemBuilder: (ctx, i) {
                  final step = steps[i];
                  final done = step['done'] as bool;
                  final isLast = i == steps.length - 1;
                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 40,
                          child: Column(
                            children: [
                              Container(
                                width: 26, height: 26,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: done ? AppColors.primary : AppColors.border,
                                  border: done ? null : Border.all(color: AppColors.border, width: 2),
                                ),
                                child: Icon(
                                  done ? Icons.check_rounded : Icons.circle,
                                  size: 14,
                                  color: done ? AppColors.dark : AppColors.textLight,
                                ),
                              ),
                              if (!isLast)
                                Expanded(
                                  child: Container(
                                    width: 2,
                                    color: done ? AppColors.primary : AppColors.border,
                                    margin: const EdgeInsets.symmetric(vertical: 4),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(bottom: isLast ? 0 : 24),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(step['label'] as String,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                      color: done ? AppColors.textDark : AppColors.textLight,
                                    )),
                                const SizedBox(height: 2),
                                Text(step['date'] as String,
                                    style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            // View order details
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 52),
                side: const BorderSide(color: AppColors.border),
                foregroundColor: AppColors.textDark,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('View Order Details', style: TextStyle(fontWeight: FontWeight.w700)),
            ),
          ],
        ),
      ),
    );
  }
}
