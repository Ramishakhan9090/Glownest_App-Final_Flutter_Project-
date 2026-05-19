class BookingModel {
  final String? id;
  final String userId;
  final String stylistId;
  final String serviceId;

  DateTime date;
  String time;
  String status;
  String? note;

  BookingModel({
    this.id,
    required this.userId,
    required this.stylistId,
    required this.serviceId,
    required this.date,
    required this.time,
    this.status = "Pending",
    this.note,
  });

  void confirm() {
    status = "Confirmed";
  }

  void cancel() {
    status = "Cancelled";
  }

  void reschedule(DateTime newDate, String newTime) {
    date = newDate;
    time = newTime;
    status = "Rescheduled";
  }

  bool get isPending => status == "Pending";
  bool get isConfirmed => status == "Confirmed";
  bool get isCancelled => status == "Cancelled";
}
