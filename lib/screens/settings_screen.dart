import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'mandal_information_screen.dart';
import 'about_screen.dart';
import 'change_password_screen.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import 'appearance_screen.dart';
import 'language_screen.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';

/*
class SettingsScreen extends StatelessWidget {

 
  const SettingsScreen({super.key});

  Future<void> logout(BuildContext context) async {

    await FirebaseAuth.instance.signOut();

    if (!context.mounted) return;

    Navigator.pushNamedAndRemoveUntil(
      context,
      '/',
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Settings"),
        centerTitle: true,
      ),

      body: ListView(

        padding: const EdgeInsets.all(16),

        children: [

          const SizedBox(height: 10),

          const CircleAvatar(
            radius: 45,
            backgroundColor: Colors.orange,
            child: Icon(
              Icons.settings,
              color: Colors.white,
              size: 45,
            ),
          ),

          const SizedBox(height: 15),

          const Center(
            child: Text(
              "Settings",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 30),
          ListTile(
  leading: const Icon(Icons.account_balance),
  title: const Text("Mandal Information"),
  subtitle: const Text("View & Edit Mandal Details"),
  trailing: const Icon(
    Icons.arrow_forward_ios,
    size: 18,
  ),
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const MandalInformationScreen(),
      ),
    );
  },
),

/*
settingsTile(
  context,
  Icons.lock_reset,
  "Change Password",
  "Send password reset email",
  () async {

    final user = FirebaseAuth.instance.currentUser;

    if (user?.email != null) {

      await FirebaseAuth.instance
          .sendPasswordResetEmail(
        email: user!.email!,
      );

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Password reset email sent to ${user.email}",
          ),
        ),
      );
    }
  },
),

*/

ListTile(
  leading: const Icon(Icons.lock_reset),
  title: const Text("Change Password"),
  subtitle: const Text("Update your account password"),
  trailing: const Icon(
    Icons.arrow_forward_ios,
    size: 18,
  ),
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ChangePasswordScreen(),
      ),
    );
  },
),

/*

ListTile(
  leading: const Icon(Icons.language),
  title: const Text("Language"),
  subtitle: const Text("English • मराठी"),
  trailing: const Icon(
    Icons.arrow_forward_ios,
    size: 18,
  ),
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const LanguageScreen(),
      ),
    );
  },
),

*/
/*
settingsTile(
  context,
  Icons.share,
  "Share App",
  "Share Mandal Manager",
  () {

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Share App feature will be added after Play Store release.",
        ),
      ),
    );

  },
),
*/

settingsTile(
  context,
  Icons.star_rate,
  "Rate App",
  "Rate us on Play Store",
  () {

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Available after Play Store release.",
        ),
      ),
    );

  },
),
/*
settingsTile(
  context,
  Icons.privacy_tip,
  "Privacy Policy",
  "Read Privacy Policy",
  () {

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Privacy Policy screen coming soon.",
        ),
      ),
    );

  },
),
*/
settingsTile(
  context,
  Icons.info,
  "About App",
  "Version & Developer Information",
  () {

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AboutScreen(),
      ),
    );

  },
),

settingsTile(
  context,
  Icons.logout,
  "Logout",
  "Sign out from application",
  () => logout(context),
),

const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget settingsTile(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 8,
        ),

        leading: CircleAvatar(
          backgroundColor: Colors.orange.shade100,
          child: Icon(
            icon,
            color: Colors.deepOrange,
          ),
        ),

        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),

        subtitle: Text(subtitle),

        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 18,
        ),

        onTap: onTap,
      ),
    );
  }
}


