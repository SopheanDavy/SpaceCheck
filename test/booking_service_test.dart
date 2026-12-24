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

  test('rejects malformed time slots without saving a booking', () {
    final user = User(id: 'malformed-time-test-user', name: 'Test User');

    expect(
      () => BookingService().createBooking(
        user: user,
        facilityName: 'Swimming Pool',
        date: '24/12/2026',
        timeSlotLabel: '7am to 9am',
      ),
      throwsFormatException,
    );
    expect(BookingService().getUserBookings(user.id), isEmpty);
  });

  test('rejects time slots with out-of-range hours without saving', () {
    final user = User(id: 'out-of-range-time-test-user', name: 'Test User');

    expect(
      () => BookingService().createBooking(
        user: user,
        facilityName: 'Swimming Pool',
        date: '24/12/2026',
        timeSlotLabel: '25:00 – 26:00',
      ),
      throwsFormatException,
    );
    expect(BookingService().getUserBookings(user.id), isEmpty);
  });

  test('returns bookings only for the requested user', () {
    final firstUser = User(id: 'filter-test-user-one', name: 'First User');
    final secondUser = User(id: 'filter-test-user-two', name: 'Second User');
    final service = BookingService();

    service.createBooking(
      user: firstUser,
      facilityName: 'Swimming Pool',
      date: '24/12/2026',
      timeSlotLabel: '07:00 – 09:00',
    );
    service.createBooking(
      user: secondUser,
      facilityName: 'Gym',
      date: '24/12/2026',
      timeSlotLabel: '09:00 – 11:00',
    );

    expect(
      service
          .getUserBookings(firstUser.id)
          .map((booking) => booking.facilityId),
      ['Swimming Pool'],
    );
    expect(
      service
          .getUserBookings(secondUser.id)
          .map((booking) => booking.facilityId),
      ['Gym'],
    );
  });

  test('cancelling a booking marks it inactive', () {
    final user = User(id: 'cancel-booking-test-user', name: 'Test User');
    final service = BookingService();

    service.createBooking(
      user: user,
      facilityName: 'Badminton Court',
      date: '24/12/2026',
      timeSlotLabel: '16:00 – 18:00',
    );
    final booking = service.getUserBookings(user.id).single;

    service.cancelBooking(booking.id);

    expect(booking.status, BookingStatus.cancelled);
    expect(booking.isActive, isFalse);
  });
}
