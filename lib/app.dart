// lib/app/app.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../features/auth/viewmodel/auth_viewmodel.dart';
import '../features/auth/view/login_screen.dart';
import '../features/auth/view/signup_screen.dart';
import '../features/profile/view/profile_screen.dart';
import '../data/repositories/auth_repository_impl.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthViewModel>(
          create: (_) => AuthViewModel(AuthRepositoryImpl())..init(),
        ),
      ],
      child: MaterialApp(
        title: 'Firebase Auth App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          useMaterial3: true,
        ),
        // Auth gate: routes based on status
        home: const _AuthGate(),
        routes: {
          '/login': (_) => const LoginScreen(),
          '/signup': (_) => const SignupScreen(),
          '/profile': (_) => const ProfileScreen(),
        },
      ),
    );
  }
}

/// Listens to AuthViewModel and navigates accordingly.
class _AuthGate extends StatelessWidget {
  const _AuthGate();

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthViewModel>(
      builder: (context, vm, _) {
        // Show loading spinner while checking persisted session
        if (vm.status == AuthStatus.idle || vm.status == AuthStatus.loading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Navigate reactively after login/logout without nested navigators
        if (vm.status == AuthStatus.authenticated) {
          return const ProfileScreen();
        }

        return const LoginScreen();
      },
    );
  }
}
