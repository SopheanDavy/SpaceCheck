import 'booking.dart';
import 'time_slot.dart';

enum FacilityType { library, gym, badmintonCourt, swimmingPool }

class Facility {
  final String id;
  final String name;
  final FacilityType type;
  final List<TimeSlot> availableSlots;
  final List<Booking> bookings;
  final List<DateTime> closedHolidays;
  final int? openingHour;
  final int? closingHour;
  int capacity;

  Facility({
    required this.id,
    required this.name,
    required this.type,
    required this.capacity,
    List<TimeSlot>? availableSlots,
    List<Booking>? bookings,
    List<DateTime>? closedHolidays,
    this.openingHour,
    this.closingHour,
  }) : availableSlots = availableSlots ?? [],
       bookings = bookings ?? [],
       closedHolidays = closedHolidays ?? [];
}
