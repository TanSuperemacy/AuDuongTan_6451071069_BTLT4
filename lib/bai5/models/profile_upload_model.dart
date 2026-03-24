class ProfileUploadModel {
  String fullName;
  String email;
  String? cvFileName;
  String? cvFilePath;
  bool confirmed;

  ProfileUploadModel({
    this.fullName = '',
    this.email = '',
    this.cvFileName,
    this.cvFilePath,
    this.confirmed = false,
  });
}