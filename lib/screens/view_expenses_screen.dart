import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'expense_details_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ViewExpensesScreen extends StatefulWidget {
  const ViewExpensesScreen({super.key});

  @override
  State<ViewExpensesScreen> createState() =>
      _ViewExpensesScreenState();
}

class _ViewExpensesScreenState
    extends State<ViewExpensesScreen> {

  String searchText = "";

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text("View Expenses"),
actions: [
StreamBuilder<QuerySnapshot>(
stream: FirebaseFirestore.instance
    .collection('mandals')
    .doc(FirebaseAuth.instance.currentUser!.uid)
    .collection('expenses')
    .snapshots(),
builder: (context, snapshot) {
double totalExpense = 0;


          if (snapshot.hasData) {
            for (var doc in snapshot.data!.docs) {
              final data =
                  doc.data() as Map<String, dynamic>;

              totalExpense +=
                  (data['totalAmount'] ?? 0)
                      .toDouble();
            }
          }

          return Padding(
            padding:
                const EdgeInsets.only(right: 15),
            child: Center(
              child: Text(
                "₹${totalExpense.toInt()}",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    ],
  ),

  body: Column(
  children: [

    Padding(
      padding: const EdgeInsets.all(10),
      child: TextField(
        decoration: const InputDecoration(
          hintText: "Search Expense",
          prefixIcon: Icon(Icons.search),
          border: OutlineInputBorder(),
        ),
        onChanged: (value) {
          setState(() {
            searchText =
                value.toLowerCase();
          });
        },
      ),
    ),

    Expanded(
      child: StreamBuilder<QuerySnapshot>(
    stream: FirebaseFirestore.instance
        .collection('mandals')
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .collection('expenses')
        .orderBy(
          'createdAt',
          descending: true,
        )
        .snapshots(),
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return const Center(
          child:
              Text("Error loading expenses"),
        );
      }

      if (snapshot.connectionState ==
          ConnectionState.waiting) {
        return const Center(
          child:
              CircularProgressIndicator(),
        );
      }

      final docs = snapshot.data!.docs;

      if (docs.isEmpty) {
        return const Center(
          child: Text("No Expenses Found"),
        );
      }

      return ListView.builder(
        itemCount: docs.length,
        itemBuilder: (context, index) {
          final data =
              docs[index].data()
                  as Map<String, dynamic>;
          
          final expenseName =
    (data['expenseName'] ?? '')
        .toString()
        .toLowerCase();

final date =
    (data['date'] ?? '')
        .toString()
        .toLowerCase();

if (searchText.isNotEmpty &&
    !expenseName.contains(searchText) &&
    !date.contains(searchText)) {
  return const SizedBox();
}

          return Card(
            margin:
                const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),
            child: ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ExpenseDetailsScreen(
                      docId: docs[index].id,
                      data: data,
                    ),
                  ),
                );
              },
              leading: const CircleAvatar(
                child: Icon(
                  Icons.money_off,
                ),
              ),
              title: Text(
                data['expenseName'] ?? '',
              ),
              subtitle: Text(
                "Paid: ₹${data['paidAmount']}\n"
                "Pending: ₹${data['pendingAmount']}\n"
                "Mode: ${data['paymentMode']}\n"
                "Date: ${data['date'] ?? ''}",
              ),
              trailing: Text(
                "₹${data['totalAmount']}",
                style: const TextStyle(
                  fontWeight:
                      FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          );
        },
      );
    },
  ),
),
],
),
);


}
}
