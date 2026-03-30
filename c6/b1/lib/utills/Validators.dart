class Validators {
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) return 'Vui lòng nhập họ và tên';
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Vui lòng nhập email';
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) return 'Email không hợp lệ';
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.length < 6) return 'Mật khẩu phải ít nhất 6 ký tự';
    return null;
  }
}