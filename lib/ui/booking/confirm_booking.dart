import 'package:flutter/material.dart';
import '../../model/user.dart';
import '../../services/booking_service.dart';
import '../../services/facility_service.dart';
import '../profile/user_profile.dart';
import 'booking_success_screen.dart';

class ConfirmBookingScreen extends StatefulWidget {
  final User currentUser;
  final String facilityName;
  final String selectedDate;
  final String selectedTimeSlot;
  final String? unitName;

  const ConfirmBookingScreen({
    super.key,
    required this.currentUser,
    required this.facilityName,
    this.selectedDate = '15/10/2026',
    this.selectedTimeSlot = '08:00 – 09:00',
    this.unitName = 'Standard Unit',
  });

  @override
  State<ConfirmBookingScreen> createState() => _ConfirmBookingScreenState();
}

class _ConfirmBookingScreenState extends State<ConfirmBookingScreen> {
  final int _currentBottomNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('Confirm Booking'),
        backgroundColor: const Color(0xFF669CE9),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 10),

                  // 1. Facility Pill Header
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE2E8F0),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      widget.facilityName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                  ),

                  const Spacer(flex: 2),

                  const Text(
                    'Confirm for your booking',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                  ),

                  const SizedBox(height: 20),

                  // 2. Summary Box
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color:  Colors.black, width: 1.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Time selected',
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color.fromARGB(255, 0, 0, 0)),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const SizedBox(width: 8),
                            Text(
                              widget.selectedTimeSlot,
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                            ),
                          ],
                        ),
                        const Divider(height: 24, color: Color(0xFFE2E8F0)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Date: ${widget.selectedDate}', style: const TextStyle(fontSize: 14, color: Color(0xFF475569))),
                            Text(widget.currentUser.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1E3A8A))),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const Spacer(flex: 2),

                  // 3. Confirm Button (Large Full Width)
                  ElevatedButton(
                    onPressed: () {
                      // 1. Save in BookingService
                      BookingService().createBooking(
                        user: widget.currentUser,
                        facilityName: widget.facilityName,
                        date: widget.selectedDate,
                        timeSlotLabel: widget.selectedTimeSlot,
                      );

                      // 2. Increase dynamic occupancy in FacilityService
                      FacilityService().recordBooking(widget.facilityName);

                      Navigator.push<void>(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => BookingSuccessScreen(
                            currentUser: widget.currentUser,
                            facilityName: widget.facilityName,
                            selectedDate: widget.selectedDate,
                            selectedTimeSlot: widget.selectedTimeSlot,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 74, 117, 236), // Green confirm
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 54), // Large size
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                    child: const Text('Confirm', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),

                  const SizedBox(height: 12),

                  // 4. Cancel Button (Equal Large Size)
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE2E8F0),
                      foregroundColor: const Color(0xFF475569),
                      minimumSize: const Size(double.infinity, 54), // Equal large size
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    child: const Text('Cancel', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  ),

                  const Spacer(flex: 1),
                ],
              ),
            ),
          ),
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: Container(
        margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BottomNavigationBar(
            currentIndex: _currentBottomNavIndex,
            onTap: (index) {
              if (index == 0) {
                Navigator.pop(context);
              } else if (index == 1) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => UserProfileScreen(currentUser: widget.currentUser)),
                );
              }
            },
            backgroundColor: Colors.white,
            elevation: 0,
            selectedItemColor: const Color(0xFF1E3A8A),
            unselectedItemColor: const Color(0xFF94A3B8),
            showSelectedLabels: false,
            showUnselectedLabels: false,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
            ],
          ),
        ),
      ),
    );
  }

}