*/

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      //backgroundColor: const Color(0xffF7F7F7),
backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(

        children: [

          //--------------------------------------------------
          // Orange Header
          //--------------------------------------------------

          Container(

            height: 230,

            decoration: const BoxDecoration(

              gradient: LinearGradient(

                colors: [

                  Color(0xffff5722),

                  Color(0xffff7043),

                ],

                begin: Alignment.topLeft,

                end: Alignment.bottomRight,

              ),

            ),

          ),

          //--------------------------------------------------
          // White Curved Body
          //--------------------------------------------------

          Positioned(

            top: 150,

            left: 0,

            right: 0,

            bottom: 0,

            child: Container(

              decoration:  BoxDecoration(

                //color: Color(0xffF7F7F7),
                color: Theme.of(context).brightness == Brightness.dark
    ? const Color(0xFF121212)
    : const Color(0xFFF7F7F7),

                borderRadius: BorderRadius.only(

                  topLeft: Radius.circular(45),

                  topRight: Radius.circular(45),

                ),

              ),

            ),

          ),

          //--------------------------------------------------
          // Page Content
          //--------------------------------------------------

          SafeArea(

            child: SingleChildScrollView(

              padding: const EdgeInsets.symmetric(horizontal: 20),

              child: Column(

                children: [

                  //--------------------------------------------------
                  // Top Bar
                  //--------------------------------------------------

                  Row(

                    children: [

                      IconButton(

                        onPressed: () {

                          Navigator.pop(context);

                        },

                        icon: const Icon(

                          Icons.arrow_back,

                          color: Colors.white,

                          size: 28,

                        ),

                      ),

                      const Spacer(),

                      Text(

                        "Settings",

                        style: TextStyle(

                          //color: Colors.white,

                          fontSize: 30,

                          fontWeight: FontWeight.bold,
                          //color: Theme.of(context).colorScheme.onSurface,
                          color: Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : const Color(0xFF1B2340),

                        ),

                      ),

                      const Spacer(),

                      const SizedBox(width: 48),

                    ],

                  ),

                  const SizedBox(height: 20),

                  //--------------------------------------------------
                  // Floating Icon
                  //--------------------------------------------------

                  Container(

                    height: 120,

                    width: 120,

                    decoration: BoxDecoration(

                      color: Colors.white,

                      shape: BoxShape.circle,

                      boxShadow: [

                        BoxShadow(

                          color: Colors.black.withOpacity(.15),

                          blurRadius: 18,

                          offset: const Offset(0,8),

                        ),

                      ],

                    ),

                    child: const Center(

                      child: CircleAvatar(

                        radius: 36,

                        backgroundColor: Color(0xfffff3e0),

                        child: Icon(

                          Icons.settings,

                          color: Colors.deepOrange,

                          size: 42,

                        ),

                      ),

                    ),

                  ),

                  const SizedBox(height: 20),

                  Text(

                    "Settings",

                    style: TextStyle(

                      fontSize: 40,

                      fontWeight: FontWeight.bold,

                      //color: Color.fromARGB(255, 226, 55, 12),
                      color: Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : const Color(0xFF1B2340),

                    ),

                  ),

                  const SizedBox(height: 35),

                                    //--------------------------------------------------
                  // SETTINGS CARDS
                  //--------------------------------------------------

                  settingCard(

                    context: context,

                    icon: Icons.account_balance,

                    iconColor: Colors.deepOrange,

                    iconBg: const Color(0xffFFF3E0),

                    title: "Mandal Information",

                    subtitle: "View & Edit Mandal Details",

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                              const MandalInformationScreen(),

                        ),

                      );

                    },

                  ),

                  const SizedBox(height: 10),

                  settingCard(

                    context: context,

                    icon: Icons.lock,

                    iconColor: Colors.deepPurple,

                    iconBg: const Color(0xffF3E5F5),

                    title: "Change Password",

                    subtitle:
                        "Update your account password",

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                              const ChangePasswordScreen(),

                        ),

                      );

                    },

                  ),

                  const SizedBox(height: 10),

                  settingCard(

                    context: context,

                    icon: Icons.palette,

                    iconColor: Colors.orange,

                    iconBg: const Color(0xffFFF8E1),

                    title: "Appearance",

                    subtitle: "Light • Dark • System",

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                              const AppearanceScreen(),

                        ),

                      );

                    },

                  ),

                 // const SizedBox(height: 10),
                  /*

                  settingCard(

                    context: context,

                    icon: Icons.language,

                    iconColor: Colors.green,

                    iconBg: const Color(0xffE8F5E9),

                    title: "Language",

                    subtitle: "English • मराठी",

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                              const LanguageScreen(),

                        ),

                      );

                    },

                  ),

                  const SizedBox(height: 18),

                  */

                  /*
                  settingCard(

                    context: context,

                    icon: Icons.share,

                    iconColor: Colors.orange,

                    iconBg: const Color(0xffFFF8E1),

                    title: "Share App",

                    subtitle: "Share Mandal Manager",

                    onTap: shareApp,

                  ),

                  const SizedBox(height: 18),
                  */

                  /*
                  settingCard(

                    context: context,

                    icon: Icons.star,

                    iconColor: Colors.red,

                    iconBg: const Color(0xffFCE4EC),

                    title: "Rate App",

                    subtitle: "Rate us on Play Store",

                    onTap: rateApp,

                  ), */

                 // const SizedBox(height: 18),

                  /*

                  settingCard(

                    context: context,

                    icon: Icons.privacy_tip,

                    iconColor: Colors.blue,

                    iconBg: const Color(0xffE3F2FD),

                    title: "Privacy Policy",

                    subtitle: "Read Privacy Policy",

                    onTap: openPrivacyPolicy,

                  ),*/

                  /*const SizedBox(height: 18),

                  settingCard(

                    context: context,

                    icon: Icons.info,

                    iconColor: Colors.purple,

                    iconBg: const Color(0xffF3E5F5),

                    title: "About App",

                    subtitle: "Version & Developer",

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                              const AboutScreen(),

                        ),

                      );

                    },

                  ),*/

                //  const SizedBox(height: 10),

                  /*
                  settingCard(

                    context: context,

                    icon: Icons.logout,

                    iconColor: Colors.red,

                    iconBg: const Color(0xffFFEBEE),

                    title: "Logout",

                    subtitle: "Sign out from account",

                    onTap: () {

                      logout(context);

                    },

                  ),
                  */

                  /* settingCard(
  context: context,
  icon: Icons.logout,
  iconColor: Colors.red,
  iconBg: const Color(0xffFFEBEE),
  title: "Logout",
  subtitle: "Sign out from account",
  onTap: () async {
    await FirebaseAuth.instance.signOut();
  },
),*/

                  const SizedBox(height: 40),

                ],

              ),

            ),

          ),

        ],

      ),

    );

  }

  //--------------------------------------------------
