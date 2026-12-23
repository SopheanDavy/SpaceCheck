import 'package:flutter/material.dart';

class FacilityService {
  static final FacilityService _instance = FacilityService._internal();
  factory FacilityService() => _instance;
  FacilityService._internal();

  // Dynamic in-memory facility list
  final List<Map<String, dynamic>> facilities = [
    {
      'id': 'F1',
      'name': 'Swimming Pool',
      'hours': '07:00 – 23:00',
      'timeSlots': ['07:00 – 09:00', '09:00 – 11:00', '11:00 – 13:00', '15:00 – 17:00'],
      'occupied': 6,
      'capacity': 19,
      'status': 'Available',
      'statusColor': const Color(0xFF16A34A), // Green
    },
    {
      'id': 'F2',
      'name': 'Badminton Court',
      'hours': '07:00 – 21:00',
      'timeSlots': ['07:00 – 09:00', '09:00 – 11:00', '16:00 – 18:00', '18:00 – 20:00'],
      'occupied': 17,
      'capacity': 19,
      'status': 'Almost Full',
      'statusColor': const Color(0xFFF59E0B), // Orange
    },
    {
      'id': 'F3',
      'name': 'Gym',
      'hours': '07:00 – 17:00',
      'timeSlots': ['07:00 – 09:00', '09:00 – 11:00', '14:00 – 16:00'],
      'occupied': 19,
      'capacity': 19,
      'status': 'Full',
      'statusColor': const Color(0xFFEF4444), // Red
    },
    {
      'id': 'F4',
      'name': 'Study Room / Library',
      'hours': '08:00 – 22:00',
      'timeSlots': ['08:00 – 10:00', '10:00 – 12:00', '14:00 – 16:00', '18:00 – 20:00'],
      'occupied': 8,
      'capacity': 25,
      'status': 'Available',
      'statusColor': const Color(0xFF16A34A), // Green
    },
  ];

  // Increment occupancy dynamically when booking is created
  void recordBooking(String facilityName) {
    final facility = facilities.firstWhere(
      (f) => f['name'].toString().toLowerCase() == facilityName.toLowerCase(),
      orElse: () => {},
    );

    if (facility.isNotEmpty) {
      int occupied = facility['occupied'] as int;
      final int capacity = facility['capacity'] as int;

      if (occupied < capacity) {
        occupied++;
        facility['occupied'] = occupied;
        _recalculateStatus(facility);
      }
    }
  }

  // Recalculates status & colors based on occupancy percentage
  void _recalculateStatus(Map<String, dynamic> facility) {
    final int occupied = facility['occupied'] as int;
    final int capacity = facility['capacity'] as int;
    final double ratio = occupied / capacity;

    if (occupied >= capacity) {
      facility['status'] = 'Full';
      facility['statusColor'] = const Color(0xFFEF4444); // Red
    } else if (ratio >= 0.70) {
      facility['status'] = 'Almost Full';
      facility['statusColor'] = const Color(0xFFF59E0B); // Orange
    } else {
      facility['status'] = 'Available';
      facility['statusColor'] = const Color(0xFF16A34A); // Green
    }
  }
}