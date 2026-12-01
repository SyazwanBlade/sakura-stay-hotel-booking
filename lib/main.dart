import 'package:flutter/material.dart';

import 'pages/dashboard_page.dart';
import 'pages/login_page.dart';
import 'pages/room_list_page.dart';
import 'pages/signup_page.dart';
import 'theme.dart';

void main() => runApp(const SakuraStayApp());

class SakuraStayApp extends StatelessWidget {
  const SakuraStayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sakura Stay — Hotel Booking',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      initialRoute: '/login',
      routes: {
        '/': (_) => const LoginPage(),
        '/login': (_) => const LoginPage(),
        '/signup': (_) => const SignupPage(),
        '/dashboard': (_) => const DashboardPage(),
        '/rooms': (_) => const RoomListPage(),
      },
    );
  }
}
