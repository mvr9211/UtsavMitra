import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CustomDrawer extends StatelessWidget {
  final String mandalName;
  final String email;

  final VoidCallback onDashboard;
  final VoidCallback onSummary;
  final VoidCallback onSettings;
  final VoidCallback onAbout;
  final VoidCallback onLogout;

  const CustomDrawer({
    super.key,
    required this.mandalName,
    required this.email,
    required this.onDashboard,
    required this.onSummary,
    required this.onSettings,
    required this.onAbout,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {

    return Drawer(

      child: Column(

        children: [

          Container(

            width: double.infinity,

            padding: const EdgeInsets.only(
              top: 55,
              bottom: 25,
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

            ),

            child: Column(

              children: [

                const CircleAvatar(

                  radius: 38,

                  backgroundColor: Colors.white,

                  child: Icon(
                    Icons.temple_hindu,
                    color: Colors.deepOrange,
                    size: 42,
                  ),

                ),

                const SizedBox(height: 15),

                Text(

                  mandalName,

                  textAlign: TextAlign.center,

                  style: const TextStyle(

                    color: Colors.white,

                    fontWeight: FontWeight.bold,

                    fontSize: 20,

                  ),

                ),

                const SizedBox(height: 5),

                Text(

                  email,

                  style: const TextStyle(

                    color: Colors.white70,

                  ),

                ),

              ],

            ),

          ),

          drawerItem(
            Icons.dashboard,
            "Dashboard",
            onDashboard,
          ),

          drawerItem(
            Icons.bar_chart,
            "Summary",
            onSummary,
          ),

          drawerItem(
            Icons.settings,
            "Settings",
            onSettings,
          ),

          drawerItem(
            Icons.info_outline,
            "About",
            onAbout,
          ),

          const Spacer(),

          const Divider(),

          drawerItem(
            Icons.logout,
            "Logout",
            onLogout,
            color: Colors.red,
          ),

          const SizedBox(height: 15),

        ],

      ),

    );

  }

  Widget drawerItem(

    IconData icon,

    String title,

    VoidCallback onTap, {

    Color color = Colors.black87,

  }) {

    return ListTile(

      leading: Icon(
        icon,
        color: color,
      ),

      title: Text(
        title,
        style: TextStyle(
          color: color,
        ),
      ),

      onTap: onTap,

    );

  }

}