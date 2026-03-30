class Validators {
  static String? validateSurveyCheckboxes(List<String> selectedOptions) {
    if (selectedOptions.isEmpty) {
      return 'Bạn phải chọn ít nhất 1 sở thích';
    }
    return null;
  }
}
