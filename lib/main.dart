import 'package:flutter/material.dart';
import 'di/injectable.dart';
import 'ui/home_screen.dart';
import 'ui/detail_screen.dart';

void main() {
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bond App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/detail': (context) {
          final isin = ModalRoute.of(context)?.settings.arguments as String;
          return DetailScreen(isin: isin);
        },
      },
    );
  }
}
