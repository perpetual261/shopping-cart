import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_cart/models/shop.dart';
import 'package:shopping_cart/pages/intropage.dart';

import 'pages/menupage.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (context) => Shop(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const IntroPage(),
      routes: {
        '/intropage': (context) => const IntroPage(),
        // '/menupage': (context) => const MenuPage(),
      },
    );
  }
}
