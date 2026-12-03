import 'package:flutter_test/flutter_test.dart';
import 'package:space_check/model/user.dart';
import 'package:space_check/model/facility.dart';
import 'package:space_check/model/facility_status.dart';
import 'package:space_check/services/occupancy_service.dart';

void main() {
  final service = OccupancyService();

  final sokha = User(id: 'U1', name: 'Sokha');
  final dara = User(id: 'U2', name: 'Dara');

  final openTime = DateTime(2026, 3, 10, 10, 0);
  //year, month,day hour minute
  // Helper: creates a new, empty gym with the given capacity
  Facility createGym(int capacity) {
    return Facility(
      id: 'F1',
      name: 'Gym',
      type: FacilityType.gym,
      capacity: capacity,
      openingHour: 6,
      closingHour: 22,
    );
  }

  //t1,
  test('Normal: user can check in when facility is not full', () {
    final gym = createGym(2);

    service.checkIn(sokha, gym, [gym], openTime);

    expect(gym.currentpeople, 1);
  });

  // Test 2: the last space makes the facility full
  test('Boundary: checking in to the last space changes status to full', () {
    final gym = createGym(1);

    service.checkIn(sokha, gym, [gym], openTime);
    final status = service.getFacilityStatus(gym, openTime);

    expect(status.availability, AvailabilityStatus.full);
    expect(status.remainingSpaces, 0);
  });

  // Test 3: cannot check in when full
  test('Invalid: checking in when facility is full throws ArgumentError', () {
    final gym = createGym(1);

    service.checkIn(sokha, gym, [gym], openTime);

    expect(
      () => service.checkIn(dara, gym, [gym], openTime),
      throwsArgumentError,
    );
  });

  // Test 4: 70% of capacity shows Almost Full
  test('Boundary: 7 people in a capacity-10 facility shows almost full', () {
    final gym = createGym(10);

    for (int i = 1; i <= 7; i++) {
      final user = User(id: 'U$i', name: 'User $i');
      service.checkIn(user, gym, [gym], openTime);
    }
    final status = service.getFacilityStatus(gym, openTime);

    expect(status.availability, AvailabilityStatus.almostFull);
  });

  // Test 5: below 70% is still Available
  test('Boundary: 6 people in a capacity-10 facility shows available', () {
    final gym = createGym(10);

    for (int i = 1; i <= 6; i++) {
      final user = User(id: 'U$i', name: 'User $i');
      service.checkIn(user, gym, [gym], openTime);
    }
    final status = service.getFacilityStatus(gym, openTime);

    expect(status.availability, AvailabilityStatus.available);
  });

  // Test 6: cannot be checked in to two facilities at once
}
