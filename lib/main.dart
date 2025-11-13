// lib/main.dart
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_unit_test_microsoft_clarity/ui/auth_page.dart';

import 'blocs/auth_bloc.dart';
import 'firebase_options.dart';
import 'repositories/auth_repository.dart';
import 'ui/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  /*  await Clarity.initialize(
    projectId: 'YOUR_CLARITY_PROJECT_ID',
    logLevel: LogLevel.verbose,
  );*/

  runApp(MyApp(authRepository: AuthRepository()));
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepository;
  const MyApp({super.key, required this.authRepository});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: authRepository,
      child: BlocProvider(
        create: (_) =>
            AuthBloc(authRepository: authRepository)..add(AppStarted()),
        child: const MaterialApp(home: AuthGate()),
      ),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is Loading)
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        if (state is Authenticated) return HomePage();
        return const AuthPage(); // login/register
      },
    );
  }
}
