import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'login_screen.dart';
import 'add_donation_screen.dart';
import 'view_donors_screen.dart';
import 'add_expense_screen.dart';
import 'view_expenses_screen.dart';
import 'summary_screen.dart';
import 'report_screen.dart';
import 'settings_screen.dart';
import 'about_screen.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'appearance_screen.dart';
import 'dart:convert';
import 'dart:typed_data';

/*
import 'lib/widgets/dashboard_card.dart';

import '../widgets/welcome_card.dart';
import '../widgets/custom_drawer.dart';
import '../utils/app_colors.dart';
*/
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  //---------------------------------------------------------
  // Logout
  //---------------------------------------------------------

/*
  Future<void> logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();

    Navigator.pushNamedAndRemoveUntil(
      context,
      '/',
      (route) => false,
    );
  }
  */

  //Future<void> logout(BuildContext context) async {

  //await FirebaseAuth.instance.signOut();

//}

Future<void> logout(BuildContext context) async {
  final confirm = await showDialog<bool>(
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        title: const Row(
          children: [
            Icon(
              Icons.logout,
              color: Colors.red,
            ),
            SizedBox(width: 10),
            Text("Logout"),
          ],
        ),
        content: const Text(
          "Are you sure you want to logout?",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: const Text("Cancel"),
          ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            icon: const Icon(Icons.logout),
            label: const Text("Logout"),
            onPressed: () {
              Navigator.pop(context, true);
            },
          ),
        ],
      );
    },
  );

  if (confirm != true) return;

  await FirebaseAuth.instance.signOut();

  if (context.mounted) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
      (route) => false,
    );
  }
}


  //---------------------------------------------------------
  // Build
  //---------------------------------------------------------

  @override
  Widget build(BuildContext context) {

   
    final user = FirebaseAuth.instance.currentUser; //new change

    return Scaffold(
      //backgroundColor: const Color(0xffF7F7F7),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      //-------------------------------------------------------
      // AppBar
      //-------------------------------------------------------

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        //backgroundColor: const Color.fromARGB(255, 204, 48, 0),
        foregroundColor: Colors.white,

        title: const Text(
          "UtsavMitra",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: .5,
          ),
        ),  
      ),
      

      //-------------------------------------------------------
      // Drawer
      //-------------------------------------------------------

      drawer: Drawer(
        child: Column(
          children: [

            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(
                top: 60,
                bottom: 25,
              ),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.orange,
                    Color.fromARGB(255, 238, 101, 59),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),



              /*child: FutureBuilder<DocumentSnapshot>(
  future: FirebaseFirestore.instance
      .collection("mandals")
      .doc(user!.uid)
      .get(),
  builder: (context, snapshot) {

    if (!snapshot.hasData) {
      return const SizedBox();
    }

    final data =
        snapshot.data!.data() as Map<String, dynamic>;

    Uint8List? logoBytes;

    if (data["logoImage"] != null) {
      logoBytes = base64Decode(data["logoImage"]);
    }

    return Column(
                children: [

                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,

                    child: Icon(
                      Icons.temple_hindu,
                      size: 42,
                      color: Colors.deepOrange,
                    ),
                  ),
                  

                     

                  SizedBox(height: 12),

                  Text(
                    "Ganesh Mandal Manager",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),

                  SizedBox(height: 5),

                  Text(
                    "Ganeshotsav 2026",
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),

              );
  },
),

              
              
            ),
            

            ListTile(
              leading: const Icon(Icons.dashboard), 
              */
              child: StreamBuilder<DocumentSnapshot>(
  stream: FirebaseFirestore.instance
    .collection("mandals")
    .doc(user!.uid)
    .snapshots(),
  builder: (context, snapshot) {
    if (!snapshot.hasData || !snapshot.data!.exists) {
      return const SizedBox();
    }

    final data =
        snapshot.data!.data() as Map<String, dynamic>;

    Uint8List? logoBytes;

    if (data["logoImage"] != null) {
      logoBytes = base64Decode(data["logoImage"]);
    }

    return Column(
      children: [

        CircleAvatar(
          radius: 40,
          backgroundColor: Colors.white,
          //backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          backgroundImage:
              logoBytes != null
                  ? MemoryImage(logoBytes)
                  : null,
          child: logoBytes == null
              ? const Icon(
                  Icons.temple_hindu,
                  color: Colors.deepOrange,
                  size: 42,
                )
              : null,
        ),

        const SizedBox(height: 12),

        Text(
          data["mandalName"] ?? "Ganesh Mandal",
          style: TextStyle(
            color: Colors.white,
            //color: Theme.of(context).cardColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),

        const SizedBox(height: 5),

        /*Text(
          data["email"] ?? "",
          style: const TextStyle(
            color: Colors.white70,
          ),
        ),*/
      ],
    );
  },
),
),

            ListTile(
              leading: const Icon(Icons.bar_chart),
              title: const Text("Summary"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SummaryScreen(),
                  ),
                );
              },
            ),
/*
            ListTile(
  leading: const Icon(Icons.info),
  title: const Text("About"),
  onTap: () {

    Navigator.pop(context);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AboutScreen(),
      ),
    );

  },
),

*/
            ListTile(
  leading: const Icon(Icons.settings),
  title: const Text("Settings"),
  onTap: () {

    Navigator.pop(context);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SettingsScreen(),
      ),
    );

  },
),

