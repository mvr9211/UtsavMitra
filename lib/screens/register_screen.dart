import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {

  final mandalController = TextEditingController();

  final addressController = TextEditingController();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  final confirmPasswordController = TextEditingController();

  bool loading = false;

  bool isPasswordVisible = false;

  bool isConfirmPasswordVisible = false;

  bool isValidMandalName(String name) {
  final regex = RegExp(r'^[A-Za-z ]+$');
  return regex.hasMatch(name.trim());
}

  Future<void> register() async {

    // Mandal Name
if (mandalController.text.trim().isEmpty) {
  if (!isValidMandalName(mandalController.text.trim())) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        "Mandal name should contain only letters ",
      ),
    ),
  );
  return;
}
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Please enter Mandal Name."),
    ),
  );
  return;
}

// Address
if (addressController.text.trim().isEmpty) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Please enter Address."),
    ),
  );
  return;
}

// Email
if (emailController.text.trim().isEmpty) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Please enter Email."),
    ),
  );
  return;
}

//if (!emailController.text.trim().contains("@")) {
final emailRegex = RegExp(
  r'^[\w\-.]+@([\w-]+\.)+[\w-]{2,4}$',
);

if (!emailRegex.hasMatch(emailController.text.trim())) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Please enter a valid email address."),
    ),
  );
  return;
}

  /*ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Please enter a valid Email."),
    ),
  );
  return;
}*/

// Password
if (passwordController.text.trim().isEmpty) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Please enter Password."),
    ),
  );
  return;
}

/*if (passwordController.text.trim().length < 6) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Password must contain at least 6 characters."),
    ),
  );
  return;
}*/
final password = passwordController.text.trim();

final passwordRegex = RegExp(
  r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&^#()_+\-=\[\]{};:"\\|,.<>\/]).{8,}$',
);

if (!passwordRegex.hasMatch(password)) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        "Password must be at least 8 characters and include uppercase, lowercase, number and special character.",
      ),
    ),
  );
  return;
}

// Confirm Password
if (confirmPasswordController.text.trim().isEmpty) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Please confirm your password."),
    ),
  );
  return;
}

    try {

      setState(() {
        loading = true;
      });

      if (passwordController.text.trim() !=
    confirmPasswordController.text.trim()) {

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        "Password and Confirm Password do not match.",
      ),
    ),
  );

  setState(() {
    loading = false;
  });

  return;
}

      UserCredential credential =
          await FirebaseAuth.instance
              .createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      await FirebaseFirestore.instance
          .collection("mandals")
          .doc(credential.user!.uid)
          .set({

        "mandalName":
            mandalController.text.trim(),

        "address":
            addressController.text.trim(),

        "email":
            emailController.text.trim(),

        "createdAt":
            FieldValue.serverTimestamp(),

      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Registration Successful",
          ),
        ),
      );

      Navigator.pop(context);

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
    case 'email-already-in-use':
      message = "This email is already registered.";
      break;

    case 'invalid-email':
      message = "Please enter a valid email address.";
      break;

    case 'weak-password':
      message = "Please choose a stronger password.";
      break;

    case 'network-request-failed':
      message =
          "No internet connection. Please check your network.";
      break;

    default:
      message = "Registration failed. Please try again.";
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
        title: const Text("Register Mandal"),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(
              controller: mandalController,
              decoration: const InputDecoration(
                labelText: "Mandal Name",
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: addressController,
              decoration: const InputDecoration(
                labelText: "Address",
              ),
            ),

            const SizedBox(height: 15),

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

                onPressed:
                    loading ? null : register,

                child: loading

                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )

                    : const Text("Register"),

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

   // backgroundColor: const Color(0xffF5F5F5),
   // backgroundColor: const Color(0xFFFFFBF7),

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
              //      Color(0xFFE67E22),
 // Color(0xFFD35400),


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

                    "Register Mandal",

                    style: TextStyle(

                      color: Colors.white,

                      fontSize: 28,

                      fontWeight: FontWeight.bold,

                    ),

                  ),

                  SizedBox(height: 8),

                  Text(

                    "Create your Mandal account",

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
    "Create Account 🚀",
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
    "Register your Ganesh Mandal",
    style: TextStyle(
      color: Colors.grey,
      fontSize: 15,
    ),
  ),
),

const SizedBox(height: 30),

TextField(
  controller: mandalController,
  decoration: InputDecoration(
    labelText: "Mandal Name",
    prefixIcon: const Icon(Icons.temple_hindu),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
    ),
  ),
),

const SizedBox(height: 18),

TextField(
  controller: addressController,
  maxLines: 2,
  decoration: InputDecoration(
    labelText: "Address",
    prefixIcon: const Icon(Icons.location_on),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
    ),
  ),
),

const SizedBox(height: 18),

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

const SizedBox(height: 18),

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

const SizedBox(height: 18),

TextField(
  controller: confirmPasswordController,
  obscureText: !isConfirmPasswordVisible,
  decoration: InputDecoration(
    labelText: "Confirm Password",
    prefixIcon: const Icon(Icons.lock_outline),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
    ),
    suffixIcon: IconButton(
      icon: Icon(
        isConfirmPasswordVisible
            ? Icons.visibility
            : Icons.visibility_off,
      ),
      onPressed: () {
        setState(() {
          isConfirmPasswordVisible =
              !isConfirmPasswordVisible;
        });
      },
    ),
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
    onPressed: loading ? null : register,
    child: loading
        ? const CircularProgressIndicator(
            color: Colors.white,
          )
        : const Text(
            "REGISTER",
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
      "Already have an account?",
    ),

    TextButton(
      onPressed: () {
        Navigator.pop(context);
      },
      child: const Text(
        "Login",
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