class Validators {
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập số điện thoại';
    }
    // Check if it contains at least 10 digits
    final digitCount = value.replaceAll(RegExp(r'\D'), '').length;
    if (digitCount < 10) {
      return 'Số điện thoại phải có ít nhất 10 chữ số.';
    }
    return null;
  }
}
