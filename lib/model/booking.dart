//TODO: 3
import 'time_slot.dart';
enum BookingStatus { active, cancelled }

class Booking {
  final String id;
  final String userId;
  final String facilityId;
  final DateTime startTime;
  final TimeSlot timeSlot;
  BookingStatus status;

  Booking({
    required this.id,
    required this.userId,
    required this.facilityId,
    required this.startTime,
    required this.timeSlot,
    this.status = BookingStatus.active,
  });

  bool get isActive => status == BookingStatus.active;

  void cancel() {
    status = BookingStatus.cancelled;
  }
}
