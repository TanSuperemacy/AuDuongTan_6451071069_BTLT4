class AppointmentValidators {
  static String? validateDate(DateTime? date) {
    if (date == null) {
      return 'Vui lòng chọn ngày';
    }
    final today = DateTime.now();
    final todayOnly = DateTime(today.year, today.month, today.day);
    final selectedOnly =
    DateTime(date.year, date.month, date.day);
    if (selectedOnly.isBefore(todayOnly)) {
      return 'Ngày không hợp lệ (trong quá khứ)';
    }
    return null;
  }

  static String? validateTime(String? time) {
    if (time == null || time.isEmpty) {
      return 'Vui lòng chọn giờ';
    }
    return null;
  }
}