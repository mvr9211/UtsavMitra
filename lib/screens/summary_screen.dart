import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mandal Summary"),
      ),
      body: FutureBuilder(

        /*future: Future.wait([
          FirebaseFirestore.instance
          .collection('mandals')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .collection('donations')
          .get(),

          FirebaseFirestore.instance
          .collection('mandals')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .collection('expenses')
          .get(),
          ]),  */
          future: Future.wait([
  FirebaseFirestore.instance
      .collection('mandals')
      .doc(FirebaseAuth.instance.currentUser!.uid)
      .collection('donations')
      .get(),

  FirebaseFirestore.instance
      .collection('mandals')
      .doc(FirebaseAuth.instance.currentUser!.uid)
      .collection('expenses')
      .get(),

  FirebaseFirestore.instance
      .collection('mandals')
      .doc(FirebaseAuth.instance.currentUser!.uid)
      .get(),
]),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final donationDocs =
              (snapshot.data![0] as QuerySnapshot).docs;

          final expenseDocs =
              (snapshot.data![1] as QuerySnapshot).docs;
          final mandalDoc =
    snapshot.data![2] as DocumentSnapshot;

final mandalData =
    mandalDoc.data() as Map<String, dynamic>;

double openingBalance =
    (mandalData["openingBalance"] ?? 0).toDouble();

          int totalDonors = donationDocs.length;

          double totalCollection = 0;
          double totalExpense = 0;
          double totalPaid = 0;
          double totalPending = 0;

          for (var doc in donationDocs) {
            final data =
                doc.data() as Map<String, dynamic>;

            totalCollection +=
                (data['amount'] ?? 0).toDouble();
          }

          for (var doc in expenseDocs) {
            final data =
                doc.data() as Map<String, dynamic>;

            totalExpense +=
                (data['totalAmount'] ?? 0).toDouble();

            totalPaid +=
                (data['paidAmount'] ?? 0).toDouble();

            totalPending +=
                (data['pendingAmount'] ?? 0).toDouble();
          }

          //double balance =              totalCollection - totalPaid;

          double balance =    openingBalance +    totalCollection -     totalPaid;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [

              Card(
                child: ListTile(
                  leading: const Icon(Icons.people),
                  title: const Text("Total Donors"),
                  trailing: Text(
                    totalDonors.toString(),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              Card(
  child: ListTile(
    leading: const Icon(Icons.account_balance),
    title: const Text("Opening Balance"),
    trailing: Text(
      "₹${openingBalance.toInt()}",
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
),

              Card(
                child: ListTile(
                  leading: const Icon(Icons.currency_rupee),
                  title: const Text("Total Collection"),
                  trailing: Text(
                    "₹${totalCollection.toInt()}",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              Card(
                child: ListTile(
                  leading: const Icon(Icons.money_off),
                  title: const Text("Total Expense"),
                  trailing: Text(
                    "₹${totalExpense.toInt()}",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              Card(
                child: ListTile(
                  leading: const Icon(Icons.check_circle),
                  title: const Text("Total Paid"),
                  trailing: Text(
                    "₹${totalPaid.toInt()}",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              Card(
                child: ListTile(
                  leading: const Icon(Icons.pending_actions),
                  title: const Text("Total Pending"),
                  trailing: Text(
                    "₹${totalPending.toInt()}",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              Card(
                //color: Colors.green.shade100,
                color: Theme.of(context).brightness == Brightness.dark
    ? const Color(0xFF1E3A2A) // Dark green
    : Colors.green.shade100,
                child: ListTile(
                  leading: const Icon(Icons.account_balance_wallet),
                  title: const Text("Current Balance"),
                  trailing: Text(
                    "₹${balance.toInt()}",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}