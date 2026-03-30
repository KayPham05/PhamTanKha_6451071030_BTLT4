class Validators {
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Please enter a valid $fieldName.';
    }
    return null;
  }
}
