import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ExpenseDetailsScreen extends StatefulWidget {
final String docId;
final Map<String, dynamic> data;

const ExpenseDetailsScreen({
super.key,
required this.docId,
required this.data,
});

@override
State<ExpenseDetailsScreen> createState() =>
_ExpenseDetailsScreenState();
}

class _ExpenseDetailsScreenState
extends State<ExpenseDetailsScreen> {
late TextEditingController paidController;

late double totalAmount;

@override
void initState() {
super.initState();


totalAmount =
    (widget.data['totalAmount'] ?? 0).toDouble();

paidController = TextEditingController(
  text: widget.data['paidAmount'].toString(),
);


}

Future<void> updateExpense() async {
double newPaid =
double.tryParse(paidController.text) ?? 0;


if (newPaid > totalAmount) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        "Paid amount cannot exceed Total Amount",
      ),
    ),
  );
  return;
}

double newPending =
    totalAmount - newPaid;

await FirebaseFirestore.instance
    .collection('mandals')
    .doc(FirebaseAuth.instance.currentUser!.uid)
    .collection('expenses')
    .doc(widget.docId)
    .update({
  'paidAmount': newPaid,
  'pendingAmount': newPending,
});

ScaffoldMessenger.of(context).showSnackBar(
  const SnackBar(
    content: Text(
      "Expense Updated Successfully",
    ),
  ),
);

Navigator.pop(context);

}
/*
Future<void> deleteExpense() async {
await FirebaseFirestore.instance
.collection('mandals')
.doc(FirebaseAuth.instance.currentUser!.uid)
.collection('expenses')
.doc(widget.docId)
.delete();


ScaffoldMessenger.of(context).showSnackBar(
  const SnackBar(
    content: Text("Expense Deleted"),
  ),
);

Navigator.pop(context);


}
*/

Future<void> deleteExpense() async {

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
              Icons.warning_amber_rounded,
              color: Colors.red,
            ),
            SizedBox(width: 10),
            Text("Delete Expense"),
          ],
        ),
        content: const Text(
          "Are you sure you want to delete this expense?\n\nThis action cannot be undone.",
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
            onPressed: () {
              Navigator.pop(context, true);
            },
            icon: const Icon(Icons.delete),
            label: const Text("Delete"),
          ),

        ],
      );
    },
  );

  if (confirm != true) return;

  await FirebaseFirestore.instance
    .collection('mandals')
    .doc(FirebaseAuth.instance.currentUser!.uid)
    .collection('expenses')
    .doc(widget.docId)
    .delete();

  if (!context.mounted) return;

  Navigator.pop(context);

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Expense deleted successfully"),
    ),
  );
}

@override
Widget build(BuildContext context) {
final data = widget.data;


return Scaffold(
  appBar: AppBar(
    title: const Text("Expense Details"),
  ),
  body: Padding(
    padding: const EdgeInsets.all(20),
    child: ListView(
      children: [

        Text(
          data['expenseName'] ?? '',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 20),

        Text(
          "Total Amount : ₹${data['totalAmount']}",
        ),

        const SizedBox(height: 10),

        Text(
          "Current Paid : ₹${data['paidAmount']}",
        ),

        const SizedBox(height: 10),

        Text(
          "Current Pending : ₹${data['pendingAmount']}",
        ),

        const SizedBox(height: 10),

        Text(
          "Payment Mode : ${data['paymentMode']}",
        ),

        const SizedBox(height: 10),

        Text(
          "Date : ${data['date']}",
        ),

        const SizedBox(height: 30),

        TextField(
          controller: paidController,
          keyboardType:
              TextInputType.number,
          decoration:
              const InputDecoration(
            labelText:
                "Update Paid Amount",
            border:
                OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 20),

        ElevatedButton(
          onPressed: updateExpense,
          child: const Text(
            "Update Expense",
          ),
        ),

        const SizedBox(height: 15),

        ElevatedButton(
          onPressed: deleteExpense,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
          ),
          child: const Text(
            "Delete Expense",
          ),
        ),
      ],
    ),
  ),
);

}
}
