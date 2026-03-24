import 'package:flutter/material.dart';
import '../models/survey_model.dart';
import '../utils/validators.dart';
import '../widgets/section_header.dart';

class SurveyScreen extends StatefulWidget {
  const SurveyScreen({super.key});

  @override
  State<SurveyScreen> createState() => _SurveyScreenState();
}

class _SurveyScreenState extends State<SurveyScreen> {
  final _model = SurveyModel();
  final _notesController = TextEditingController();
  String? _interestError;

  static const String mssv = 'MSSV: 6451071069';

  final List<Map<String, dynamic>> _interests = [
    {'label': 'Phim ảnh (Movies)', 'icon': Icons.movie},
    {'label': 'Thể thao (Sports)', 'icon': Icons.sports_basketball},
    {'label': 'Âm nhạc (Music)', 'icon': Icons.music_note},
    {'label': 'Du lịch (Travel)', 'icon': Icons.luggage},
  ];

  final List<Map<String, dynamic>> _satisfactionOptions = [
    {'label': 'Hài lòng (Satisfied)', 'icon': Icons.sentiment_satisfied},
    {'label': 'Bình thường (Neutral)', 'icon': Icons.sentiment_neutral},
    {
      'label': 'Chưa hài lòng (Unsatisfied)',
      'icon': Icons.sentiment_dissatisfied
    },
  ];

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _toggleInterest(String label) {
    setState(() {
      if (_model.selectedInterests.contains(label)) {
        _model.selectedInterests.remove(label);
      } else {
        _model.selectedInterests.add(label);
      }
      _interestError =
          SurveyValidators.validateInterests(_model.selectedInterests);
    });
  }

  void _submit() {
    final error =
    SurveyValidators.validateInterests(_model.selectedInterests);
    setState(() => _interestError = error);

    if (error != null) return;

    _model.additionalNotes = _notesController.text.trim();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Gửi khảo sát thành công!'),
        content: Text(
          'Sở thích: ${_model.selectedInterests.join(', ')}\n'
              'Mức độ hài lòng: ${_model.satisfactionLevel}\n'
              'Ghi chú: ${_model.additionalNotes.isEmpty ? '(không có)' : _model.additionalNotes}\n\n'
              '$mssv',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2196F3),
        title: const Text(
          'Survey',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // MSSV Banner
            Container(
              width: double.infinity,
              color: const Color(0xFF1565C0),
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                mssv,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            // SỞ THÍCH
            const SectionHeader(title: 'SỞ THÍCH (INTERESTS)'),
            Container(
              color: Colors.white,
              child: Column(
                children: _interests.map((item) {
                  final label = item['label'] as String;
                  final isChecked =
                  _model.selectedInterests.contains(label);
                  return CheckboxListTile(
                    title: Text(label),
                    secondary: Icon(item['icon'] as IconData,
                        color: Colors.grey.shade600),
                    value: isChecked,
                    activeColor: const Color(0xFF2196F3),
                    controlAffinity: ListTileControlAffinity.trailing,
                    onChanged: (_) => _toggleInterest(label),
                    dense: true,
                  );
                }).toList(),
              ),
            ),

            // Validate error
            if (_interestError != null)
              Container(
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: Row(
                  children: [
                    const Icon(Icons.error, color: Colors.red, size: 18),
                    const SizedBox(width: 6),
                    Text(
                      _interestError!,
                      style: const TextStyle(
                          color: Colors.red,
                          fontSize: 13,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 8),

            // MỨC ĐỘ HÀI LÒNG
            const SectionHeader(title: 'MỨC ĐỘ HÀI LÒNG (SATISFACTION LEVEL)'),
            Container(
              color: Colors.white,
              child: Column(
                children: _satisfactionOptions.map((item) {
                  final label = item['label'] as String;
                  return RadioListTile<String>(
                    title: Text(label),
                    secondary: Icon(item['icon'] as IconData,
                        color: Colors.grey.shade600),
                    value: label,
                    groupValue: _model.satisfactionLevel,
                    activeColor: const Color(0xFF2196F3),
                    controlAffinity: ListTileControlAffinity.trailing,
                    onChanged: (val) =>
                        setState(() => _model.satisfactionLevel = val!),
                    dense: true,
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 8),

            // GHI CHÚ THÊM
            const SectionHeader(title: 'GHI CHÚ THÊM (ADDITIONAL NOTES)'),
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _notesController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Ghi chú thêm...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                        color: Color(0xFF2196F3), width: 2),
                  ),
                  contentPadding: const EdgeInsets.all(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Nút Gửi
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2196F3),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text(
                    'Gửi Khảo Sát',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}