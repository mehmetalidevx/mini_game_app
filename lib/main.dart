import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mini_game_project/screens/home_screen.dart';
import 'package:mini_game_project/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kids Learning Games',
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}
