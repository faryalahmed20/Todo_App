import 'package:flutter/material.dart';
import 'package:login_page/constants/colors.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bottomSheetBgColor,

      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 69, 39, 119),
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Padding(
              padding: EdgeInsets.all(40),
              child: CircleAvatar(
                radius: 40,
                backgroundImage: AssetImage("asset/image.jpg"),
              ),
            ),

            Text(
              "Faryal Ahmed",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "Grade 8 . Section B",
              style: TextStyle(color: AppColors.fabIconColor),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(4),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.fabIconColor,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Text(
                            "12",
                            style: TextStyle(
                              color: AppColors.fabIconColor,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Quizzes",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.fabIconColor,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(4),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.fabIconColor,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Text(
                            "82%",
                            style: TextStyle(
                              color: AppColors.fabIconColor,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Avg Score",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.fabIconColor,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(4),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.fabIconColor,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Text(
                            "#5",
                            style: TextStyle(
                              color: AppColors.fabIconColor,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Class Rank",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.fabIconColor,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.fabIconColor, width: 2),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: EdgeInsets.all(20),
              margin: EdgeInsets.all(10),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.email, color: AppColors.fabIconColor),
                      Text(
                        " Email",
                        style: TextStyle(
                          color: AppColors.fabIconColor,
                          fontSize: 20,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "Faryal@gmail.com",
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          color: AppColors.fabIconColor,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                  Divider(),
                  Row(
                    children: [
                      Icon(Icons.school, color: AppColors.fabIconColor),
                      Text(
                        " School",
                        style: TextStyle(
                          color: AppColors.fabIconColor,
                          fontSize: 20,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "City Public School",
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          color: AppColors.fabIconColor,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                  Divider(),
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_month_outlined,
                        color: AppColors.fabIconColor,
                      ),
                      Text(
                        " Joined",
                        style: TextStyle(
                          color: AppColors.fabIconColor,
                          fontSize: 20,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "March 2026",
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          color: AppColors.fabIconColor,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(20),
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.fabIconColor, width: 2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        "Actions",
                        style: TextStyle(
                          color: AppColors.fabIconColor,
                          fontSize: 25,
                        ),
                      ),
                    ],
                  ),
                  Divider(),
                  Row(
                    children: [
                      Icon(Icons.notifications, color: AppColors.fabIconColor),
                      Text(
                        "  Notifications",
                        style: TextStyle(
                          color: AppColors.fabIconColor,
                          fontSize: 20,
                        ),
                      ),
                      Spacer(),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: AppColors.fabIconColor,
                      ),
                    ],
                  ),
                  Divider(),
                  Row(
                    children: [
                      Icon(Icons.logout, color: AppColors.cancelIconColor),
                      Text(
                        "  Log out",
                        style: TextStyle(
                          color: AppColors.cancelIconColor,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      
    );
  }
}
