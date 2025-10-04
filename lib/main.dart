import 'package:currency_converter/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app.dart';
import 'presentation/auth/bloc/auth_bloc.dart';
import 'presentation/home/bloc/currency_bloc.dart';
import 'presentation/trend/bloc/trend_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown, // optional: allow upside-down portrait
  ]);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (_) => AuthBloc()..add(CheckAuthStatus()),
        ),
        BlocProvider<CurrencyBloc>(create: (_) => CurrencyBloc()),
        BlocProvider<TrendBloc>(create: (_) => TrendBloc()),
      ],
      child: const App(),
    );
  }
}
