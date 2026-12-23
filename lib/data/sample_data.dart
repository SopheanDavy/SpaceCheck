import 'package:flutter/material.dart';

import '../model/user.dart';

class SampleData {
  static final List<User> sampleUsers = [
    User(id: 'U1', name: 'Sokha', roomNumber: ' 301'),
    User(id: 'U2', name: 'Dara', roomNumber: ' 412'),
    User(id: 'U3', name: 'Lina', roomNumber: ' 205'),
    User(id: 'U4', name: 'Mengly', roomNumber: ' 108'),
  ];

  static const List<String> timeSlots = [
    '07:00 – 09:00',
    '09:00 – 11:00',
    '11:00 – 13:00',
  ];

  static final List<Map<String, dynamic>> sampleFacilities = [
    {
      'name': 'Swimming Pool',
      'hours': '07:00 – 23:00',
      'timeSlots': timeSlots,
      'occupied': 6,
      'capacity': 19,
      'status': 'Available',
      'statusColor': const Color(0xFF16A34A),
    },
    {
      'name': 'Badminton',
      'hours': '07:00 – 21:00',
      'timeSlots': timeSlots,
      'occupied': 17,
      'capacity': 19,
      'status': 'Almost Full',
      'statusColor': const Color(0xFFF59E0B),
    },
    {
      'name': 'Gym',
      'hours': '07:00 – 17:00',
      'timeSlots': timeSlots,
      'occupied': 19,
      'capacity': 19,
      'status': 'Full',
      'statusColor': const Color(0xFFEF4444),
    },
    {
      'name': 'Study Room / Library',
      'hours': '08:00 – 22:00',
      'timeSlots': timeSlots,
      'occupied': 8,
      'capacity': 25,
      'status': 'Available',
      'statusColor': const Color(0xFF16A34A),
    },
  ];
}
