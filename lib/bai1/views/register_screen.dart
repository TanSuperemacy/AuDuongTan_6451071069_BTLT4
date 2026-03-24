import 'package:flutter/material.dart';
import '../models/register_model.dart';
import '../utils/validators.dart';
import '../widgets/custom_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _model = RegisterModel();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _isFormValid = false;

  static const String mssv = 'MSSV: 6451071069';

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_checkForm);
    _emailController.addListener(_checkForm);
    _passwordController.addListener(_checkForm);
  }

  void _checkForm() {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    final valid = _nameController.text.trim().isNotEmpty &&
        emailRegex.hasMatch(_emailController.text.trim()) &&
        _passwordController.text.length >= 6 &&
        _model.agreedToTerms;
    setState(() => _isFormValid = valid);
  }

  void _onTermsChanged(bool? value) {
    setState(() => _model.agreedToTerms = value ?? false);
    _checkForm();
  }

  void _submit() {
    if (_formKey.currentState!.validate() && _model.agreedToTerms) {
      _model.fullName = _nameController.text.trim();
      _model.email = _emailController.text.trim();
      _model.password = _passwordController.text;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              'Đăng ký thành công!\nHọ tên: ${_model.fullName}\nEmail: ${_model.email}\n$mssv'),
          backgroundColor: const Color(0xFF4CAF8C),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF4CAF8C),
        title: const Text(
          'Đăng Ký Tài Khoản',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {},
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Đã có tài khoản?',
                    style: TextStyle(color: Colors.white70, fontSize: 10)),
                Text('Đăng nhập',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 16),

              // Avatar
              const CircleAvatar(
                radius: 40,
                backgroundColor: Color(0xFFDDDDDD),
                child: Icon(Icons.account_circle,
                    size: 60, color: Color(0xFF888888)),
              ),
              const SizedBox(height: 8),

              // MSSV hiển thị trên giao diện
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF4CAF8C).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFF4CAF8C)),
                ),
                child: const Text(
                  mssv,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2E7D5E),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Họ và tên
              CustomTextField(
                label: 'Họ và tên',
                hint: 'Nguyen Van A',
                controller: _nameController,
                validator: Validators.validateFullName,
                keyboardType: TextInputType.name,
                suffixIcon: _nameController.text.isNotEmpty &&
                    _nameController.text.trim().isNotEmpty
                    ? const Icon(Icons.check, color: Color(0xFF4CAF8C))
                    : null,
              ),
              const SizedBox(height: 16),

              // Email
              CustomTextField(
                label: 'Email',
                hint: 'example@domain.com',
                controller: _emailController,
                validator: Validators.validateEmail,
                keyboardType: TextInputType.emailAddress,
                suffixIcon: RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                    .hasMatch(_emailController.text.trim())
                    ? const Icon(Icons.check, color: Color(0xFF4CAF8C))
                    : null,
              ),
              const SizedBox(height: 16),

              // Mật khẩu
              CustomTextField(
                label: 'Mật khẩu',
                hint: '••••••••',
                controller: _passwordController,
                validator: Validators.validatePassword,
                obscureText: _obscurePassword,
                suffixIcon: IconButton(
                  icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                      color: Colors.grey),
                  onPressed: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                ),
              ),
              const SizedBox(height: 16),

              // Checkbox điều khoản
              Row(
                children: [
                  Checkbox(
                    value: _model.agreedToTerms,
                    onChanged: _onTermsChanged,
                    activeColor: const Color(0xFF4CAF8C),
                  ),
                  const Expanded(
                    child: Text(
                      'Tôi đồng ý với các Điều khoản & Chính sách',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Nút Đăng Ký
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isFormValid ? _submit : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE8A87C),
                    disabledBackgroundColor: const Color(0xFFCCCCCC),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text(
                    'Đăng Ký',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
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