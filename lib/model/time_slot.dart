class TimeSlot {
  final String id;
  final int startHour; 
  final int endHour;   

  TimeSlot({
    required this.id,
    required this.startHour,
    required this.endHour,
  });

  String get label => '$startHour:00 - $endHour:00';
}