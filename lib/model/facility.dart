import 'booking.dart';
import 'check_in.dart';

enum FacilityType { library, gym, badmintonCourt, swimmingPool }

class Facility {
  final String id;
  final String name;
  final FacilityType type;
  int capacity;
  int openingHour;
  int closingHour;

  final List<CheckIn> checkIns = [];
  final List<Booking> bookings = [];

  Facility({
    required this.id,
    required this.name,
    required this.type,
    required this.capacity,
    required this.openingHour,
    required this.closingHour,
  });

  // Count how many people are inside
  int get currentpeople {
    int count = 0;
    for (var checkIn in checkIns) {
      if (checkIn.isActive) {
        count++;
      }
    }
    return count;
  }

  // Is the facility full?
  bool get isFull {
    if (currentpeople >= capacity) {
      return true;
    }
    return false;
  }
}
