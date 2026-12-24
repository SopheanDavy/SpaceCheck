// lib/services/profile_service.dart
import '../data/sample_data.dart';
import '../model/user.dart';

class ProfileService {
  //Singleton ,Only ONE object of this class exists in the whole app.
                                           //create it by calling the private constructor _internal()
  static final ProfileService _instance = ProfileService._internal();
  //A factory constructor is special. It does not have to make a new object. It can return an old one.
  factory ProfileService() => _instance;
  ProfileService._internal() : users = List.of(SampleData.sampleUsers);

  final List<User> users;

  bool isRoomNumberAvailable(String roomNumber) {
    final cleanRoomNumber = roomNumber.trim();
    return cleanRoomNumber.isNotEmpty &&
        !users.any(
          (user) =>
              user.roomNumber.trim().toLowerCase() ==
              cleanRoomNumber.toLowerCase(),
        );
  }

  User createProfile(String name, {required String roomNumber}) {
    final cleanName = name.trim();
    final cleanRoomNumber = roomNumber.trim();

    if (cleanName.isEmpty) {
      throw ArgumentError('Name cannot be empty.');
    }

    if (cleanRoomNumber.isEmpty) {
      throw ArgumentError('Room ID cannot be empty.');
    }

    if (!isRoomNumberAvailable(cleanRoomNumber)) {
      throw ArgumentError('A profile with this room ID already exists.');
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
