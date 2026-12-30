import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_bill/di/service_locator.dart';
import 'package:smart_bill/pages/splash_pages.dart';
import 'package:smart_bill/state/dashboard_bloc.dart';
import 'package:smart_bill/theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<DashboardBloc>(),
      child: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          final baseTheme = state.themeMode == ThemeMode.dark
              ? AppTheme.dark
              : AppTheme.light;
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'SmartBill',
            theme: baseTheme.copyWith(
              textTheme: baseTheme.textTheme.apply(
                fontSizeFactor: state.largeText ? 1.12 : 1,
              ),
            ),
            themeMode: state.themeMode,
            home: const SplashPage(),
          );
        },
      ),
    );
  }
}
