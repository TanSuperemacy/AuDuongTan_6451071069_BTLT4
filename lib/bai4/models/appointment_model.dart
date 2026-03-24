class AppointmentModel {
  DateTime? selectedDate;
  String? selectedTime;
  String service;

  AppointmentModel({
    this.selectedDate,
    this.selectedTime,
    this.service = 'Kiểm tra tổng quát',
  });
}