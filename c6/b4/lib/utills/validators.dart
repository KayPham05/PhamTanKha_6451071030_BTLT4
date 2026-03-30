class Validators {
  static String? validateDateConstraints(DateTime? selectedDate) {
    if (selectedDate == null) {
      return 'Vui lòng chọn ngày';
    }
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    if (selectedDate.isBefore(today)) {
      return 'Ngày không hợp lệ (trong quá khứ)';
    }
    return null;
  }
}
