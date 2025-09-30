import 'package:app_umaee/routes/route.dart';
import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App UMAEE',
      initialRoute: 'login',
      routes: getApplicationRoutes(),
    );
  }
}
