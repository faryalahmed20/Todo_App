import 'package:flutter/material.dart';
import 'package:login_page/constants/colors.dart';
import 'package:login_page/view/HomePage.dart';
import 'package:login_page/view/Profile.dart';

class DashboradScreen extends StatefulWidget {

  const DashboradScreen({super.key});

  @override
  State<DashboradScreen> createState() => _DashboradScreenState();
}

class _DashboradScreenState extends State<DashboradScreen> {
   List<Widget> myScreenList = [Homepage(),Profile()];

  int myScreenIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.taskCardBgColor,
      body: myScreenList[myScreenIndex] ,
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index){
          myScreenIndex= index;
          setState(() {

          });

        },
        backgroundColor: AppColors.appbarColor,
        selectedItemColor: AppColors.primaryBtnTextColor,
        unselectedItemColor: AppColors.secondaryText,
        currentIndex: myScreenIndex,
        items: [

        BottomNavigationBarItem(icon: Icon(Icons.home),label: 'Home',),
        BottomNavigationBarItem(icon: Icon(Icons.person),label: 'Profile'),
      ]),
    );
  }
}


