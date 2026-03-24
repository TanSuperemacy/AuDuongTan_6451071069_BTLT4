import 'package:flutter/material.dart';
import '../models/appointment_model.dart';
import '../utils/validators.dart';
import '../widgets/field_label.dart';

class AppointmentScreen extends StatefulWidget {
  const AppointmentScreen({super.key});

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _model = AppointmentModel();

  String? _dateError;
  String? _timeError;
  bool _submitted = false;

  static const String mssv = 'MSSV: 6451071069';

  final List<String> _services = [
    'Kiểm tra tổng quát',
    'Dịch vụ 2',
    'Dịch vụ 3',
    'Dịch vụ 4',
    'Dịch vụ 5',
  ];

  // Chọn ngày
  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _model.selectedDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF37474F),
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _model.selectedDate = picked;
        _dateError =
            AppointmentValidators.validateDate(_model.selectedDate);
      });
    }
  }

  // Chọn giờ
  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF37474F),
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _model.selectedTime = picked.format(context);
        _timeError =
            AppointmentValidators.validateTime(_model.selectedTime);
      });
    }
  }

  void _submit() {
    setState(() {
      _submitted = true;
      _dateError =
          AppointmentValidators.validateDate(_model.selectedDate);
      _timeError =
          AppointmentValidators.validateTime(_model.selectedTime);
    });

    if (_dateError != null || _timeError != null) return;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 8),
            Text('Đặt lịch thành công!'),
          ],
        ),
        content: Text(
          'Ngày: ${_formatDate(_model.selectedDate!)}\n'
              'Giờ: ${_model.selectedTime}\n'
              'Dịch vụ: ${_model.service}\n\n'
              '$mssv',
          style: const TextStyle(fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK',
                style: TextStyle(color: Color(0xFF37474F))),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF37474F),
        title: const Text(
          'ĐẶT LỊCH HẸN',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // MSSV
              Center(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 24),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF37474F),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    mssv,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),

              // CHỌN NGÀY
              const FieldLabel(text: 'Chọn ngày'),
              GestureDetector(
                onTap: _pickDate,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _dateError != null
                          ? Colors.red
                          : Colors.grey.shade400,
                      width: _dateError != null ? 1.5 : 1,
                    ),
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _model.selectedDate != null
                            ? _formatDate(_model.selectedDate!)
                            : 'Select Date',
                        style: TextStyle(
                          fontSize: 15,
                          color: _model.selectedDate != null
                              ? Colors.black87
                              : Colors.grey.shade500,
                        ),
                      ),
                      Icon(Icons.calendar_month,
                          color: Colors.grey.shade600),
                    ],
                  ),
                ),
              ),
              if (_dateError != null) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.error, color: Colors.red, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      _dateError!,
                      style: const TextStyle(
                          color: Colors.red, fontSize: 12),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 20),

              // CHỌN GIỜ
              const FieldLabel(text: 'Chọn giờ'),
              GestureDetector(
                onTap: _pickTime,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _timeError != null
                          ? Colors.red
                          : Colors.grey.shade400,
                      width: _timeError != null ? 1.5 : 1,
                    ),
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _model.selectedTime ?? 'Chọn giờ',
                        style: TextStyle(
                          fontSize: 15,
                          color: _model.selectedTime != null
                              ? Colors.black87
                              : Colors.grey.shade500,
                        ),
                      ),
                      Icon(Icons.access_time,
                          color: Colors.grey.shade600),
                    ],
                  ),
                ),
              ),
              if (_timeError != null) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.error, color: Colors.red, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      _timeError!,
                      style: const TextStyle(
                          color: Colors.red, fontSize: 12),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 20),

              // CHỌN DỊCH VỤ
              const FieldLabel(text: 'Chọn dịch vụ'),
              DropdownButtonFormField<String>(
                value: _model.service,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide:
                    BorderSide(color: Colors.grey.shade400),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                        color: Color(0xFF37474F), width: 2),
                  ),
                ),
                items: _services
                    .map((s) =>
                    DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (val) =>
                    setState(() => _model.service = val!),
              ),
              const SizedBox(height: 36),

              // NÚT XÁC NHẬN
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE8A87C),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 2,
                  ),
                  child: const Text(
                    'Xác nhận Đặt lịch',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}