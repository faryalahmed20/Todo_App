import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:login_page/firebase_options.dart';
import 'package:login_page/view/HomePage.dart';
import 'package:login_page/view/Profile.dart';
import 'package:login_page/view/dashboard.dart';
import 'package:login_page/view/login.dart';

import 'view/splash.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); //phle initialize krlo saari cheezain phle yh iss liye important hy k hm main func ko rok rhe hyn
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
    @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
       
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Login(),
    );
  }
}
//intl Package


