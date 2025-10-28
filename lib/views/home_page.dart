import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytravely_assessment/bloc/auth/auth_bloc.dart';
import 'package:mytravely_assessment/bloc/auth/auth_event.dart';
import 'package:mytravely_assessment/bloc/auth/auth_state.dart';
import 'package:mytravely_assessment/models/user.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is AuthLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is Authenticated) {
          final UserModel user = state.user;
          return Scaffold(
            appBar: AppBar(
              title: Text("Welcome, ${user.name}"),
              actions: [
                IconButton(
                  icon: const Icon(Icons.logout),
                  onPressed: () {
                    context.read<AuthBloc>().add(SignOutRequested());
                  },
                ),
              ],
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(user.photoUrl),
                    radius: 40,
                  ),
                  const SizedBox(height: 10),
                  Text(user.email),
                ],
              ),
            ),
          );
        }

        return const Scaffold(
          body: Center(child: Text("Not authenticated")),
        );
      },
    );
  }
}
