import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task2/controllers/auth_controller.dart';
import 'package:task2/controllers/home_controller.dart';
import 'package:task2/controllers/products_controller.dart';
import 'package:task2/controllers/user_controller.dart';
import 'package:task2/screens/list_of_user.dart';
//import 'package:task2/screens/login_screen.dart';
import 'package:task2/screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthController>(
          create: (context) => AuthController(),
        ),
        ChangeNotifierProvider<HomeController>(
          create: (context) => HomeController(),
        ),
        ChangeNotifierProvider<ProductController>(
          create: (context) => ProductController(),
        ),
        ChangeNotifierProvider<UserController>(
          create: (context) => UserController(),)
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
      ),
    );
  }
}
