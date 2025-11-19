import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_clean_architecture/core/constants.dart';
import 'package:flutter_clean_architecture/src/authentication/presentation/bloc/auth_bloc.dart';
import 'package:flutter_clean_architecture/src/authentication/presentation/screens/login_screen/widgets/login_form.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return Stack(
          children: [
            SafeArea(
              child: GestureDetector(
                onTap: () {
                  // Remove focus from all text fields when tapping elsewhere
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                child: Scaffold(
                  body: Container(
                    width: double.infinity,
                    height: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.defaultHorizontalScreenPadding),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.loginTitle,
                          style: Theme.of(context).textTheme.headlineMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.m),
                        Text(
                          AppLocalizations.of(context)!.loginSubtitle,
                          style: Theme.of(context).textTheme.bodyMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        LoginForm(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (state == AuthLoginLoading())
              const Opacity(
                opacity: 0.2,
                child: ModalBarrier(dismissible: false, color: Colors.black),
              ),
            if (state == AuthLoginLoading())
              const Center(
                child: CircularProgressIndicator(),
              ),
          ],
        );
      },
    );
  }
}
