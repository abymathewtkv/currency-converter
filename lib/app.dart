import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'config/routes.dart';
import 'config/theme.dart';
import 'presentation/auth/bloc/auth_bloc.dart';
import 'presentation/home/pages/home_page.dart';
import 'presentation/trend/bloc/trend_bloc.dart';
import 'presentation/home/bloc/currency_bloc.dart';

class App extends StatelessWidget {
  const App({super.key});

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
      child: MaterialApp(
        title: 'Currency Converter',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        initialRoute: Routes.splash,
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case Routes.home:
              return PageRouteBuilder(
                settings: settings,
                pageBuilder: (_, __, ___) => const HomePage(),
                transitionsBuilder: (_, animation, __, child) {
                  final offsetAnimation = Tween<Offset>(
                    begin: const Offset(1.0, 0.0),
                    end: Offset.zero,
                  ).animate(animation);

                  return SlideTransition(
                    position: offsetAnimation,
                    child: FadeTransition(opacity: animation, child: child),
                  );
                },
              );

            default:
              return AppRoutes.onGenerateRoute(settings);
          }
        },
      ),
    );
  }
}
