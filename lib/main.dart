import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_clean_architecture/core/dependency_injection.dart';
import 'package:flutter_clean_architecture/core/environments/environment.dart';
import 'package:flutter_clean_architecture/src/authentication/presentation/screens/auth_wrapper.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_clean_architecture/src/authentication/presentation/bloc/auth_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final envFile = kReleaseMode ? ".env.production" : ".env.development";
  await dotenv.load(fileName: envFile);

  const String environment = String.fromEnvironment(
    'ENVIRONMENT',
    defaultValue: kReleaseMode ? Environment.prod : Environment.dev,
  );
  Environment().initConfig(environment);

  setup();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitUp],
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: BlocProvider(
            create: (_) => getIt<AuthBloc>(), child: const AuthWrapper()),
      ),
    );
  }
}
