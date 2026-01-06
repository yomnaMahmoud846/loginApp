import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:run_way/screens/customTextfield.dart';
import 'package:run_way/screens/logo.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

TextEditingController username = TextEditingController();
TextEditingController password = TextEditingController();

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          resizeToAvoidBottomInset: true,
          body: Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  ///logo
                  Logo(),
                  Text(
                    "Welcome Back!",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                  ),
                  Gap(10),
                  Text(
                    "Log in to exisiting LOGO account",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.grey.shade500,
                    ),
                  ),
                  Gap(30),

                  ///textfield
                  Customtextfield(
                    text: "Username",
                    icon: Icons.person_2_outlined,
                    controller: username,
                  ),
                  Customtextfield(
                    text: "Password",
                    icon: Icons.lock_person,
                    controller: password,
                  ),

                  ///forget password
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Row(
                      children: [
                        Spacer(),
                        GestureDetector(
                          child: Text(
                            "Forget Password?",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  ///buttom
                  Gap(30),
                  Container(
                    width: 199,
                    height: 53,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey,
                          blurRadius: 80,
                          spreadRadius: 2,
                        ),
                      ],
                      borderRadius: BorderRadius.circular(5),
                      gradient: LinearGradient(
                        colors: [Color(0xff00B0FF), Colors.black45],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "LOG IN",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  ///text
                  Gap(20),
                  Text(
                    "Or Sign in with",
                    style: TextStyle(fontSize: 16, color: Colors.grey.shade900),
                  ),

                  ///comuncation
                  Gap(30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset("images/facebook.png", width: 30, height: 30),
                      Gap(20),
                      Image.asset("images/google.png", width: 30, height: 30),
                      Gap(20),
                      Image.asset("images/apple.png", width: 30, height: 30),
                    ],
                  ),

                  Gap(20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Create an account?",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey.shade800,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Gap(6),
                      Text(
                        "Sign Up",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 0,
          right: 20,
          child: SvgPicture.asset("images/Rectangle 12.svg"),
        ),

        Positioned(top: 0, child: SvgPicture.asset("images/Rectangle 11.svg")),
      ],
    );
  }
}
