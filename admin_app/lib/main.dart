import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:recipe_admin_app/screens/authscreens/loginscreen.dart';
import 'package:recipe_admin_app/screens/home/addrecipe.dart';

import 'package:recipe_admin_app/screens/home/homescreen.dart';
import 'package:recipe_admin_app/screens/home/updaterecipe.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(const RecipeAppAdmin());
}

class RecipeAppAdmin extends StatelessWidget {
  const RecipeAppAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primaryColor: const Color(0xFF009688),
        scaffoldBackgroundColor: Colors.white,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00897B),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(0),
            ),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: const Color(0xFF00796B)),
        ),
      ),
      home: const AuthCheck(),
      debugShowCheckedModeBanner: false,
      routes: {
        // '/': (context) => HomeScreen(),
        '/loginscreen': (context) => LoginScreen(),
        '/addscreen': (context) => AddRecipe(),
        '/homescreen': (context) => HomeScreen(),
        '/searchscreen': (context) => SearchBar(),
        '/updaterecipe': (context) => Updaterecipe(),
      },
    );
  }
}

class AuthCheck extends StatelessWidget {
  const AuthCheck({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasData) {
          return HomeScreen();
        } else {
          return LoginScreen();
        }
      },
    );
  }
}
