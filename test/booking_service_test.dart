import 'package:flutter_test/flutter_test.dart';
import 'package:space_check/model/booking.dart';
import 'package:space_check/model/user.dart';
import 'package:space_check/services/booking_service.dart';

void main() {
  test('creates a booking with the selected date and time slot', () {
    final user = User(id: 'booking-test-user', name: 'Test User');

    BookingService().createBooking(
      user: user,
      facilityName: 'Swimming Pool',
      date: '23/12/2026',
      timeSlotLabel: '07:00 – 09:00',
    );

    final booking = BookingService().getUserBookings(user.id).single;
    expect(booking.facilityId, 'Swimming Pool');
    expect(booking.startTime, DateTime(2026, 12, 23, 7));
    expect(booking.timeSlot.startHour, 7);
    expect(booking.timeSlot.endHour, 9);
    expect(booking.status, BookingStatus.active);
  });

  test('rejects invalid booking dates without saving a booking', () {
    final user = User(id: 'invalid-booking-test-user', name: 'Test User');

    expect(
      () => BookingService().createBooking(
        user: user,
        facilityName: 'Swimming Pool',
        date: '31/02/2026',
        timeSlotLabel: '07:00 – 09:00',
      ),
      throwsFormatException,
    );
    expect(BookingService().getUserBookings(user.id), isEmpty);
  });
}
