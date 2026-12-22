// import '../model/facility.dart';
// import '../model/facility_status.dart';
// import '../model/user.dart';

// class OccupancyService {
//   final double almostFullRatio = 0.7;

//   // Calculate the status shown on FacilityStatusCard
//   FacilityStatus getFacilityStatus(Facility facility, DateTime now) {

 

//     AvailabilityStatus status;
//     if (facility.isFull) {
//       status = AvailabilityStatus.full;
//     } else if (occupancy >= facility.capacity * almostFullRatio) {
//       //limit(19) * 70% = .. and to compare with now
//       status = AvailabilityStatus.almostFull;
//     } else {
//       status = AvailabilityStatus.available;
//     }

//     return FacilityStatus(
//       facilityId: facility.id,
//       currentOccupancy: occupancy,
//       capacity: facility.capacity,
//       remainingSpaces: remaining,
//       availability: status,
//     );
//   }

//   // Find the user's active checkin in any facility
//   CheckIn? findActiveCheckIn(User user, List<Facility> allFacilities) {
//     for (var facility in allFacilities) {
//       for (var checkIn in facility.checkIns) {
//         if (checkIn.userId == user.id && checkIn.isActive) {
//           return checkIn;
//         }
//       }
//     }
//     return null;
//   }

//   // Who, where, when
//   CheckIn checkIn(
//     User user,
//     Facility facility,
//     List<Facility> allFacilities,
//     DateTime now,
//   ) {
//     if (findActiveCheckIn(user, allFacilities) != null) {
//       throw ArgumentError(
//         'You are already checked in.letcheck out first.',
//       );
//     }
//     if (facility.isFull) {
//       throw ArgumentError('Facility is full.');
//     }

//     // Make a unique ID
//     int nextNumber = facility.checkIns.length + 1;
//     String newId = '${facility.id}-C$nextNumber';

//     CheckIn newCheckIn = CheckIn(
//       id: newId,
//       userId: user.id,
//       facilityId: facility.id,
//       checkInAt: now,
//     );

//     facility.checkIns.add(newCheckIn);
//     return newCheckIn;
//   }

//   CheckIn checkOut(User user, Facility facility, DateTime now) {
//     for (var checkIn in facility.checkIns) {
//       if (checkIn.userId == user.id && checkIn.isActive) {
//         checkIn.complete(now);
//         return checkIn;
//       }
//     }
//     throw ArgumentError('You are not checked in to this facility.');
//   }
// }
