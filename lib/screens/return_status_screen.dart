import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class ReturnStatusScreen extends StatelessWidget {
  const ReturnStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final steps = [
      {'label': 'Submitted', 'date': '12 May 2024', 'done': true},
      {'label': 'Under Review', 'date': '12 May 2024 – 12:45 PM', 'done': true},
      {'label': 'Approved', 'date': '15 May 2024 – 05:00 AM', 'done': true},
      {'label': 'Payment Integration', 'date': '15 May 2024 – 11:30 AM', 'done': false},
      {'label': 'Replacement / Refund', 'date': '16 May 2024 – Pending', 'done': false},
    ];

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Return Status', style: TextStyle(fontWeight: FontWeight.w800)),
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
            // Request card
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
                      const Expanded(
                        child: Text('Request #RT202405001',
                            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                      ),
                      const StatusChip(label: 'Approved'),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text('Order #SP12345', style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
                  const Text('12 May 2024', style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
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
                        // Timeline column
                        SizedBox(
                          width: 40,
                          child: Column(
                            children: [
                              Container(
                                width: 24, height: 24,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: done ? AppColors.success : AppColors.border,
                                ),
                                child: Icon(
                                  done ? Icons.check_rounded : Icons.circle_outlined,
                                  size: 14,
                                  color: AppColors.white,
                                ),
                              ),
                              if (!isLast)
                                Expanded(
                                  child: Container(
                                    width: 2,
                                    color: done ? AppColors.success : AppColors.border,
                                    margin: const EdgeInsets.symmetric(vertical: 4),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(bottom: isLast ? 0 : 20),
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
          ],
        ),
      ),
    );
  }
}
