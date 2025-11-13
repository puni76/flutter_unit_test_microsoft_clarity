// lib/ui/home_page.dart
import 'package:clarity_flutter/clarity_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/auth_bloc.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final user = (context.read<AuthBloc>().state as Authenticated).user;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => context.read<AuthBloc>().add(LogoutRequested()),
          ),
        ],
      ),
      body: Center(
        child: Column(
          children: [
            Text('Welcome ${user.email}'),
            ElevatedButton(
              onPressed: () {
                // send a custom event to Clarity (if you want custom events)
                Clarity.setCustomTag('exampleButtonClicked', 'true');
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Tracked event')));
              },
              child: const Text('Track Example Event'),
            ),
          ],
        ),
      ),
    );
  }
}
