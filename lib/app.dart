import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'utils/theme.dart';
import 'providers/theme_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ReflectifyApp extends StatefulWidget {
  const ReflectifyApp({super.key});

  @override
  State<ReflectifyApp> createState() => _ReflectifyAppState();
}

class _ReflectifyAppState extends State<ReflectifyApp> {
  bool _seenOnboarding = false;

  @override
  void initState() {
    super.initState();
    _loadSeenOnboarding();
  }

  Future<void> _loadSeenOnboarding() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _seenOnboarding = prefs.getBool('seenOnboarding') ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: 'Reflectify',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: themeProvider.currentTheme,
      home: _seenOnboarding ? const HomeScreen() : const OnboardingScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