// Premium Setting Card
//--------------------------------------------------

Widget settingCard({

  required BuildContext context,

  required IconData icon,

  required Color iconColor,

  required Color iconBg,

  required String title,

  required String subtitle,

  required VoidCallback onTap,

}) {

  return Material(

    color: Colors.transparent,

    child: InkWell(

      borderRadius: BorderRadius.circular(22),

      onTap: onTap,

      child: Container(

        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(

          color: Theme.of(context).cardColor,

          borderRadius: BorderRadius.circular(22),

          boxShadow: [

            BoxShadow(

             color: Colors.black.withOpacity(.06),

              blurRadius: 15,

              offset: const Offset(0,6),

            ),

          ],

        ),

        child: Row(

          children: [

            //--------------------------------------------------
            // Icon Box
            //--------------------------------------------------

            Container(

              height: 64,

              width: 64,

              decoration: BoxDecoration(

                color: iconBg,

                borderRadius: BorderRadius.circular(18),

              ),

              child: Icon(

                icon,

                color: iconColor,

                size: 34,

              ),

            ),

            const SizedBox(width: 18),

            //--------------------------------------------------
            // Title & Subtitle
            //--------------------------------------------------

            Expanded(

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(

                    title,

                    style: const TextStyle(

                      fontSize: 22,

                      fontWeight: FontWeight.bold,

                    ),

                  ),

                  const SizedBox(height: 5),

                  Text(

                    subtitle,

                    style: TextStyle(

                      fontSize: 16,

                      //color: Colors.grey.shade600,
                      color: Theme.of(context).brightness == Brightness.dark
    ? Colors.grey.shade400
    : Colors.grey.shade600,

                    ),

                  ),

                ],

              ),

            ),

            //--------------------------------------------------
            // Arrow
            //--------------------------------------------------

            const Icon(

              Icons.arrow_forward_ios_rounded,

              color: Colors.deepOrange,

              size: 26,

            ),

          ],

        ),

      ),

    ),

  );

}
}