import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'diagnosis_result_screen.dart';

class DiagnosisQuestionsScreen extends StatefulWidget {
  final String bike;
  final String problem;

  const DiagnosisQuestionsScreen({super.key, required this.bike, required this.problem});

  @override
  State<DiagnosisQuestionsScreen> createState() => _DiagnosisQuestionsScreenState();
}

class _DiagnosisQuestionsScreenState extends State<DiagnosisQuestionsScreen> {
  int _currentStep = 2;
  final int _totalSteps = 4;
  int? _selectedAnswer;

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'When you press the power button, does the display turn on?',
      'options': [
        'Yes, the display turns on',
        'No, the display does not turn on',
        "I'm not sure",
      ],
    },
    {
      'question': 'Have you recently charged the battery?',
      'options': [
        'Yes, fully charged',
        'No, battery is low',
        'Battery shows error',
      ],
    },
  ];

  final int _qIndex = 0;

  @override
  Widget build(BuildContext context) {
    final q = _questions[_qIndex];
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Diagnosis', style: TextStyle(fontWeight: FontWeight.w800)),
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
            // Step label
            Text('Step $_currentStep of $_totalSteps',
                style: const TextStyle(color: AppColors.textGrey, fontWeight: FontWeight.w600, fontSize: 13)),
            const SizedBox(height: 10),
            // Progress bar
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: _currentStep / _totalSteps,
                backgroundColor: AppColors.border,
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                minHeight: 6,
              ),
            ),
            const SizedBox(height: 28),
            // Question
            Text(
              q['question'] as String,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 17, height: 1.4),
            ),
            const SizedBox(height: 20),
            // Answer options
            Expanded(
              child: ListView.builder(
                itemCount: (q['options'] as List).length,
                itemBuilder: (ctx, i) {
                  final option = (q['options'] as List)[i] as String;
                  final selected = _selectedAnswer == i;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedAnswer = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      decoration: BoxDecoration(
                        color: selected ? const Color(0xFFFFF8E1) : AppColors.white,
                        border: Border.all(
                          color: selected ? AppColors.primary : AppColors.border,
                          width: selected ? 2 : 1,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(option,
                                style: TextStyle(
                                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                                    fontSize: 14)),
                          ),
                          Container(
                            width: 20, height: 20,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: selected ? AppColors.primary : AppColors.border,
                                width: selected ? 5 : 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            // Back / Next
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.border),
                      foregroundColor: AppColors.textDark,
                      minimumSize: const Size(double.infinity, 52),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Back', style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _selectedAnswer == null
                        ? null
                        : () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DiagnosisResultScreen(
                                  bike: widget.bike,
                                  problem: widget.problem,
                                  answer: (_questions[_qIndex]['options'] as List)[_selectedAnswer!] as String,
                                ),
                              ),
                            ),
                    style: ElevatedButton.styleFrom(
                      disabledBackgroundColor: AppColors.border,
                    ),
                    child: const Text('Next'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
