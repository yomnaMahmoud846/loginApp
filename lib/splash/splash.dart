import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:run_way/screens/home/home.dart';
import 'package:run_way/screens/logo.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        (MaterialPageRoute(builder: (c) => Home())),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          body: Center(
            child: Column(
              children: [
                Gap(70),
Logo(),
                Gap(330),
                Text(
                  "LOREM IPSUM",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700),
                ),

                Gap(20),
                Text(
                  "lorem ipsum is a dummy text\n         used as placholder",
                  maxLines: 2,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: 0,
          bottom: 270,
          // right: 30,
          left: 40,
          child: Image.asset('images/Group 33677.png', width: 300, height: 300),
        ),
      ],
    );
  }
}
