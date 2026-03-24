class RegisterModel {
  String fullName;
  String email;
  String password;
  bool agreedToTerms;

  RegisterModel({
    this.fullName = '',
    this.email = '',
    this.password = '',
    this.agreedToTerms = false,
  });
}