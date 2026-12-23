import 'package:flutter_test/flutter_test.dart';
import 'package:space_check/services/profile_service.dart';

void main() {
  test('rejects a room ID that already belongs to a profile', () {
    final service = ProfileService();
    final userCount = service.users.length;

    expect(
      () => service.createProfile('New User', roomNumber: '301'),
      throwsA(isA<ArgumentError>()),
    );
    expect(service.users, hasLength(userCount));
  });
}
