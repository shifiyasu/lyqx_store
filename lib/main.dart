import 'package:flutter/material.dart';
import 'package:lyqx_store/screens/bottom_navbar_screen.dart';
import 'package:lyqx_store/theme/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LYQX Store',
      theme: DefaultThemeConfig.defaultTheme,
      home: const BottomNavScreen(),
    );
  }
}
