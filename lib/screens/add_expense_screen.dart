import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:async';


class AddExpenseScreen extends StatefulWidget {
const AddExpenseScreen({super.key});

@override
State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  String getCurrentDate() {
final now = DateTime.now();

return "${now.day.toString().padLeft(2, '0')}-"
"${now.month.toString().padLeft(2, '0')}-"
"${now.year}";
}

final expenseNameController = TextEditingController();
final totalAmountController = TextEditingController();
final paidAmountController = TextEditingController();

String paymentMode = "Cash";

bool isSaving = false;

bool isValidExpenseName(String name) {
  final regex = RegExp(r'^[A-Za-z ]+$');
  return regex.hasMatch(name.trim());
}

double pendingAmount = 0;

void calculatePending() {
double total =
double.tryParse(totalAmountController.text) ?? 0;


double paid =
    double.tryParse(paidAmountController.text) ?? 0;

if (!mounted) return;

setState(() {
  pendingAmount = total - paid;
});


}

Future<void> saveExpense() async {


  if (isSaving) return;

  final connectivityResult = await Connectivity().checkConnectivity();

if (connectivityResult.contains(ConnectivityResult.none)) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        "No internet connection. Please check your network.",
      ),
    ),
  );
  return;
}

  if (!mounted) return;
  
  setState(() {
    isSaving = true;
  });

  try {

/* if (expenseNameController.text.trim().isEmpty ||
    totalAmountController.text.trim().isEmpty ||
    paidAmountController.text.trim().isEmpty) {

  setState(() {
    isSaving = false;
  });

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Please fill all fields."),
    ),
  );

  return;
} */

// -------------------------
// Empty Validation
// -------------------------

if (expenseNameController.text.trim().isEmpty ||
    totalAmountController.text.trim().isEmpty ||
    paidAmountController.text.trim().isEmpty) {

  if (!mounted) return;

  setState(() {
    isSaving = false;
  });

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Please fill all fields."),
    ),
  );
  return;
}

// -------------------------
// Expense Name Validation
// -------------------------

if (!isValidExpenseName(expenseNameController.text)) {

  if (!mounted) return;

  setState(() {
    isSaving = false;
  });

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        "Expense name should contain only alphabets.",
      ),
    ),
  );
  return;
}

// -------------------------
// Total Amount Validation
// -------------------------

final totalAmount =
    double.tryParse(totalAmountController.text.trim());

if (totalAmount == null) {
  if (!mounted) return;

  setState(() {
    isSaving = false;
  });

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Please enter a valid total amount."),
    ),
  );
  return;
}

if (totalAmount < 0) {

  if (!mounted) return;
  setState(() {
    isSaving = false;
  });

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Total amount cannot be negative."),
    ),
  );
  return;
}

if (totalAmount == 0) {

  if (!mounted) return;
  setState(() {
    isSaving = false;
  });

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Total amount must be greater than ₹0."),
    ),
  );
  return;
}

// -------------------------
// Paid Amount Validation
// -------------------------

final paidAmount =
    double.tryParse(paidAmountController.text.trim());

if (paidAmount == null) {
  if (!mounted) return;

  setState(() {
    isSaving = false;
  });

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Please enter a valid paid amount."),
    ),
  );
  return;
}

if (paidAmount < 0) {

  if (!mounted) return;
  setState(() {
    isSaving = false;
  });

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Paid amount cannot be negative."),
    ),
  );
  return;
}

if (paidAmount > totalAmount) {

  if (!mounted) return;
  setState(() {
    isSaving = false;
  });

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        "Paid amount cannot be greater than total amount.",
      ),
    ),
  );
  return;
}

// -------------------------
// Calculate Pending Amount
// -------------------------

pendingAmount = totalAmount - paidAmount;



final uid = FirebaseAuth.instance.currentUser!.uid;

await FirebaseFirestore.instance
    .collection('mandals')
    .doc(uid)
    .collection('expenses')
    .add({
'expenseName': expenseNameController.text.trim(),
// 'totalAmount': double.parse(totalAmountController.text),
// 'paidAmount': double.parse(paidAmountController.text),
'totalAmount': totalAmount,
'paidAmount': paidAmount,
'pendingAmount': pendingAmount,
'paymentMode': paymentMode,
'date': getCurrentDate(),
'createdAt': DateTime.now(),
})
    .timeout(
      const Duration(seconds: 10),
    );

if (!mounted) return;

ScaffoldMessenger.of(context).showSnackBar(
  const SnackBar(
    content: Text("Expense Saved Successfully"),
  ),
);

expenseNameController.clear();
totalAmountController.clear();
paidAmountController.clear();
if (!mounted) return;
setState(() {
  pendingAmount = 0;
});
if (!mounted) return;
setState(() {
  isSaving = false;
});

// }
/*catch (e) {

  setState(() {
    isSaving = false;
  });

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(e.toString()),
    ),
  );

}*/
/*
} on FirebaseException catch (e) {
  if (!mounted) return;

  setState(() {
    isSaving = false;
  });

  String message;

  if (e.code == "unavailable") {
    message = "No internet connection. Please check your network.";
  } else {
    message = e.message ?? "Failed to save expense.";
  }

  if (!mounted) return;

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
    ),
  );
}

*/
} on TimeoutException {

  if (!mounted) return;

  setState(() {
    isSaving = false;
  });

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        "No internet connection. Please check your network.",
      ),
    ),
  );

} on FirebaseException catch (e) {

  if (!mounted) return;

  setState(() {
    isSaving = false;
  });

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        e.message ?? "Failed to save expense.",
      ),
    ),
  );
}


}

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text("Add Expense"),
),
body: SingleChildScrollView(
padding: const EdgeInsets.all(16),
child: Column(
children: [


        TextField(
          controller: expenseNameController,
          decoration: const InputDecoration(
            labelText: "Expense Name",
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 15),

        TextField(
          controller: totalAmountController,
          keyboardType: TextInputType.number,
          onChanged: (_) => calculatePending(),
          decoration: const InputDecoration(
            labelText: "Total Amount",
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 15),

        TextField(
          controller: paidAmountController,
          keyboardType: TextInputType.number,
          onChanged: (_) => calculatePending(),
          decoration: const InputDecoration(
            labelText: "Paid Amount",
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 15),

        TextField(
          readOnly: true,
          decoration: InputDecoration(
            labelText:
                "Pending Amount : ₹$pendingAmount",
            border: const OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 15),

        DropdownButtonFormField<String>(
          value: paymentMode,
          decoration: const InputDecoration(
            labelText: "Payment Mode",
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(
              value: "Cash",
              child: Text("Cash"),
            ),
            DropdownMenuItem(
              value: "UPI",
              child: Text("UPI"),
            ),
            DropdownMenuItem(
              value: "Bank Transfer",
              child: Text("Bank Transfer"),
            ),
          ],
          onChanged: (value) {

            if (!mounted) return;

            if (!mounted) return;

            setState(() {
              paymentMode = value!;
            });
          },
        ),

        const SizedBox(height: 25),

        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: saveExpense,
            child: const Text(
              "Save Expense",
              style: TextStyle(fontSize: 18),
            ),
          ),
        ),
      ],
    ),
  ),
);


}
}
