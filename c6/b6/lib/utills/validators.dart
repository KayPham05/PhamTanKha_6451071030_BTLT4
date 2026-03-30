class Validators {
  static String? validateRequired(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập thông tin';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập mật khẩu';
    }
    if (value.length < 6) {
      return 'Mật khẩu quá ngắn';
    }
    if (!value.contains(RegExp(r'[!@#\$&*~]'))) {
      return 'Hơi yếu, hãy thêm ký tự đặc biệt';
    }
    return null;
  }

  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng xác nhận mật khẩu';
    }
    if (value != password) {
      return 'Mật khẩu xác nhận chưa khớp';
    }
    return null;
  }
}
