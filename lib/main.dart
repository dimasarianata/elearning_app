import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:device_preview/device_preview.dart';

import 'providers/theme_provider.dart';
import 'providers/attendance_provider.dart';

import 'pages/login_page.dart';
import 'pages/main_page.dart';
import 'services/auth_service.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AttendanceProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, theme, _) {
          return MaterialApp(
            useInheritedMediaQuery: true,
            locale: DevicePreview.locale(context),
            builder: DevicePreview.appBuilder,

            debugShowCheckedModeBanner: false,
            themeMode: theme.themeMode,

            theme: ThemeData(
              brightness: Brightness.light,
              colorSchemeSeed: Colors.indigo,
              useMaterial3: true,
            ),

            darkTheme: ThemeData(
              brightness: Brightness.dark,
              colorSchemeSeed: Colors.indigo,
              useMaterial3: true,
            ),

            home: FutureBuilder(
              future: AuthService.isLogin(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Scaffold(
                    body: Center(child: CircularProgressIndicator()),
                  );
                }

                return snapshot.data == true
                    ? const MainPage()
                    : const LoginPage();
              },
            ),
          );
        },
      ),
    );
  }
}