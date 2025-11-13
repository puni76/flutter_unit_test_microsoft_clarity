import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_unit_test_microsoft_clarity/repositories/auth_repository.dart';

void main() {
  test('signInWithEmail returns user when credentials valid', () async {
    final mockUser = MockUser(uid: '123', email: 'a@b.com');
    final mockAuth = MockFirebaseAuth(mockUser: mockUser);
    final repo = AuthRepository(firebaseAuth: mockAuth);

    final user = await repo.signInWithEmail('a@b.com', 'password');
    expect(user, isNotNull);
    expect(user!.email, 'a@b.com');
  });
}
