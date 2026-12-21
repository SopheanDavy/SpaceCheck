import 'booking.dart';
import 'time_slot.dart';
import 'check_in.dart';

enum FacilityType { library, gym, badmintonCourt, swimmingPool }

class Facility {
  final String id;
  final String name;
  final FacilityType type;
  final List<TimeSlot> availableSlots;
  final List<Booking> bookings;
  final List<DateTime> closedHolidays;
  final List<CheckIn> checkIns;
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
    List<CheckIn>? checkIns,
    this.openingHour,
    this.closingHour,
  }) : availableSlots = availableSlots ?? [],
       bookings = bookings ?? [],
       closedHolidays = closedHolidays ?? [],
       checkIns = checkIns ?? [];

  int get currentpeople =>
      checkIns.where((checkIn) => checkIn.isActive).length;

  bool get isFull => currentpeople >= capacity;

  bool isHoliday(DateTime date) {
    return closedHolidays.any(
      (holiday) =>
          holiday.year == date.year &&
          holiday.month == date.month &&
          holiday.day == date.day,
    );
  }
}
