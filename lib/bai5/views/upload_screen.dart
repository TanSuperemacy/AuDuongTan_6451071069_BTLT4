import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../models/profile_upload_model.dart';
import '../utils/validators.dart';
import '../widgets/input_label.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  final _formKey = GlobalKey<FormState>();
  final _model = ProfileUploadModel();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  String? _fileError;
  bool _submitted = false;

  static const String mssv = 'MSSV: 6451071069';

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'docx', 'doc'],
      );

      if (result != null && result.files.isNotEmpty) {
        setState(() {
          _model.cvFileName = result.files.first.name;
          _model.cvFilePath = result.files.first.path;
          _fileError = null;
        });
      }
    } catch (e) {
      setState(() {
        _fileError = 'Không thể chọn file. Thử lại!';
      });
    }
  }

  void _submit() {
    setState(() {
      _submitted = true;
      _fileError = UploadValidators.validateFile(_model.cvFileName);
    });

    final formValid = _formKey.currentState!.validate();
    if (!formValid || _fileError != null) return;

    if (!_model.confirmed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng xác nhận thông tin là chính xác!'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    _model.fullName = _nameController.text.trim();
    _model.email = _emailController.text.trim();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 8),
            Text('Nộp hồ sơ thành công!'),
          ],
        ),
        content: Text(
          'Họ tên: ${_model.fullName}\n'
              'Email: ${_model.email}\n'
              'File CV: ${_model.cvFileName}\n\n'
              '$mssv',
          style: const TextStyle(fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK',
                style: TextStyle(color: Color(0xFF00897B))),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      appBar: AppBar(
        backgroundColor: const Color(0xFF00695C),
        leading: const Icon(Icons.menu, color: Colors.white),
        title: const Text(
          'Bài 5: Form upload hồ sơ',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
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
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00695C),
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

              // HỌ VÀ TÊN
              const InputLabel(text: 'Họ và tên'),
              TextFormField(
                controller: _nameController,
                validator: UploadValidators.validateFullName,
                decoration: _inputDecoration('Full Name'),
              ),
              const SizedBox(height: 16),

              // EMAIL
              const InputLabel(text: 'Email'),
              TextFormField(
                controller: _emailController,
                validator: UploadValidators.validateEmail,
                keyboardType: TextInputType.emailAddress,
                decoration: _inputDecoration('Hint Email'),
              ),
              const SizedBox(height: 20),

              // FILE PICKER
              const InputLabel(text: 'File Picker'),
              const Text(
                'CV (Định dạng: PDF, DOCX)',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  // Nút chọn file
                  OutlinedButton.icon(
                    onPressed: _pickFile,
                    icon: const Icon(Icons.upload_file,
                        color: Color(0xFF00897B), size: 18),
                    label: const Text(
                      'Chọn Tệp CV',
                      style: TextStyle(
                        color: Color(0xFF00897B),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF00897B)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Tên file đã chọn
                  if (_model.cvFileName != null)
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFEBEE),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                              color: Colors.red.shade200),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.picture_as_pdf,
                                color: Colors.red, size: 18),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                _model.cvFileName!,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.red,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),

              // File error
              if (_fileError != null) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.error,
                        color: Colors.red, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      _fileError!,
                      style: const TextStyle(
                          color: Colors.red, fontSize: 12),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 20),

              // CHECKBOX XÁC NHẬN
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: CheckboxListTile(
                  value: _model.confirmed,
                  onChanged: (val) =>
                      setState(() => _model.confirmed = val ?? false),
                  activeColor: const Color(0xFF00897B),
                  title: const Text(
                    'Tôi xác nhận thông tin là chính xác.',
                    style: TextStyle(fontSize: 13),
                  ),
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 8),
                  dense: true,
                ),
              ),
              const SizedBox(height: 28),

              // NÚT NỘP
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
                    'Nộp Hồ Sơ',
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

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide:
        const BorderSide(color: Color(0xFF00897B), width: 2),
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