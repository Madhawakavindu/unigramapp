import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:unigram/responsive/mobile_screen_layout.dart';
import 'package:unigram/responsive/responsive_layout_screen.dart';
import 'package:unigram/responsive/web_screen_layout.dart';
import 'package:unigram/utils/colors.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Good practice, safe to add
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Optional: removes debug banner
      title: 'Unigram',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: mobileBackgroundColor,
      ),
      home: const ResponsiveLayout(
        webScreenLayout: WebScreenLayout(),
        mobileScreenLayout: MobileScreenLayout(),
      ),
    );
  }
}
