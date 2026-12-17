/*
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'auth_wrapper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  //--------------------------------------------------
  // Animation Controller
  //--------------------------------------------------

  late AnimationController _controller;

  late Animation<double> _backgroundAnimation;
  late Animation<double> _logoAnimation;
  late Animation<double> _titleAnimation;
  late Animation<double> _subtitleAnimation;
  late Animation<double> _bottomAnimation;

  //--------------------------------------------------
  // Init State
  //--------------------------------------------------

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 2400,
      ),
    );

    _backgroundAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(
        0.0,
        0.25,
        curve: Curves.easeIn,
      ),
    );

    _logoAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(
        0.15,
        0.50,
        curve: Curves.easeOutBack,
      ),
    );

    _titleAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(
        0.40,
        0.70,
        curve: Curves.easeIn,
      ),
    );

    _subtitleAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(
        0.55,
        0.80,
        curve: Curves.easeIn,
      ),
    );

    _bottomAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(
        0.70,
        1.0,
        curve: Curves.easeIn,
      ),
    );

    _controller.forward();

    Timer(
      const Duration(
        milliseconds: 2800,
      ),
      () {

        if (!mounted) return;

        Navigator.of(context).pushReplacement(

          PageRouteBuilder(

            transitionDuration:
                const Duration(
              milliseconds: 700,
            ),

            pageBuilder:
                (_, __, ___) =>
                    const AuthWrapper(),

            transitionsBuilder:
                (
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

      },
    );

  }

  //--------------------------------------------------
  // Dispose
  //--------------------------------------------------

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  //--------------------------------------------------
  // UI
  //--------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F2),

      body: AnimatedBuilder(
        animation: _controller,

        builder: (context, child) {
          return Stack(
            children: [

              //------------------------------------------------
              // Premium Gradient Background
              //------------------------------------------------

              Container(
                width: double.infinity,
                height: double.infinity,

                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [

                      Color(0xFFFF8A00),

                      Color(0xFFFFA726),

                      Color(0xFFFFD180),

                      Color(0xFFFFF3E0),

                    ],
                    stops: [
                      0.0,
                      0.30,
                      0.70,
                      1.0,
                    ],
                  ),
                ),
              ),

              //------------------------------------------------
              // Top Light Glow
              //------------------------------------------------

              Positioned(
                top: -140,
                left: -120,

                child: Opacity(
                  opacity: .18,

                  child: Container(
                    width: 320,
                    height: 320,

                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,

                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              Positioned(
                top: -70,
                right: -90,

                child: Opacity(
                  opacity: .10,

                  child: Container(
                    width: 220,
                    height: 220,

                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              //------------------------------------------------
              // Main Content
              //------------------------------------------------

              SafeArea(

                child: Column(

                  children: [

                    const Spacer(),

                    // Logo comes in Part 3

                    FadeTransition(
  opacity: _logoAnimation,
  child: ScaleTransition(
    scale: Tween<double>(
      begin: 0.75,
      end: 1.0,
    ).animate(_logoAnimation),

    child: Stack(
      alignment: Alignment.center,
      children: [

        //------------------------------------------------
        // Mandala Background
        //------------------------------------------------

        Opacity(
          opacity: 0.10,
          child: SvgPicture.asset(
            "assets/images/mandala.svg",
            width: 280,
          ),
        ),

        //------------------------------------------------
        // Outer Glow
        //------------------------------------------------

        Container(
          width: 235,
          height: 235,

          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [

              BoxShadow(
                color: const Color(0xFFFF9800)
                    .withOpacity(.25),
                blurRadius: 70,
                spreadRadius: 15,
              ),

            ],
          ),
        ),

        //------------------------------------------------
        // White Circle
        //------------------------------------------------

        Container(
          width: 200,
          height: 200,

          decoration: BoxDecoration(

            color: Colors.white,

            shape: BoxShape.circle,

            border: Border.all(
              color: const Color(0xFFFFB74D),
              width: 3,
            ),

            boxShadow: const [

              BoxShadow(
                color: Colors.black12,
                blurRadius: 25,
                offset: Offset(0, 10),
              ),

            ],
          ),
        ),

        //------------------------------------------------
        // Ganesh Logo
        //------------------------------------------------

        SvgPicture.asset(
          "assets/images/ganesh_logo.svg",
          height: 125,
        ),
      ],
    ),
  ),
),

const SizedBox(height: 45),

                    //const Spacer(),
                    FadeTransition(
  opacity: _titleAnimation,
  child: ShaderMask(
    shaderCallback: (bounds) {
      return const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFFF6D00),
          Color(0xFFE65100),
          Color(0xFF6D1B00),
        ],
      ).createShader(bounds);
    },
    blendMode: BlendMode.srcIn,
    child: const Text(
      "UtsavMitra",
      style: TextStyle(
        fontSize: 46,
        fontWeight: FontWeight.w900,
        letterSpacing: -0.5,
      ),
    ),
  ),
),

const SizedBox(height: 14),

FadeTransition(
  opacity: _subtitleAnimation,
  child: Container(
    width: 220,
    height: 2,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      gradient: const LinearGradient(
        colors: [
          Colors.transparent,
          Color(0xFFFF9800),
          Colors.transparent,
        ],
      ),
    ),
  ),
),

const SizedBox(height: 18),

FadeTransition(
  opacity: _subtitleAnimation,
  child: const Text(
    "GANESH UTSAV MANAGEMENT SYSTEM",
    textAlign: TextAlign.center,
    style: TextStyle(
      fontSize: 15,
      color: Color(0xFF5D4037),
      letterSpacing: 2.5,
      fontWeight: FontWeight.w600,
    ),
  ),
),

const SizedBox(height: 30),

const Spacer(),

FadeTransition(
  opacity: _bottomAnimation,
  child: Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: SvgPicture.asset(
      "assets/images/temple.svg",
      width: MediaQuery.of(context).size.width,
      fit: BoxFit.fitWidth,
    ),
  ),
),

//------------------------------------------------
// Bottom Gradient Overlay
//------------------------------------------------

Align(
  alignment: Alignment.bottomCenter,
  child: IgnorePointer(
    child: Container(
      height: 180,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0x00FFFFFF),
            Color(0x33FFF3E0),
            Color(0x66FFE0B2),
          ],
        ),
      ),
    ),
  ),
),

                  ],

                ),

              ),

            ],
          );
        },
      ),
    );
  }
    }


    */