import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/src/authentication/presentation/screens/login_screen/login_screen.dart';
import 'package:flutter_clean_architecture/src/authentication/presentation/bloc/auth_bloc.dart';

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  void _addAuthEvent(BuildContext context, AuthEvent event) {
    BlocProvider.of<AuthBloc>(context).add(event);
  }

  @override
  void initState() {
    super.initState();
    _addAuthEvent(context, const GetUserEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(builder: (context, state) {
      if (state is AuthLoading) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      } else if (state is Authenticated) {
        return const Center(child: Text('Authenticated'));
      } else {
        return const LoginScreen();
      }
    });
  }
}
