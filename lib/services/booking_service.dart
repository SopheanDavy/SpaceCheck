import '../model/booking.dart';
import '../model/time_slot.dart';
import '../model/user.dart';

class BookingService {
  // Singleton pattern: keeps the same list in memory across all screens
  static final BookingService _instance = BookingService._internal();
  factory BookingService() => _instance;
  BookingService._internal();

  // In-memory list storing all bookings
  final List<Booking> _allBookings = [];

  List<Booking> get allBookings => _allBookings;

  // 1. Create a new booking
  void createBooking({
    required User user,
    required String facilityName,
    required String date,
    required String timeSlotLabel, 
    String unitName = 'Court 1',
  }) {
    final bookingDate = _parseDate(date);
    final timeSlot = _parseTimeSlot(timeSlotLabel);
    final newBooking = Booking(
      id: 'B${_allBookings.length + 1}',
      userId: user.id,
      facilityId: facilityName,
      startTime: DateTime(
        bookingDate.year,
        bookingDate.month,
        bookingDate.day,
        timeSlot.startHour,
      ),
      timeSlot: timeSlot,
      status: BookingStatus.active,
    );

    _allBookings.add(newBooking);
  }

  DateTime _parseDate(String date) {
    final match = RegExp(r'^(\d{1,2})/(\d{1,2})/(\d{4})$').firstMatch(date);
    if (match == null) {
      throw FormatException('Expected booking date in day/month/year format.');
    }

    final day = int.parse(match.group(1)!);
    final month = int.parse(match.group(2)!);
    final year = int.parse(match.group(3)!);
    final parsedDate = DateTime(year, month, day);
    if (parsedDate.year != year ||
        parsedDate.month != month ||
        parsedDate.day != day) {
      throw FormatException('Invalid booking date: $date');
    }

    return parsedDate;
  }

  TimeSlot _parseTimeSlot(String timeSlotLabel) {
    final match = RegExp(
      r'^\s*(\d{1,2}):(\d{2})\s*[–-]\s*(\d{1,2}):(\d{2})\s*$',
    ).firstMatch(timeSlotLabel);
    if (match == null) {
      throw FormatException('Invalid booking time slot: $timeSlotLabel');
    }

    final startHour = int.parse(match.group(1)!);
    final startMinute = int.parse(match.group(2)!);
    final endHour = int.parse(match.group(3)!);
    final endMinute = int.parse(match.group(4)!);
    if (startHour > 23 ||
        startMinute > 59 ||
        endHour > 24 ||
        endMinute > 59 ||
        (endHour == 24 && endMinute != 0)) {
      throw FormatException('Invalid booking time slot: $timeSlotLabel');
    }

    return TimeSlot(
      id: 'T${startHour}_$endHour',
      startHour: startHour,
      endHour: endHour,
    );
  }

  // 2. Get only the bookings belonging to the logged-in user
  List<Booking> getUserBookings(String userId) {
    return _allBookings.where((b) => b.userId == userId).toList();
  }

  // 3. Cancel a booking
  void cancelBooking(String bookingId) {
    final booking = _allBookings.firstWhere((b) => b.id == bookingId);
    booking.cancel();
  }
}
