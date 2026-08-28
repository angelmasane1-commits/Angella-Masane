import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'diagnosis_questions_screen.dart';

class DiagnosisSelectScreen extends StatefulWidget {
  const DiagnosisSelectScreen({super.key});

  @override
  State<DiagnosisSelectScreen> createState() => _DiagnosisSelectScreenState();
}

class _DiagnosisSelectScreenState extends State<DiagnosisSelectScreen> {
  String _selectedBike = 'Spiro Rider';
  String? _selectedProblem;

  final List<Map<String, dynamic>> _problems = [
    {'label': 'Motor does not start', 'icon': Icons.power_off_outlined},
    {'label': 'Battery not charging', 'icon': Icons.battery_alert_outlined},
    {'label': 'Display not working', 'icon': Icons.screen_rotation_outlined},
    {'label': 'Headlight not working', 'icon': Icons.light_mode_outlined},
    {'label': 'Strange noise', 'icon': Icons.volume_up_outlined},
    {'label': 'Other problem', 'icon': Icons.help_outline},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Diagnosis', style: TextStyle(fontWeight: FontWeight.w800)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.info_outline, size: 22), onPressed: () {}),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Select your motorcycle',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
            const SizedBox(height: 10),
            // Bike dropdown
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(10),
                color: AppColors.inputBg,
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedBike,
                  isExpanded: true,
                  items: ['Spiro Rider', 'Spiro X1', 'Spiro Cargo']
                      .map((b) => DropdownMenuItem(value: b, child: Text(b)))
                      .toList(),
                  onChanged: (v) => setState(() => _selectedBike = v!),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text('What is the problem?',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
            const SizedBox(height: 12),
            // Problem list
            Expanded(
              child: ListView.builder(
                itemCount: _problems.length,
                itemBuilder: (ctx, i) {
                  final p = _problems[i];
                  final selected = _selectedProblem == p['label'];
                  return GestureDetector(
                    onTap: () => setState(() => _selectedProblem = p['label'] as String),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: selected ? const Color(0xFFFFF8E1) : AppColors.surface,
                        border: Border.all(color: selected ? AppColors.primary : AppColors.border, width: selected ? 1.5 : 1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(p['icon'] as IconData,
                              color: selected ? AppColors.primary : AppColors.textGrey, size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(p['label'] as String,
                                style: TextStyle(
                                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                                    fontSize: 14,
                                    color: selected ? AppColors.textDark : AppColors.textDark)),
                          ),
                          Icon(Icons.chevron_right, color: AppColors.textLight, size: 20),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _selectedProblem == null
                  ? null
                  : () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DiagnosisQuestionsScreen(
                            bike: _selectedBike,
                            problem: _selectedProblem!,
                          ),
                        ),
                      ),
              style: ElevatedButton.styleFrom(
                disabledBackgroundColor: AppColors.border,
                disabledForegroundColor: AppColors.textLight,
              ),
              child: const Text('Next'),
            ),
          ],
        ),
      ),
    );
  }
}
