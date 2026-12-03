import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:login_page/view/splash.dart';
import 'HomePage.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final FocusNode emailFocus = FocusNode();
  final FocusNode passFocus = FocusNode();
  bool isObscure = true;
  bool isTapped = false;
  void iconbutton() {
    setState(() {
      isObscure = !isObscure;
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var keyboardopen = MediaQuery.of(context).viewInsets.bottom;
    bool iskeyboardopen = keyboardopen > 0;
    return Scaffold(
      resizeToAvoidBottomInset: false,

      backgroundColor: Colors.black,

      body: SingleChildScrollView(
        physics: iskeyboardopen
            ? BouncingScrollPhysics()
            : NeverScrollableScrollPhysics(),

        scrollDirection: Axis.vertical,
        child: Container(
          constraints: BoxConstraints(minHeight: height, minWidth: width),
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.topRight,
              colors: [
                const Color.fromARGB(255, 219, 130, 219).withValues(alpha: 0.5),
                const Color.fromARGB(255, 68, 8, 77).withValues(alpha: 0.5),
                const Color.fromARGB(255, 63, 62, 62).withValues(alpha: 0.5),
              ],
              stops: [0.0, 0.5, 1.0],
            ),
          ),
          child: Column(
            children: [
              const SizedBox(height: 70),

              SafeArea(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.task_alt_outlined,
                      color: const Color.fromARGB(255, 146, 18, 169),
                    ),
                    Text(
                      //
                      "DSTP-Todo",
                      // style: TextStyle(

                      //   color: Colors.white,
                      //   fontSize: 27,
                      //   fontWeight: FontWeight.bold,
                      // ),
                      style: GoogleFonts.plusJakartaSans(
                        color: Colors.white,
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              Text(
                "Welcome Back",
                style: TextStyle(color: Colors.white, fontSize: 25),
              ),
              Text(
                "SignIn to continue your journey",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              const SizedBox(height: 50),

              Container(
                decoration: BoxDecoration(
                  boxShadow: emailFocus.hasFocus
                      ? [
                          BoxShadow(
                            blurRadius: 9,
                            spreadRadius: 0.9,
                            color: Colors.grey,
                          ),
                        ]
                      : null,
                ),
                child: TextField(
                  textInputAction: TextInputAction.next,
                  focusNode: emailFocus,
                  onTap: () {
                    emailFocus.requestFocus(emailFocus);
                    emailFocus.hasFocus;
                    // FocusScope.of(context).re
                    setState(() {});
                  },
                  onTapOutside: (event) {
                    emailFocus.unfocus;

                    setState(() {});
                  },
                  controller: emailController,
                  style: TextStyle(fontSize: 23, color: Colors.white),
                  decoration: InputDecoration(
                    labelText: "Enter your Email",
                    labelStyle: TextStyle(
                      color: const Color.fromARGB(255, 239, 232, 232),
                      fontSize: 23,
                    ),
                    hintText: "abc@gmail.com",
                    hintStyle: TextStyle(color: Colors.white, fontSize: 20),
                    prefixIcon: Icon(
                      Icons.email,
                      size: 20,
                      color: Colors.white,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white, width: 2),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white, width: 2),
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),

              //Password Field
              Container(
                decoration: BoxDecoration(
                  boxShadow: passFocus.hasFocus
                      ? [
                          BoxShadow(
                            blurRadius: 9,
                            spreadRadius: 0.9,
                            color: Colors.grey,
                          ),
                        ]
                      : null,
                ),

                child: TextField(
                  onTap: () {
                    FocusScope.of(context).nextFocus();
                  },

                  controller: passwordController,
                  obscureText: isObscure,
                  style: TextStyle(fontSize: 23, color: Colors.white),
                  decoration: InputDecoration(
                    labelText: "Enter your Password",
                    labelStyle: TextStyle(
                      color: const Color.fromARGB(255, 239, 232, 232),
                      fontSize: 23,
                    ),
                    hintText: "Enter a strong Password",
                    hintStyle: TextStyle(color: Colors.white, fontSize: 20),
                    prefixIcon: Icon(Icons.lock, size: 20, color: Colors.white),
                    suffixIcon: IconButton(
                      onPressed: (iconbutton),

                      icon: Icon(
                        isObscure ? Icons.visibility : Icons.visibility_off,
                        color: Colors.white,
                      ),
                    ),

                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white, width: 2),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white, width: 2),
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "Forget Password",
                  style: TextStyle(color: Colors.white),
                  textAlign: TextAlign.right,
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF9C77E5), Color(0xFF7251C3)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: ElevatedButton(
                    onPressed: () async {
                      isTapped = false;
                      await Future.delayed(const Duration(seconds: 2));
                      setState(() {});

                      FocusScope.of(context).unfocus();
                      if (emailController.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Email is empty"),
                            backgroundColor: Colors.red,
                          ),
                        );
                      } else if (passwordController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("password field is empty"),
                            backgroundColor: Colors.red,
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Button is clicked"),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },

                    child: isTapped
                        ? CircularProgressIndicator()
                        : const Text(
                            'LOGIN',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color.fromARGB(255, 16, 16, 16),
                              letterSpacing: 1,
                            ),
                          ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account ?",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  InkWell(
                    onTap: () {
                      var myroute = MaterialPageRoute(
                        builder: (context) {
                          return Splash();
                        },
                      );
                      // Navigator.push(context, myroute);
                      Navigator.pushReplacement(context, myroute);
                    },
                    child: const Text(
                      "Signup",
                      style: TextStyle(
                        color: Colors.purpleAccent,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
