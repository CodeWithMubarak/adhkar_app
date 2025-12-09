import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'أذكار المسلم',
      theme: ThemeData(
        fontFamily:
            'Amiri', // This will apply if font is available, else fallback
        primarySwatch: Colors.blue,
        primaryColor: const Color(0xFF1E88E5),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
    );
  }
}
