import 'package:bloc_test/bloc_test.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_unit_test_microsoft_clarity/blocs/auth_bloc.dart';
import 'package:flutter_unit_test_microsoft_clarity/repositories/auth_repository.dart';

void main() {
  group('AuthBloc', () {
    late AuthRepository repo;
    late MockUser user;
    setUp(() {
      user = MockUser(uid: '123', email: 'test@example.com');
      final mockAuth = MockFirebaseAuth(mockUser: user);
      repo = AuthRepository(firebaseAuth: mockAuth);
    });

    blocTest<AuthBloc, AuthState>(
      'emits [Loading, Authenticated] when LoginRequested succeeds',
      build: () => AuthBloc(authRepository: repo),
      act: (bloc) => bloc.add(LoginRequested('test@example.com', 'password')),
      expect: () => [isA<Loading>(), isA<Authenticated>()],
    );
  });
}
