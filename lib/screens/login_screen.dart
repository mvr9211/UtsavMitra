import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../main.dart';
import 'dashboard_screen.dart';
import 'register_screen.dart';
import '../services/auth_service.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  bool loading = false;

  bool isPasswordVisible = false;

  Future<void> login() async {

    // Email Validation
if (emailController.text.trim().isEmpty) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Please enter your email."),
    ),
  );
  return;
}

// Password Validation
if (passwordController.text.trim().isEmpty) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Please enter your password."),
    ),
  );
  return;
}

// Email Format Validation
if (!emailController.text.trim().contains("@")) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Please enter a valid email."),
    ),
  );
  return;
}


    try {

      setState(() {
        loading = true;
      });

      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const DashboardScreen(),
        ),
      );

     /*catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );

    }*/
    } on FirebaseAuthException catch (e) {

  String message;

  switch (e.code) {
    case 'user-not-found':
      message = "No account found with this email.";
      break;

    case 'wrong-password':
    case 'invalid-credential':
      message = "Incorrect email or password.";
      break;

    case 'invalid-email':
      message = "Please enter a valid email address.";
      break;

    case 'too-many-requests':
      message =
          "Too many login attempts. Please try again later.";
      break;

    case 'network-request-failed':
      message =
          "No internet connection. Please check your network.";
      break;

    default:
      message = "Login failed. Please try again.";
  }

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message)),
  );

} catch (_) {

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Something went wrong."),
    ),
  );

}

    setState(() {
      loading = false;
    });

  }
/*
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Mandal Login"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email",
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Password",
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(

                onPressed: loading ? null : login,

                child: loading
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : const Text("Login"),

              ),
            ),

            const SizedBox(height: 15),

            TextButton(

              onPressed: () {

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder: (_) =>
                        const RegisterScreen(),

                  ),

                );

              },

              child: const Text(
                "Register Mandal",
              ),

            ),

          ],

        ),

      ),

    );

  }

*/

