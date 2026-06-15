import 'package:flutter/material.dart';
import 'package:soccer/views/splash/splash_view.dart';

void main() {
  runApp(const SoccerAp());
}

class SoccerAp extends StatelessWidget {
  const SoccerAp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Soccer App",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SplashView(),
    );
  }
}
