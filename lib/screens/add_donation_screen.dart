import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
//import 'package:http/http.dart' as http;
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';
//import 'donor_details_screen.dart';
//import 'package:open_filex/open_filex.dart';
//import '../services/receipt_service.dart';
import 'package:open_file/open_file.dart';
import 'package:connectivity_plus/connectivity_plus.dart';


class AddDonationScreen extends StatefulWidget {
const AddDonationScreen({super.key});

@override
State<AddDonationScreen> createState() => _AddDonationScreenState();
}

class _AddDonationScreenState extends State<AddDonationScreen> {

   String getCurrentDate() {
    final now = DateTime.now();

    return "${now.day.toString().padLeft(2, '0')}-"
        "${now.month.toString().padLeft(2, '0')}-"
        "${now.year}";
  }
  
final donorNameController = TextEditingController();
final mobileController = TextEditingController();
final amountController = TextEditingController();


String paymentMode = "Cash";

bool isSaving = false;

bool isValidName(String name) {
  final regex = RegExp(r'^[A-Za-z ]+$');
  return regex.hasMatch(name.trim());
}



Future<void> saveDonation() async {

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

/*
setState(() {
  isSaving = true;
});
*/
/*
if (donorNameController.text.isEmpty ||
mobileController.text.isEmpty ||
amountController.text.isEmpty) {
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text("Please fill all fields"),
),
);
return;
}*/

// -------------------------
// Empty Validation
// -------------------------

if (donorNameController.text.trim().isEmpty ||
    mobileController.text.trim().isEmpty ||
    amountController.text.trim().isEmpty) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Please fill all fields."),
    ),
  );
  return;
}

// -------------------------
// Donor Name Validation
// -------------------------

if (!isValidName(donorNameController.text)) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        "Donor name should contain only alphabets.",
      ),
    ),
  );
  return;
}

// -------------------------
// Mobile Validation
// -------------------------

final mobile = mobileController.text.trim();

if (!RegExp(r'^[6-9][0-9]{9}$').hasMatch(mobile)) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        "Enter a valid 10-digit mobile number.",
      ),
    ),
  );
  return;
}

// -------------------------
// Amount Validation
// -------------------------

// -------------------------
// Amount Validation
// -------------------------

final amount = double.tryParse(amountController.text.trim());

if (amount == null) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Please enter a valid donation amount."),
    ),
  );
  return;
}

// Negative amount validation
if (amount < 0) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Donation amount cannot be negative."),
    ),
  );
  return;
}

// Zero amount validation
if (amount == 0) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Donation amount must be greater than ₹0."),
    ),
  );
  return;
}

if (mobileController.text.length != 10) {
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text("Mobile number must be 10 digits"),
),
);
return;
}

setState(() {
  isSaving = true;
});

