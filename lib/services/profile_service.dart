import '../model/user.dart';

class ProfileService {
  final List<User> users =[];
  User createProfile(String name, {String roomNumber = ''}) {
    String cleanName = name.trim();
    // Check that the name is not already used
    for (var user in users) {
      if (user.name.toLowerCase() == cleanName.toLowerCase()) {
        throw ArgumentError('This name is already has');
      }
    }
    // The User constructor 
    User newUser = User(
      id: 'U${users.length + 1}',
      name: cleanName,
      roomNumber: roomNumber,
    );

    users.add(newUser);
    return newUser;
  }
}