//TODO: 1 create user class

class User {
  final String id;
  final String name;

  static int minNameLength = 3;
  static int maxNameLength = 20;

  User({required this.id, required this.name}) {
    String cleanName = name.trim();
    if (cleanName.isEmpty) {
      throw ArgumentError("name is not should be empty");
    }
    if (cleanName.length < 3) {
      throw ArgumentError("name must at leas 3 characters");
    }
    if (cleanName.length < 20) {
      throw ArgumentError("Name must be under 20 characters");
    }
  }
}

//for error name
