import 'package:flutter/material.dart';
import '../models/profile_model.dart';
import '../utils/validators.dart';
import '../widgets/section_title.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _model = ProfileModel();

  final _nameController = TextEditingController();
  final _ageController = TextEditingController();

  static const String mssv = 'MSSV: 6451071069';

  final List<String> _genderOptions = ['Nam', 'Nữ', 'Khác'];
  final List<String> _maritalOptions = ['Độc thân', 'Kết hôn', 'Ly hôn'];

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _model.fullName = _nameController.text.trim();
      _model.age = int.parse(_ageController.text.trim());

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Thông tin đã lưu'),
          content: Text(
            'Họ tên: ${_model.fullName}\n'
                'Tuổi: ${_model.age}\n'
                'Giới tính: ${_model.gender}\n'
                'Hôn nhân: ${_model.maritalStatus}\n'
                'Thu nhập: ${_model.income.toStringAsFixed(0)} tr VND\n'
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      appBar: AppBar(
        backgroundColor: Colors.grey.shade800,
        leading: const BackButton(color: Colors.white),
        title: const Text(
          'FORM THÔNG TIN CÁ NHÂN',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
            letterSpacing: 1,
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
                  margin: const EdgeInsets.only(bottom: 20),
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade800,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    mssv,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),

              // Họ và tên
              const SectionTitle(title: 'Họ và tên'),
              TextFormField(
                controller: _nameController,
                validator: Validators.validateFullName,
                decoration: _inputDecoration('Nhập tên của bạn'),
              ),
              const SizedBox(height: 16),

              // Tuổi
              const SectionTitle(title: 'Tuổi'),
              TextFormField(
                controller: _ageController,
                validator: Validators.validateAge,
                keyboardType: TextInputType.number,
                decoration: _inputDecoration('Nhập tuổi của bạn'),
              ),
              const SizedBox(height: 16),

              // Giới tính - Dropdown
              const SectionTitle(title: 'Giới tính'),
              DropdownButtonFormField<String>(
                value: _model.gender,
                decoration: _inputDecoration(null),
                items: _genderOptions
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (val) => setState(() => _model.gender = val!),
              ),
              const SizedBox(height: 16),

              // Tình trạng hôn nhân - Radio
              const SectionTitle(title: 'Tình trạng hôn nhân'),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  children: _maritalOptions.map((option) {
                    return RadioListTile<String>(
                      title: Text(option),
                      value: option,
                      groupValue: _model.maritalStatus,
                      activeColor: Colors.grey.shade800,
                      dense: true,
                      onChanged: (val) =>
                          setState(() => _model.maritalStatus = val!),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 16),

              // Mức thu nhập - Slider
              const SectionTitle(title: 'Mức thu nhập'),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  children: [
                    Text(
                      'Mức: ${_model.income.toStringAsFixed(0)} tr VND',
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                      ),
                    ),
                    Slider(
                      value: _model.income,
                      min: 0,
                      max: 30,
                      divisions: 30,
                      activeColor: Colors.grey.shade800,
                      label: '${_model.income.toStringAsFixed(0)} tr',
                      onChanged: (val) => setState(() => _model.income = val),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('0\ntr VND',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 11)),
                          Text('10\ntr VND',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 11)),
                          Text('20\ntr VND',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 11)),
                          Text('30\ntr VND',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 11)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Nút lưu
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.save, color: Colors.white),
                  label: const Text(
                    'Lưu thông tin',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade800,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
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

  InputDecoration _inputDecoration(String? hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade800, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.red, width: 2),
      ),
    );
  }
}