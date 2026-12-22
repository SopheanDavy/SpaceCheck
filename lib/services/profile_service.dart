import '../data/sample_data.dart';
import '../model/user.dart';

class ProfileService {
  ProfileService() : users = List.of(SampleData.sampleUsers);

  final List<User> users;

  User createProfile(String name, {String roomNumber = ''}) {
    final cleanName = name.trim();
    final cleanRoomNumber = roomNumber.trim();

    if (cleanName.isEmpty) {
      throw ArgumentError('Name cannot be empty.');
    }

    if (cleanRoomNumber.isEmpty) {
      throw ArgumentError('Room number cannot be empty.');
    }

    if (users.any((user) => user.name.toLowerCase() == cleanName.toLowerCase())) {
      throw ArgumentError('A profile with this name already exists.');
    }

    final newUser = User(
      id: 'U${users.length + 1}',
      name: cleanName,
      roomNumber: cleanRoomNumber,
    );

    users.add(newUser);
    return newUser;
  }
}