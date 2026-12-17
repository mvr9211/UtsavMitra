/*

import 'dart:async';

import 'package:flutter/material.dart';

import 'auth_wrapper.dart'; // Change path if required

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> _logoAnimation;
  late Animation<double> _textAnimation;
  late Animation<double> _templeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _logoAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.45, curve: Curves.easeOutBack),
    );

    _textAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.35, 0.75, curve: Curves.easeIn),
    );

    _templeAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.70, 1.0, curve: Curves.easeIn),
    );

    _controller.forward();

    Timer(const Duration(milliseconds: 2200), () {
     /*Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AuthWrapper()),
      );*/
      if (!mounted) return;

Navigator.of(context).pushReplacement(
  PageRouteBuilder(
    transitionDuration: const Duration(milliseconds: 600),
    pageBuilder: (_, __, ___) => const AuthWrapper(),
    transitionsBuilder: (
      context,
      animation,
      secondaryAnimation,
      child,
    ) {
      return FadeTransition(
        opacity: animation,
        child: child,
      );
    },
  ),
);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
/*
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF57C00), Color(0xFFFB8C00), Color(0xFFFFF8E1)],
          ),
        ),

        child: SafeArea(
          child: Stack(
            children: [
              //------------------------------------------
              // Main Content
              //------------------------------------------
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    //----------------------------------
                    // Logo
                    //----------------------------------
                    FadeTransition(
                      opacity: _logoAnimation,
                      child: ScaleTransition(
                        scale: Tween<double>(
                          begin: 0.80,
                          end: 1.0,
                        ).animate(_logoAnimation),

                        child: Image.asset(
                          "assets/images/ganesh_logo.png",
                          height: 180,
                          filterQuality: FilterQuality.high,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    //----------------------------------
                    // App Name
                    //----------------------------------
                    FadeTransition(
                      opacity: _textAnimation,
                      child: Text(
                        "UtsavMitra",
                        style: TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF6D1B00),
                          letterSpacing: 1,
                          shadows: [
                            Shadow(
                              blurRadius: 12,
                              color: Colors.orange.withOpacity(0.35),
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    FadeTransition(
                      opacity: _textAnimation,
                      child: const Text(
                        "Ganesh Utsav Management System",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              //------------------------------------------
              // Temple
              //------------------------------------------
              Align(
                alignment: Alignment.bottomCenter,
                child: FadeTransition(
                  opacity: _templeAnimation,
                  child: Image.asset(
                    "assets/images/temple.png",
                    width: MediaQuery.of(context).size.width,
                    fit: BoxFit.fitWidth,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
*/
@override
Widget build(BuildContext context) {
  return Scaffold(
    body: Container(
      width: double.infinity,
      height: double.infinity,

      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
  Color(0xFFFF9800),
  Color(0xFFFFB74D),
  Color(0xFFFFE0B2),
  Color(0xFFFFF8E1),
],
          stops: [
            0.0,
            0.28,
            0.65,
            1.0,
          ],
        ),
      ),

      child: SafeArea(
        child: Stack(
          children: [

            //----------------------------------
            // Main Content
            //----------------------------------

            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  const SizedBox(height: 30),

                  // Logo comes in Part 2

                  //const SizedBox(height: 220),
                  FadeTransition(
  opacity: _logoAnimation,
  child: ScaleTransition(
    scale: Tween<double>(
      begin: 0.85,
      end: 1.0,
    ).animate(_logoAnimation),

    child: Stack(
      alignment: Alignment.center,
      children: [

        //---------------------------------
        // Glow
        //---------------------------------

        Container(
          width: 240,
          height: 240,

          decoration: BoxDecoration(
            shape: BoxShape.circle,

            boxShadow: [
              BoxShadow(
                color: Colors.orange.withOpacity(0.30),
                blurRadius: 70,
                spreadRadius: 20,
              ),
            ],
          ),
        ),

        //---------------------------------
        // White Circle
        //---------------------------------

        Container(
          width: 220,
          height: 220,

          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,

            border: Border.all(
              color: const Color(0xFFFFB74D),
              width: 3,
            ),
          ),
        ),

        //---------------------------------
        // Ganesh Logo
        //---------------------------------

        Image.asset(
          "assets/images/ganesh_logo.png",
          height: 135,
          filterQuality: FilterQuality.high,
        ),
      ],
    ),
  ),
),

const SizedBox(height: 40),

                  // Title comes in Part 3
                  FadeTransition(
  opacity: _textAnimation,
  child: ShaderMask(
    shaderCallback: (bounds) {
      return const LinearGradient(
        colors: [
          Color(0xFFFF6D00),
          Color(0xFFD84315),
          Color(0xFF5D1A1A),
        ],
      ).createShader(bounds);
    },
    blendMode: BlendMode.srcIn,
    child: const Text(
      "UtsavMitra",
      style: TextStyle(
        fontSize: 48,
        fontWeight: FontWeight.w900,
        letterSpacing: 0.5,
      ),
    ),
  ),
),

const SizedBox(height: 18),

FadeTransition(
  opacity: _textAnimation,
  child: Container(
    width: 220,
    height: 2,
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [
          Colors.transparent,
          Color(0xFFFF6D00),
          Colors.transparent,
        ],
      ),
      borderRadius: BorderRadius.circular(10),
    ),
  ),
),

const SizedBox(height: 18),

FadeTransition(
  opacity: _textAnimation,
  child: const Text(
    "Celebrate Together • Manage Better",
    textAlign: TextAlign.center,
    style: TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.w500,
  color: Colors.black54,
  letterSpacing: 1.2,
),
  ),
),

const SizedBox(height: 22),

FadeTransition(
  opacity: _textAnimation,
  child: Container(
  width: 70,
  height: 4,
  decoration: BoxDecoration(
    color: const Color(0xFFFF9800),
    borderRadius: BorderRadius.circular(20),
  ),
),
),

                ],
              ),
            ),

            //----------------------------------
            // Bottom Temple comes later
            //----------------------------------
            //----------------------------------
// Bottom Waves
//----------------------------------

Align(
  alignment: Alignment.bottomCenter,
  child: Container(
    height: 170,
    width: double.infinity,
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFFFFCC80),
          Color(0xFFFFB74D),
          Color(0xFFF57C00),
        ],
      ),
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(80),
        topRight: Radius.circular(80),
      ),
    ),
  ),
),

//----------------------------------
// Temple
//----------------------------------

Align(
  alignment: Alignment.bottomCenter,
  child: FadeTransition(
    opacity: _templeAnimation,
    child: Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Image.asset(
        "assets/images/temple.png",
        width: MediaQuery.of(context).size.width,
        fit: BoxFit.fitWidth,
      ),
    ),
  ),
),

          ],
        ),
      ),
    ),
  );
}

}


*/

/*
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../auth/auth_wrapper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {


}

*/


