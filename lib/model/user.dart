//TODO: 1 create user class
enum UserRole { resident, manager }

class User {
  final String id;
  final String name;
  final UserRole role;

  User({required this.id, required this.name, required this.role});

  
}
