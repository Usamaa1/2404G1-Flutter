import 'package:basicapp/CreateData.dart';
import 'package:basicapp/SplashScreen.dart';
import 'package:basicapp/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: HomeScreen()
      // home: Whatsappscreen(),
      // home: LoginScreen(),
      // home: SignupScreen(),
      // home: SplashScreen(),
      home: CreateData(),

    );
  } 
}