ListTile(
  leading: const Icon(Icons.palette),
  title: const Text("Appearance"),
  subtitle: const Text("Light • Dark • System"),
  trailing: const Icon(
    Icons.arrow_forward_ios,
    size: 18,
  ),
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AppearanceScreen(),
      ),
    );
  },
),

            const Spacer(),

            const Divider(),

            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Logout"),
              onTap: () => logout(context),
            ),
          ],
        ),
      ),

      //-------------------------------------------------------
      // Floating Button
      //-------------------------------------------------------

      floatingActionButton: FloatingActionButton.extended(
        //backgroundColor: Colors.deepOrange,
        backgroundColor: const Color(0xFFF57C00),
        foregroundColor: Colors.white,

        icon: const Icon(Icons.add),

        label: const Text("Quick Add"),

        onPressed: () {

          showModalBottomSheet(

            context: context,

            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(25),
              ),
            ),

            builder: (_) {

              return SafeArea(

                child: Column(

                  mainAxisSize: MainAxisSize.min,

                  children: [

                    ListTile(

                      leading: const Icon(Icons.person_add),

                      title: const Text("Add Donor"),

                      onTap: () {

                        Navigator.pop(context);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const AddDonationScreen(),
                          ),
                        );
                      },
                    ),

                    ListTile(

                      leading:
                          const Icon(Icons.money_off),

                      title:
                          const Text("Add Expense"),

                      onTap: () {

                        Navigator.pop(context);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const AddExpenseScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),

      //-------------------------------------------------------
      // BODY
      //-------------------------------------------------------

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),

        child: StreamBuilder<DocumentSnapshot>(
          stream: FirebaseFirestore.instance
    .collection("mandals")
    .doc(user!.uid)
    .snapshots(),

          builder: (context, snapshot) {

            if (!snapshot.hasData || !snapshot.data!.exists) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            final data = snapshot.data!.data()
                as Map<String, dynamic>;

            // ---------- PART 2 STARTS FROM HERE ----------
            return Column(

  crossAxisAlignment: CrossAxisAlignment.start,

  children: [

    //-------------------------------------------------------
    // Welcome Card
    //-------------------------------------------------------

    Container(

      width: double.infinity,

      padding: const EdgeInsets.all(22),

      decoration: BoxDecoration(

        borderRadius: BorderRadius.circular(25),

        gradient: const LinearGradient(

          colors: [

            Color(0xffFF9800),

           Color(0xffF57C00),
            //Color(0xFFC97A00),
    //Color(0xFFB85C00),

          ],

          begin: Alignment.topLeft,

          end: Alignment.bottomRight,

        ),

        boxShadow: [

          BoxShadow(

            color: Colors.black.withOpacity(0.25),

           // color: Colors.orange.shade200,

            blurRadius: 10,

            offset: const Offset(0, 5),

          ),

        ],

      ),

      child: Column(

        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Row(

            children: [

              Icon(

                Icons.temple_hindu,

                color: Colors.white,
               // color: Theme.of(context).cardColor,

                size: 34,

              ),

              SizedBox(width: 12),

              Text(

                "🙏 श्री गणेशाय नमः 🙏",

                style: TextStyle(

                 color: Colors.white,
                 //color: Theme.of(context).cardColor,

                  fontWeight: FontWeight.bold,

                  fontSize: 18,

                ),

              ),

            ],

          ),

          const SizedBox(height: 25),

          const Text(

            "Welcome",

            style: TextStyle(

              color: Colors.white70,

              fontSize: 16,

            ),

          ),

          const SizedBox(height: 6),

          Text(

            data["mandalName"] ?? "",

            style: TextStyle(

              color: Colors.white,
              //color: Theme.of(context).cardColor,

              fontWeight: FontWeight.bold,

              fontSize: 26,

            ),

          ),

          const SizedBox(height: 12),

          const Text(

            "Ganeshutsav 2026",

            style: TextStyle(

              color: Colors.white70,

              fontSize: 16,

            ),

          ),

        ],

      ),

    ),

    const SizedBox(height: 35),

    //-------------------------------------------------------
    // Quick Action Title
    //-------------------------------------------------------

     Row(

      children: [

        Icon(
          Icons.flash_on,
          color: Colors.deepOrange,

        ),

        SizedBox(width: 8),

        Text(
          "Quick Actions",

          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurface,

            fontWeight: FontWeight.bold,

            fontSize: 22,

          ),

        ),

      ],

    ),

    const SizedBox(height: 20),

    //-------------------------------------------------------
    // Grid
    //-------------------------------------------------------

    GridView.count(

      shrinkWrap: true,

      physics:
          const NeverScrollableScrollPhysics(),

      crossAxisCount: 2,

      crossAxisSpacing: 15,

      mainAxisSpacing: 15,

      childAspectRatio: 1.15,

      children: [

        dashboardCard(

          context,

          Icons.person_add,

          "Add Donor",

          Colors.orange,

          const AddDonationScreen(),

        ),

        dashboardCard(

          context,

          Icons.people,

          "Donor List",

          Colors.blue,

          const ViewDonorsScreen(),

        ),

        dashboardCard(

          context,

          Icons.account_balance_wallet,

          "Expenses",

          Colors.green,

          const AddExpenseScreen(),

        ),

        dashboardCard(

          context,

          Icons.receipt_long,

          "View Expenses",

          Colors.purple,

          const ViewExpensesScreen(),

        ),

        dashboardCard(

          context,

          Icons.bar_chart,

          "Summary",

          Colors.red,

          const SummaryScreen(),

        ),
        dashboardCard(
        context,
        Icons.picture_as_pdf,
        "Reports",
        Colors.teal,
        const ReportScreen(),
      ),

        

      ],

    ),
              ],
        );
      },
    ),
      )
  );
}

///
/// Dashboard Card
///
}
Widget dashboardCard(
  BuildContext context,
  IconData icon,
  String title,
  Color color,
  Widget page,
) {
  return InkWell(
    borderRadius: BorderRadius.circular(22),
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => page,
        ),
      );
    },
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        //color: Colors.white,
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            //color: Colors.grey.shade300,
            color: Theme.of(context).brightness == Brightness.dark
    ? Colors.black54
    : Colors.grey.shade300,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: color.withOpacity(.15),
            child: Icon(
              icon,
              color: color,
              size: 32,
            ),
          ),

          /*CircleAvatar(
  radius: 40,
  backgroundColor: Colors.white,  
  backgroundImage: logoBytes != null
      ? MemoryImage(logoBytes)
      : null,
  child: logoBytes == null
      ? const Icon(
          Icons.temple_hindu,
          size: 42,
          color: Colors.deepOrange,
        )
      : null,
      temporary deleted 
),*/

          const SizedBox(height: 15),

          Text(
            title,
            style:  TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  );
}