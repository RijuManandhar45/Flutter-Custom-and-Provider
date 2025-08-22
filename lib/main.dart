import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_app/counter_provider.dart';
import 'package:provider_app/login/login_page.dart';
import 'package:provider_app/login/login_provider.dart';
import 'package:provider_app/login/signup_page.dart';
import 'package:provider_app/loginAuth/login_auth_page.dart';
import 'package:provider_app/loginAuth/login_auth_provider.dart';
import 'package:provider_app/taskapp/task_app.dart';
import 'package:provider_app/taskapp/task_provider.dart';

void main() {
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(
      create: (context) => CounterProvider(),
    ),
    ChangeNotifierProvider(create: (context) => TaskProvider()),
    ChangeNotifierProvider(create: (context) => LoginProvider()),
    ChangeNotifierProvider(create: (context) => LoginAuthProvider()),
  ], child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginAuthPage(),
    );
  }
}
