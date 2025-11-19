import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_clean_architecture/core/constants.dart';
import 'package:flutter_clean_architecture/core/form_validators.dart';
import 'package:flutter_clean_architecture/src/authentication/presentation/bloc/auth_bloc.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _addAuthEvent(BuildContext context, AuthEvent event) {
    BlocProvider.of<AuthBloc>(context).add(event);
  }

  void _onLoginPressed() {
    if (_formKey.currentState!.validate()) {
      _addAuthEvent(
        context,
        LoginEvent(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        ),
      );
    }
  }

  String errorMessage = '';

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is AuthError) {
          // Laravel return a 422 status code for validation errors
          if (state.statusCode == 401 || state.statusCode == 422) {
            errorMessage =
                AppLocalizations.of(context)!.loginInvalidCredentialsError;
          } else {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content:
                        Text('${state.message} (Code: ${state.statusCode})')),
              );
            });
          }
        }
        return Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  label: Text(AppLocalizations.of(context)!.inputEmailLabel),
                  hintText: AppLocalizations.of(context)!.inputEmailHint,
                  hintStyle: const TextStyle(
                      color: Colors.grey, fontSize: AppFontSize.xs),
                  border: const OutlineInputBorder(
                      borderRadius:
                          BorderRadius.all(Radius.circular(AppRadius.m))),
                ),
                validator: (value) {
                  return FormValidators.validateEmail(
                      input: value, context: context);
                },
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: AppSpacing.m),
              TextFormField(
                controller: _passwordController,
                decoration: InputDecoration(
                  label: Text(AppLocalizations.of(context)!.inputPasswordLabel),
                  hintText: AppLocalizations.of(context)!.inputPasswordHint,
                  hintStyle: const TextStyle(
                      color: Colors.grey, fontSize: AppFontSize.xs),
                  border: const OutlineInputBorder(
                      borderRadius:
                          BorderRadius.all(Radius.circular(AppRadius.m))),
                ),
                obscureText: true,
                validator: (value) {
                  return FormValidators.validateNonNullableText(
                      input: value, context: context);
                },
              ),
              state is AuthError && errorMessage.isNotEmpty
                  ? Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.m),
                      child: Text(
                        errorMessage,
                        style: const TextStyle(
                            color: Colors.red, fontSize: AppFontSize.s),
                      ),
                    )
                  : const SizedBox.shrink(),
              const SizedBox(height: AppSpacing.l),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton(
                  onPressed: _onLoginPressed,
                  child: Text(AppLocalizations.of(context)!.loginButton),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
