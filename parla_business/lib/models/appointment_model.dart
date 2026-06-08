enum AppointmentStatusModel {
  booked,
  confirmed,
  started,
  cancelled
}

class AppointmentModel {
  final String id;
  final String clientName;
  final String serviceName;
  final DateTime startTime;
  final DateTime endTime;
  final AppointmentStatusModel status;
  final String staffId;

  const AppointmentModel({
    required this.id,
    required this.clientName,
    required this.serviceName,
    required this.startTime,
    required this.endTime,
    required this.status,
    required this.staffId,
  });
}
