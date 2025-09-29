import 'package:assignment_4_screen/features/home/presentation/pages/home_page.dart';
import 'package:assignment_4_screen/features/mixer/presentation/pages/mixer_page.dart';
import 'package:assignment_4_screen/features/mixer_plan/presentation/pages/mixer_plan_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomePage(),
    );
  }
}