try {
final uid = FirebaseAuth.instance.currentUser!.uid;


final existingDonor = await FirebaseFirestore.instance
    .collection('mandals')
    .doc(uid)
    .collection('donations')
    .where(
      'mobile',
      isEqualTo: mobileController.text.trim(),
    )
    .get();

if (existingDonor.docs.isNotEmpty) {
  final doc = existingDonor.docs.first;

  final oldAmount =
      (doc['amount'] ?? 0).toDouble();

  //final newAmount =
   //   double.parse(amountController.text);

   final newAmount = amount;

  await doc.reference.update({
    'amount': oldAmount + newAmount,
    'date': getCurrentDate(),
  });

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        "Existing donor updated successfully",
      ),
    ),
  );
} else {
  final mandalRef = FirebaseFirestore.instance
    .collection('mandals')
    .doc(uid);

final mandalDoc = await mandalRef.get();

int counter =
    (mandalDoc.data()?['receiptCounter'] ?? 0);

counter++;

await mandalRef.update({
  'receiptCounter': counter,
});

String receiptNo =
    "GM${DateTime.now().year}-${counter.toString().padLeft(4, '0')}";
  
  await FirebaseFirestore.instance
      .collection('mandals')
      .doc(uid)
      .collection('donations')
      .add({   
    /* final docRef = await FirebaseFirestore.instance
      .collection('mandals')
      .doc(uid)
      .collection('donations')
      .add({*/

    "receiptNo": receiptNo,
    "donorName":
        donorNameController.text.trim(),
    "mobile":
        mobileController.text.trim(),
    "amount":amount,
        //double.parse(amountController.text),
    "paymentMode": paymentMode,
    "date": getCurrentDate(),
    "createdAt": DateTime.now(),
  });


  //--------------------------------------------------
// Generate Receipt PDF
//--------------------------------------------------

/*
final pdfFile = await ReceiptService.generateReceipt(
  receiptNo: receiptNo,
  donorName: donorNameController.text.trim(),
  mobile: mobileController.text.trim(),
  amount: double.parse(amountController.text),
  paymentMode: paymentMode,
  date: getCurrentDate(),
  mandalName: mandalDoc['mandalName'],
);
*/

//--------------------------------------------------
// Open PDF
//--------------------------------------------------

//await OpenFile.open(pdfFile.path);

/*
  final docRef = await FirebaseFirestore.instance
    .collection('mandals')
    .doc(uid)
    .collection('donations')
    .add({
  "receiptNo": receiptNo,
  "donorName": donorNameController.text.trim(),
  "mobile": mobileController.text.trim(),
  "amount": double.parse(amountController.text),
  "paymentMode": paymentMode,
  "date": getCurrentDate(),
  "createdAt": DateTime.now(),
});
*/
//chnage for auto pdf
/*final donorData = {
  "docId": docRef.id,
  "receiptNo": receiptNo,
  "donorName": donorNameController.text.trim(),
  "mobile": mobileController.text.trim(),
  "amount": double.parse(amountController.text),
  "paymentMode": paymentMode,
  "date": getCurrentDate(),
};*/

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        "Donation Saved Successfully",
      ),
    ),
  );
  //change here for auto pdf 
  /*
  Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => DonorDetailsScreen(
      data: donorData,
      docId: docRef.id,
    ),
  ),
);*/
}

donorNameController.clear();
mobileController.clear();
amountController.clear();

setState(() {
  paymentMode = "Cash";
});

//new add
setState(() {
  isSaving = false;
});


//}
 /* catch (e) {

  setState(() {
  isSaving = false;
});
ScaffoldMessenger.of(context).showSnackBar(
  
SnackBar(
content: Text(e.toString()),
),
);
}*/

} on FirebaseException catch (e) {

  setState(() {
    isSaving = false;
  });

  String message;

  if (e.code == "unavailable") {
    message = "No internet connection. Please check your network.";
  } else {
    message = e.message ?? "Failed to save donation.";
  }

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
    ),
  );
}

finally {
  if (mounted) {
    setState(() {
      isSaving = false;
    });
  }
}
}


@override
void dispose() {
donorNameController.dispose();
mobileController.dispose();
amountController.dispose();
super.dispose();
}

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text("Add Donation"),
),
body: SingleChildScrollView(
padding: const EdgeInsets.all(16),
child: Column(
children: [
TextField(
controller: donorNameController,
decoration: const InputDecoration(
labelText: "Donor Name",
border: OutlineInputBorder(),
),
),


        const SizedBox(height: 15),

        TextField(
        controller: mobileController,
        keyboardType: TextInputType.phone,
        maxLength: 10,
        decoration: const InputDecoration(
        labelText: "Mobile Number",
        border: OutlineInputBorder(),
        ),
        ),


        const SizedBox(height: 15),

        TextField(
          controller: amountController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: "Amount",
            border: OutlineInputBorder(),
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
            onPressed: isSaving ? null : saveDonation,
            /*

            child: const Text(
              "Save Donation",
              style: TextStyle(fontSize: 18),
            ),*/

            child: isSaving
    ? const SizedBox(
        height: 22,
        width: 22,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          color: Colors.white,
        ),
      )
    : const Text(
        "Save Donation",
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