@override
Widget build(BuildContext context) {

  return Scaffold(

    //backgroundColor: const Color(0xffF5F5F5),

    body: SafeArea(

      child: SingleChildScrollView(

        child: Column(

          children: [

            //------------------------------------------------
            // Header
            //------------------------------------------------

            Container(

              width: double.infinity,

              padding: const EdgeInsets.only(
                top: 60,
                bottom: 50,
              ),

              decoration: const BoxDecoration(

                gradient: LinearGradient(

                  colors: [

                    Color(0xffFF9800),

                    Color(0xffE65100),

                  ],

                  begin: Alignment.topLeft,

                  end: Alignment.bottomRight,

                ),

                borderRadius: BorderRadius.only(

                  bottomLeft: Radius.circular(40),

                  bottomRight: Radius.circular(40),

                ),

              ),

              child: const Column(

                children: [

                  CircleAvatar(

                    radius: 42,

                    backgroundColor: Colors.white,

                    child: Icon(

                      Icons.temple_hindu,

                      size: 45,

                      color: Colors.deepOrange,

                    ),

                  ),

                  SizedBox(height: 20),

                  Text(

                    "UtsavMitra",

                    style: TextStyle(

                      color: Colors.white,

                      fontSize: 30,

                      fontWeight: FontWeight.bold,

                    ),

                  ),

                  SizedBox(height: 8),

                  Text(

                    "Manage Your Ganesh Mandal Easily",

                    style: TextStyle(

                      color: Colors.white70,

                      fontSize: 16,

                    ),

                  ),

                ],

              ),

            ),

            const SizedBox(height: 30),

            Padding(

              padding: const EdgeInsets.symmetric(
                horizontal: 25,
              ),

              child: Column(

                children: [
                  const Align(
  alignment: Alignment.centerLeft,
  child: Text(
    "Welcome Back 👋",
    style: TextStyle(
      fontSize: 26,
      fontWeight: FontWeight.bold,
    ),
  ),
),

const SizedBox(height: 8),

const Align(
  alignment: Alignment.centerLeft,
  child: Text(
    "Login to continue",
    style: TextStyle(
      color: Colors.grey,
      fontSize: 15,
    ),
  ),
),

const SizedBox(height: 30),

TextField(
  controller: emailController,
  keyboardType: TextInputType.emailAddress,
  decoration: InputDecoration(
    labelText: "Email Address",
    prefixIcon: const Icon(Icons.email),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
    ),
  ),
),

const SizedBox(height: 20),

/*

TextField(
  controller: passwordController,
  obscureText: true,
  decoration: InputDecoration(
    labelText: "Password",
    prefixIcon: const Icon(Icons.lock),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
    ),
  ),
),

*/

TextField(
  controller: passwordController,
  obscureText: !isPasswordVisible,
  decoration: InputDecoration(
    labelText: "Password",
    prefixIcon: const Icon(Icons.lock),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
    ),
    suffixIcon: IconButton(
      icon: Icon(
        isPasswordVisible
            ? Icons.visibility
            : Icons.visibility_off,
      ),
      onPressed: () {
        setState(() {
          isPasswordVisible = !isPasswordVisible;
        });
      },
    ),
  ),
),

Align(
  alignment: Alignment.centerRight,
  child: TextButton(
    /*
    onPressed: () async {
      if (emailController.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Enter your email first."),
          ),
        );
        return;
      }

      try {
        await FirebaseAuth.instance.sendPasswordResetEmail(
          email: emailController.text.trim(),
        );

        if (!context.mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "Password reset email sent successfully.",
            ),
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
          ),
        );
      }
    }, 
    */

    /* onPressed: () async {
  final email = emailController.text.trim();

  if (email.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Please enter your email."),
      ),
    );
    return;
  }

  try {
   /* final result = await FirebaseFirestore.instance
        .collection('mandals')
        .where('email', isEqualTo: email)
        .limit(1)
        .get();

    if (result.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("No account found with this email."),
        ),
      );
      return;
    }*/


    await FirebaseAuth.instance.sendPasswordResetEmail(
      email: email,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Password reset email sent successfully."),
      ),
    );
  } on FirebaseAuthException catch (e) {
    String message;

    switch (e.code) {
      case 'invalid-email':
        message = "Please enter a valid email address.";
        break;
      case 'network-request-failed':
        message = "No internet connection.";
        break;
      default:
        message = "Unable to send reset email.";
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
},*/

onPressed: () async {
  final email = emailController.text.trim();

  if (email.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Please enter your email."),
      ),
    );
    return;
  }

  try {
    await FirebaseAuth.instance.sendPasswordResetEmail(
      email: email,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          " If an account exists with this email, a password reset link has been sent.",
        ),
      ),
    );
  } on FirebaseAuthException catch (e) {
    String message;

    switch (e.code) {
      case "invalid-email":
        message = "Please enter a valid email address.";
        break;

      case "user-not-found":
        message = "No account found with this email.";
        break;

      case "network-request-failed":
        message = "No internet connection.";
        break;

      default:
        message = e.message ?? "Unable to send reset email.";
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
},

    
    child: const Text("Forgot Password?"),
  ),
),

const SizedBox(height: 30),

SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.deepOrange,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    ),
    onPressed: loading ? null : login,
    child: loading
        ? const CircularProgressIndicator(
            color: Colors.white,
          )
        : const Text(
            "LOGIN",
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
  ),
),

const SizedBox(height: 20),

Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [

    const Text(
      "Don't have an account?",
    ),

    TextButton(

      onPressed: () {

        Navigator.push(

          context,

          MaterialPageRoute(

            builder: (_) =>
                const RegisterScreen(),

          ),

        );

      },

      child: const Text(

        "Register",

        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),

      ),

    ),

  ],

),

const SizedBox(height: 20),
                ],
              ),
            ),

            const SizedBox(height: 30),

          ],
        ),
      ),
    ),
  );
}

}