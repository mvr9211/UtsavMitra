import 'package:flutter/material.dart';

class WelcomeCard extends StatelessWidget {

  final String mandalName;

  const WelcomeCard({
    super.key,
    required this.mandalName,
  });

  String getGreeting() {

    final hour = DateTime.now().hour;

    if (hour < 12) {
      return "Good Morning";
    }

    if (hour < 17) {
      return "Good Afternoon";
    }

    return "Good Evening";
  }

  String getTodayDate() {

    final now = DateTime.now();

    const months = [

      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December"

    ];

    return "${now.day} ${months[now.month - 1]} ${now.year}";
  }

  @override
  Widget build(BuildContext context) {

    return Container(

      width: double.infinity,

      padding: const EdgeInsets.all(22),

      decoration: BoxDecoration(

        borderRadius: BorderRadius.circular(24),

        gradient: const LinearGradient(

          begin: Alignment.topLeft,

          end: Alignment.bottomRight,

          colors: [

            Color(0xffFF9800),

            Color(0xffF57C00),

          ],

        ),

        boxShadow: [

          BoxShadow(

            color: Colors.orange.withOpacity(.35),

            blurRadius: 18,

            offset: const Offset(0,8),

          ),

        ],

      ),

      child: Column(

        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          const Row(

            children: [

              Icon(
                Icons.temple_hindu,
                color: Colors.white,
                size: 32,
              ),

              SizedBox(width: 10),

              Text(

                "🙏 श्री गणेशाय नमः 🙏",

                style: TextStyle(

                  color: Colors.white,

                  fontWeight: FontWeight.bold,

                  fontSize: 18,

                ),

              ),

            ],

          ),

          const SizedBox(height: 25),

          Text(

            getGreeting(),

            style: const TextStyle(

              color: Colors.white70,

              fontSize: 15,

            ),

          ),

          const SizedBox(height: 6),

          Text(

            mandalName,

            style: const TextStyle(

              color: Colors.white,

              fontWeight: FontWeight.bold,

              fontSize: 24,

            ),

          ),

          const SizedBox(height: 15),

          Row(

            children: [

              const Icon(

                Icons.calendar_month,

                color: Colors.white,

                size: 18,

              ),

              const SizedBox(width: 8),

              Text(

                getTodayDate(),

                style: const TextStyle(

                  color: Colors.white,

                  fontSize: 14,

                ),

              ),

            ],

          ),

          const SizedBox(height: 10),

          const Divider(
            color: Colors.white38,
          ),

          const SizedBox(height: 10),

          const Text(

            "Ganeshotsav 2026",

            style: TextStyle(

              color: Colors.white,

              fontSize: 17,

              fontWeight: FontWeight.bold,

            ),

          ),

          const SizedBox(height: 5),

          const Text(

            "Welcome to Ganesh Mandal Manager",

            style: TextStyle(

              color: Colors.white70,

            ),

          ),

        ],

      ),

    );

  }

}