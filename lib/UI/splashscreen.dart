import 'dart:async';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:diaryapp/UI/home/home.dart';
import 'package:diaryapp/UI/login.dart';
import 'package:diaryapp/viewModel/viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      checkStatus(); // Safe to call async function here
    });
  }

  void checkStatus() async {
    await context.read<Viewmodel>().loadUserData();
    // ignore: use_build_context_synchronously
    final remember = context.read<Viewmodel>().rememberMe;
    await Future.delayed(Duration(seconds: 3));
    if (remember == true) {
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => Home(),
          transitionDuration: Duration(seconds: 1),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0); // from right
            const end = Offset.zero;
            var tween = Tween(
              begin: begin,
              end: end,
            ).chain(CurveTween(curve: Curves.easeInOut));

            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
        ),
      );
    } else {
      remove();
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => Login(),
          transitionDuration: Duration(seconds: 1),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0); // from right
            const end = Offset.zero;
            var tween = Tween(
              begin: begin,
              end: end,
            ).chain(CurveTween(curve: Curves.easeInOut));

            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF8EC5FC), Color(0xFFE0C3FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedTextKit(
                  animatedTexts: [
                    RotateAnimatedText(
                      "Diary",
                      textStyle: TextStyle(fontSize: 32),
                    ),
                  ],
                ),
                AnimatedTextKit(
                  animatedTexts: [
                    WavyAnimatedText(
                      "App",
                      textStyle: TextStyle(fontSize: 32, color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void remove() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    sp.remove('listData');
  }
}
