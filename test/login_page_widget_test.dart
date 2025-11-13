import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_unit_test_microsoft_clarity/blocs/auth_bloc.dart';
import 'package:flutter_unit_test_microsoft_clarity/repositories/auth_repository.dart';
import 'package:flutter_unit_test_microsoft_clarity/ui/login_page.dart';

void main() {
  testWidgets('LoginPage shows fields and button', (tester) async {
    final mockUser = MockUser(uid: '1', email: 'a@b.com');
    final mockAuth = MockFirebaseAuth(mockUser: mockUser);
    final repo = AuthRepository(firebaseAuth: mockAuth);

    await tester.pumpWidget(
      MaterialApp(
        home: RepositoryProvider<AuthRepository>.value(
          value: repo,
          child: BlocProvider(
            create: (_) => AuthBloc(authRepository: repo),
            child: LoginPage(),
          ),
        ),
      ),
    );

    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.text('Login'), findsOneWidget);
  });
}
