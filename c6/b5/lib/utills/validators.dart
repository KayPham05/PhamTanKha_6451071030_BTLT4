class Validators {
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName không được để trống';
    }
    return null;
  }

  static String? validateFile(String? fileName) {
    if (fileName == null || fileName.isEmpty) {
      return 'Vui lòng upload CV của bạn!';
    }
    return null;
  }
}
