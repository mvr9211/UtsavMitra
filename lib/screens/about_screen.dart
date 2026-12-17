import 'package:flutter/material.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("About App"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            const SizedBox(height: 20),

            Container(

              height: 120,

              width: 120,

              decoration: BoxDecoration(

                color: Colors.orange.shade100,

                shape: BoxShape.circle,

              ),

              child: const Icon(

                Icons.temple_hindu,

                size: 70,

                color: Colors.deepOrange,

              ),

            ),

            const SizedBox(height: 20),

            const Text(

              "Mandal Manager",

              style: TextStyle(

                fontSize: 28,

                fontWeight: FontWeight.bold,

              ),

            ),

            const SizedBox(height: 10),

            const Text(

              "Version 1.0.0",

              style: TextStyle(

                color: Colors.grey,

                fontSize: 16,

              ),

            ),

            const SizedBox(height: 30),

            Card(
  elevation: 3,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(15),
  ),
  child: const ListTile(
    leading: Icon(
      Icons.person,
      color: Colors.deepOrange,
    ),
    title: Text(
      "Developer",
      style: TextStyle(
        fontWeight: FontWeight.bold,
      ),
    ),
    subtitle: Text("Manas V. Raundal"),
  ),
),

const SizedBox(height: 15),

Card(
  elevation: 3,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(15),
  ),
  child: const ListTile(
    leading: Icon(
      Icons.school,
      color: Colors.deepOrange,
    ),
    title: Text(
      "Education",
      style: TextStyle(
        fontWeight: FontWeight.bold,
      ),
    ),
    subtitle: Text(
      "B.E. Artificial Intelligence & Machine Learning",
    ),
  ),
),

const SizedBox(height: 15),

Card(
  elevation: 3,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(15),
  ),
  child: const ListTile(
    leading: Icon(
      Icons.business,
      color: Colors.deepOrange,
    ),
    title: Text(
      "College",
      style: TextStyle(
        fontWeight: FontWeight.bold,
      ),
    ),
    subtitle: Text(
      "PES Modern College of Engineering, Pune",
    ),
  ),
),

const SizedBox(height: 15),

Card(
  elevation: 3,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(15),
  ),
  child: const ListTile(
    leading: Icon(
      Icons.code,
      color: Colors.deepOrange,
    ),
    title: Text(
      "Built With",
      style: TextStyle(
        fontWeight: FontWeight.bold,
      ),
    ),
    subtitle: Text(
      "Flutter • Firebase • Cloud Firestore",
    ),
  ),
),

const SizedBox(height: 15),

Card(
  elevation: 3,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(15),
  ),
  child: const ListTile(
    leading: Icon(
      Icons.email,
      color: Colors.deepOrange,
    ),
    title: Text(
      "Contact",
      style: TextStyle(
        fontWeight: FontWeight.bold,
      ),
    ),
    subtitle: Text(
      "your_email@example.com",
    ),
  ),
),

const SizedBox(height: 30),

const Divider(),

const SizedBox(height: 15),

const Text(
  "Made with ❤️ using Flutter & Firebase",
  textAlign: TextAlign.center,
  style: TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
  ),
),

const SizedBox(height: 10),

const Text(
  "© 2026 Mandal Manager\nAll Rights Reserved",
  textAlign: TextAlign.center,
  style: TextStyle(
    color: Colors.grey,
  ),
),

const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}