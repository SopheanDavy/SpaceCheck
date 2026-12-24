import 'package:flutter/material.dart';
import '../../model/user.dart';
import '../booking/confirm_booking.dart';
import '../profile/user_profile.dart';

class FacilityBookingScreen extends StatefulWidget {
  final Map<String, dynamic> facility;
  final List<String> timeSlots;
  final User currentUser;

  const FacilityBookingScreen({
    super.key,
    required this.facility,
    required this.timeSlots,
    required this.currentUser,
  });

  @override
  State<FacilityBookingScreen> createState() => _FacilityBookingScreenState();
}

class _FacilityBookingScreenState extends State<FacilityBookingScreen> {
  //2 states
  DateTime _selectedDate = DateTime.now();
  int? _selectedSlot;


  DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  String _formatDate(DateTime d) => '${d.day}/${d.month}/${d.year}';

  void _selectDate(DateTime date) {
    setState(() {
      _selectedDate = date;
      _selectedSlot = null; //resets the chosen time slot
    });
  }

  void _pickCustomDate() async { // built-in Flutter function
    final picked = await showDatePicker(//open calender
      context: context,
      initialDate: _selectedDate,
      firstDate: _today,                                    
      lastDate: _today.add(const Duration(days: 365)),
    );
    if (picked != null) _selectDate(picked);
  }

  void _confirmBooking() {
    final slot = _selectedSlot;
    if (slot == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ConfirmBookingScreen(
          currentUser: widget.currentUser,
          facilityName: widget.facility['name'].toString(),
          selectedDate: _formatDate(_selectedDate),
          selectedTimeSlot: widget.timeSlots[slot],
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    final name = widget.facility['name'].toString();
    final status = widget.facility['status'].toString();
    final statusColor = widget.facility['statusColor'] as Color;
    final hours = widget.facility['hours'].toString();
    final occupied = widget.facility['occupied'] as int;
    final capacity = widget.facility['capacity'] as int;
    final isFull = occupied >= capacity;

    final tomorrow = _today.add(const Duration(days: 1));
    final isToday = _isSameDay(_selectedDate, _today);
    final isTomorrow = _isSameDay(_selectedDate, tomorrow);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF669CE9),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildStatusCard(status, statusColor, occupied, capacity, hours),
            const SizedBox(height: 24),

            // Date selection
            const Text('Select date for booking',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            //TODO: for select today ....
            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: [
                _dateButton('Today', isToday, () => _selectDate(_today)),
                _dateButton('Tomorrow', isTomorrow, () => _selectDate(tomorrow)),
                _dateButton(
                  (isToday || isTomorrow) ? 'Custom ' : _formatDate(_selectedDate),
                  !isToday && !isTomorrow,   // custom = not today & not tomorrow
                  _pickCustomDate,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Time slots
            const Text('Select Time ',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            for (int i = 0; i < widget.timeSlots.length; i++) _slotTile(i),
            const SizedBox(height: 20),

            // Book button
            ElevatedButton(
              onPressed: (isFull || _selectedSlot == null) ? null : _confirmBooking,
              style: ElevatedButton.styleFrom(
                backgroundColor:   Colors.blue,
                foregroundColor: Colors.white,
                disabledBackgroundColor: const Color(0xFFE2E8F0),
                disabledForegroundColor: const Color(0xFF94A3B8),
                minimumSize: const Size(double.infinity, 54),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: Text(
                isFull ? 'Facility is Full' : 'Book now',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),

      // Simple bottom nav
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          if (index == 0) {
            Navigator.pop(context);
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => UserProfileScreen(currentUser: widget.currentUser),
              ),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }


  Widget _buildStatusCard(
      String status, Color color, int occupied, int capacity, String hours) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFCBD5E1)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(status,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    )),
              ),
              Text('$occupied / $capacity Occupied',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: occupied / capacity,
            minHeight: 6,
            backgroundColor: const Color(0xFFCBD5E1),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
          const SizedBox(height: 10),
          Text('Hours: $hours',
              style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
        ],
      ),
    );
  }

  Widget _dateButton(String label, bool selected, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor:
            selected ? const Color(0xFF669CE9) : const Color(0xFFF1F5F9),
        foregroundColor: selected ? Colors.white : const Color(0xFF334155),
        minimumSize: const Size(96, 42),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ).copyWith(
        elevation: const WidgetStatePropertyAll<double>(0),
      ),
      child: Text(label),
    );
  }

  Widget _slotTile(int index) {
    final isSelected = _selectedSlot == index;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: isSelected ? const Color(0xFFE3F2FD) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: () => setState(() => _selectedSlot = index),
          borderRadius: BorderRadius.circular(16),
          hoverColor: Colors.transparent,
          child: Container(
            height: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF669CE9)
                    : const Color(0xFFE2E8F0),
                width: isSelected ? 2 : 1.2,
              ),
            ),
            child: Text(
              widget.timeSlots[index],
              style: TextStyle(
                color: isSelected
                    ? const Color(0xFF1E3A8A)
                    : const Color(0xFF334155),
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}