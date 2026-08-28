import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import 'diagnosis_select_screen.dart';

const String _technicianPhone = '0709399174';

class DiagnosisResultScreen extends StatelessWidget {
  final String bike;
  final String problem;
  final String answer;

  const DiagnosisResultScreen({
    super.key,
    required this.bike,
    required this.problem,
    required this.answer,
  });

  bool get _isLowBattery => answer.toLowerCase().contains('no') || answer.toLowerCase().contains('battery');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Diagnosis Result', style: TextStyle(fontWeight: FontWeight.w800)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Success icon
            Center(
              child: Container(
                width: 80, height: 80,
                decoration: const BoxDecoration(
                  color: Color(0xFFD1E7DD),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_rounded, color: AppColors.success, size: 46),
              ),
            ),
            const SizedBox(height: 20),
            // Possible cause
            const Text('Possible Cause',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8E1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
              ),
              child: Text(
                _isLowBattery ? 'Low battery or poor connection' : 'Display module issue or loose wiring',
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
            ),
            const SizedBox(height: 24),
            // What you can do
            const Text('What you can do',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
            const SizedBox(height: 12),
            ...(_isLowBattery
                ? [
                    'Check if the battery is charged.',
                    'Check battery connections.',
                    'Ensure the key is turned ON.',
                    'Try restarting the motorcycle.',
                  ]
                : [
                    'Check all electrical connectors.',
                    'Inspect the display wiring harness.',
                    'Ensure no water damage on display.',
                    'Try a factory reset of the dashboard.',
                  ])
                .map((tip) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(top: 5),
                            width: 6, height: 6,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                              child: Text(tip,
                                  style: const TextStyle(fontSize: 14, height: 1.4))),
                        ],
                      ),
                    )),
            const SizedBox(height: 16),
            // Still not working?
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.warning_amber_rounded, color: AppColors.warning, size: 20),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Still not working? Request a technician for further inspection.',
                      style: TextStyle(fontSize: 13, color: AppColors.textGrey),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () async {
                final uri = Uri(scheme: 'tel', path: _technicianPhone);
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri);
                } else {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Call $_technicianPhone'),
                        backgroundColor: AppColors.primary,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                }
              },
              icon: const Icon(Icons.phone_rounded, size: 18),
              label: Text('Call Technician  •  $_technicianPhone'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const DiagnosisSelectScreen()),
                (r) => r.isFirst,
              ),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 52),
                side: const BorderSide(color: AppColors.border),
                foregroundColor: AppColors.textDark,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('Start New Diagnosis', style: TextStyle(fontWeight: FontWeight.w700)),
            ),
          ],
        ),
      ),
    );
  }
}
