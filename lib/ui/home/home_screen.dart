import 'package:flutter/material.dart';
import 'facility_booking_screen.dart';
import '../../model/user.dart';
import '../../services/facility_service.dart';
import '../profile/user_profile.dart';

class HomeScreen extends StatefulWidget {
  final User currentUser;

  const HomeScreen({super.key, required this.currentUser});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentBottomNavIndex = 0;
  final FacilityService _facilityService = FacilityService();

  void _openFacilityBooking(Map<String, dynamic> facility) {

    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => FacilityBookingScreen(
          facility: facility,
          timeSlots: List<String>.from(facility['timeSlots'] as List),
          currentUser: widget.currentUser,
        ),
      ),
    ).then((_) {
      // Rebuild when returning to update live numbers
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final facilities = _facilityService.facilities;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor:  Colors.lightBlue,
        foregroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(Icons.home_rounded),
            SizedBox(width: 10),
            Text('SpaceCheck', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Text(
                    'Hello ${widget.currentUser.name} ',
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),

                  Text(widget.currentUser.roomNumber, style: const TextStyle(fontSize: 14,)),
                  const SizedBox(height: 20),

                  const Text('Select your favorite facility:', style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 14),

                  // Facility List
                  Expanded(
                    child: ListView.builder(
                      itemCount: facilities.length,
                      itemBuilder: (context, index) {
                        final facility = facilities[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: _buildFacilityCard(facility),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

      // Bottom Nav
      bottomNavigationBar: Container(
        margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color:  Colors.black),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BottomNavigationBar(
            currentIndex: _currentBottomNavIndex,
            onTap: (index) {
              if (index == 1) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => UserProfileScreen(currentUser: widget.currentUser)),
                ).then((_) => setState(() {}));
              } else {
                setState(() => _currentBottomNavIndex = index);
              }
            },
          
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFacilityCard(Map<String, dynamic> facility) {
    final int occupied = facility['occupied'] as int? ?? 0;
    final int capacity = facility['capacity'] as int? ?? 1;
    final bool isFull = occupied >= capacity;
    final double occupancyRatio = occupied / capacity;
    final Color statusColor = facility['statusColor'] as Color? ?? const Color(0xFF16A34A);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:  Colors.white10,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color:  Colors.grey),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                facility['name'].toString(),
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold,),
              ),
              Text(facility['hours'].toString(), style: const TextStyle(fontSize: 13)),
            ],
          ),
          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(facility['status'].toString(), style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: statusColor)),
              Text('$occupied / $capacity', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, )),
            ],
          ),
          const SizedBox(height: 8),

          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: occupancyRatio,
              minHeight: 6,
              backgroundColor:Colors.grey,
              valueColor: AlwaysStoppedAnimation<Color>(statusColor),
            ),
          ),
          const SizedBox(height: 14),
          // Book button (changes color and disables if Full)
          InkWell(
            onTap: isFull ? null : () => _openFacilityBooking(facility),

            borderRadius: BorderRadius.circular(30),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: isFull ?  Colors.grey : Colors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: isFull ? Colors.transparent : const Color(0xFF94A3B8)),
              ),
              child: Center(
                child: Text(
                  isFull ? 'Full ' : 'Book',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: isFull ?  const Color.fromARGB(255, 255, 255, 255) :  Colors.black,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}