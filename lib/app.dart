import 'package:flutter/material.dart';
import 'theme/colors.dart';
import 'screens/welcome_screen.dart';

class SchoolTourApp extends StatelessWidget {
  const SchoolTourApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'School Tour',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: navy, useMaterial3: true),
        home: const WelcomeScreen(),
      );
}
