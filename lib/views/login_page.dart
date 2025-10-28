import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytravely_assessment/bloc/auth/auth_bloc.dart';
import 'package:mytravely_assessment/bloc/auth/auth_event.dart';
import 'package:mytravely_assessment/bloc/auth/auth_state.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state is AuthLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is Authenticated) {
            return const Center(child: Text('Redirecting...'));
          }

          if (state is AuthError) {
            return Center(child: Text('Error: ${state.message}'));
          }

          return Center(
            child: ElevatedButton.icon(
              onPressed: () {
                context.read<AuthBloc>().add(SignInRequested());
              },
              icon: const Icon(Icons.login),
              label: const Text("Sign In with Google"),
            ),
          );
        },
      ),
    );
  }
}
