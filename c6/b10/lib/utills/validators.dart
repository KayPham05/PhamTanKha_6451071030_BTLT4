class Validators {
  static String? validateRequired(String? value) {
    if (value == null || value.isEmpty) {
      return 'Trường này là bắt buộc';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập email';
    }
    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegExp.hasMatch(value)) {
      return 'Định dạng email không hợp lệ';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập số điện thoại';
    }
    final phoneRegExp = RegExp(r'^\d{10,11}$');
    if (!phoneRegExp.hasMatch(value)) {
      return 'Số điện thoại phải từ 10-11 chữ số';
    }
    return null;
  }
}
