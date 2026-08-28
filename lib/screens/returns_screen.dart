import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'return_status_screen.dart';

class ReturnsScreen extends StatefulWidget {
  const ReturnsScreen({super.key});

  @override
  State<ReturnsScreen> createState() => _ReturnsScreenState();
}

class _ReturnsScreenState extends State<ReturnsScreen> {
  String _selectedOrder = '#SP12345 – 10 May 2024';
  String _selectedReason = 'Product defective';
  final _descController = TextEditingController(
      text: 'The battery does not hold charge as expected.');
  final List<String> _uploadedPhotos = [];

  final List<String> _orders = [
    '#SP12345 – 10 May 2024',
    '#SP12344 – 08 May 2024',
    '#SP12343 – 01 May 2024',
  ];

  final List<String> _reasons = [
    'Product defective',
    'Wrong item received',
    'Item damaged in transit',
    'Not as described',
    'Changed my mind',
  ];

  @override
  void dispose() {
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Return Request', style: TextStyle(fontWeight: FontWeight.w800)),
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
            // Select Order
            _label('Select Order'),
            const SizedBox(height: 8),
            _dropdown<String>(
              value: _selectedOrder,
              items: _orders,
              onChanged: (v) => setState(() => _selectedOrder = v!),
            ),
            const SizedBox(height: 20),
            // Reason for Return
            _label('Reason for Return'),
            const SizedBox(height: 8),
            _dropdown<String>(
              value: _selectedReason,
              items: _reasons,
              onChanged: (v) => setState(() => _selectedReason = v!),
            ),
            const SizedBox(height: 20),
            // Describe the problem
            _label('Describe the problem'),
            const SizedBox(height: 8),
            TextField(
              controller: _descController,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'Describe the issue in detail...',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 20),
            // Upload photos
            _label('Upload photos / Videos (optional)'),
            const SizedBox(height: 10),
            Row(
              children: [
                // Upload button
                GestureDetector(
                  onTap: () {
                    setState(() => _uploadedPhotos.add('📷'));
                  },
                  child: Container(
                    width: 80, height: 80,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.border, style: BorderStyle.solid),
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.surface,
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_photo_alternate_outlined, color: AppColors.textGrey, size: 28),
                        SizedBox(height: 4),
                        Text('Add', style: TextStyle(fontSize: 11, color: AppColors.textGrey)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ..._uploadedPhotos.asMap().entries.map((e) => Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Stack(
                        children: [
                          Container(
                            width: 80, height: 80,
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                                child: Text('📷', style: const TextStyle(fontSize: 32))),
                          ),
                          Positioned(
                            top: 0, right: 0,
                            child: GestureDetector(
                              onTap: () => setState(() => _uploadedPhotos.removeAt(e.key)),
                              child: Container(
                                width: 20, height: 20,
                                decoration: const BoxDecoration(
                                  color: AppColors.error,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.close, size: 12, color: AppColors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )),
              ],
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ReturnStatusScreen()),
              ),
              child: const Text('Submit Request'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) =>
      Text(text, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14));

  Widget _dropdown<T>({required T value, required List<T> items, required ValueChanged<T?> onChanged}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(10),
        color: AppColors.inputBg,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          isExpanded: true,
          items: items.map((i) => DropdownMenuItem<T>(value: i, child: Text(i.toString(), overflow: TextOverflow.ellipsis))).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
