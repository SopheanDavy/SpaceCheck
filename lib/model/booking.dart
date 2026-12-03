//TODO: 3

enum BookingStatus { active, cancelled, completed }

class Booking {
  final String id;
  final String userId;
  final String facilityId;
  final DateTime startTime;
  final DateTime endTime;
  BookingStatus status;

  Booking({
    required this.id,
    required this.userId,
    required this.facilityId,
    required this.startTime,
    required this.endTime,
    this.status=BookingStatus.active
  });
}
