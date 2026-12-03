import 'package:flutter/material.dart';
import 'package:login_page/constants/colors.dart';
import 'package:login_page/view/HomePage.dart';
import 'package:login_page/view/dashboard.dart';
import 'package:login_page/view/login.dart';


class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
   @override
  void initState() {
    initCalled();
    super.initState();
  }
  Future<void> initCalled() async {
    await Future.delayed(Duration(seconds: 2));
    var route = MaterialPageRoute(builder: ((context)=> DashboradScreen()));
    Navigator.pushReplacement(context, route);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("DSTP TODO", style: TextStyle(color: AppColors.fabIconColor,fontSize: 24,fontWeight: FontWeight.bold),),
            CircularProgressIndicator(
              color: AppColors.fabIconColor,
            ),
          ],
        ),
      ),
    );
  }
}
