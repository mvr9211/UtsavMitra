import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'donor_details_screen.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ViewDonorsScreen extends StatefulWidget {
  const ViewDonorsScreen({super.key});

  @override
  State<ViewDonorsScreen> createState() =>
      _ViewDonorsScreenState();
}

class _ViewDonorsScreenState
    extends State<ViewDonorsScreen> {

  String searchText = "";
 // const ViewDonorsScreen({super.key});

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text("View Donors"),
actions: [
StreamBuilder<QuerySnapshot>(
stream: FirebaseFirestore.instance
    .collection('mandals')
    .doc(FirebaseAuth.instance.currentUser!.uid)
    .collection('donations')
    .snapshots(),
builder: (context, snapshot) {


    double totalCollection = 0;

    if (snapshot.hasData) {
      for (var doc in snapshot.data!.docs) {
        final data =
            doc.data() as Map<String, dynamic>;
        final donorName =
          (data['donorName'] ?? '')
              .toString()
              .toLowerCase();

     /* if (searchText.isNotEmpty && !donorName.contains(searchText))
       {
        return const SizedBox();
}*/

        totalCollection +=
            (data['amount'] ?? 0).toDouble();
      }
    }

    return Padding(
padding: const EdgeInsets.only(right: 15),
child: Row(
mainAxisSize: MainAxisSize.min,
children: [
Text(
"👥 ${snapshot.data?.docs.length ?? 0}",
style: const TextStyle(
fontWeight: FontWeight.bold,
),
),
const SizedBox(width: 10),
Text(
"₹${totalCollection.toInt()}",
style: const TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
),
),
],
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
          hintText: "Search Donor",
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
.collection('donations')
.orderBy('createdAt', descending: true)
.snapshots(),
builder: (context, snapshot) {
if (snapshot.hasError) {
return const Center(
child: Text("Error loading donors"),
);
}


      if (snapshot.connectionState ==
          ConnectionState.waiting) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      }

      final allDocs = snapshot.data!.docs;

final docs = allDocs.where((doc) {

  final data =
      doc.data() as Map<String, dynamic>;

  final donorName =
      (data['donorName'] ?? '')
          .toString()
          .toLowerCase();

  final receiptNo =
      (data['receiptNo'] ?? '')
          .toString()
          .toLowerCase();

  final mobile =
      (data['mobile'] ?? '')
          .toString()
          .toLowerCase();

  return donorName.contains(searchText) ||
      receiptNo.contains(searchText) ||
      mobile.contains(searchText);

}).toList();

      if (docs.isEmpty) {
        return const Center(
          child: Text("No Donors Found"),
        );
      }

      return ListView.builder(
        itemCount: docs.length,
        itemBuilder: (context, index) {
          final data =
              docs[index].data() as Map<String, dynamic>;

          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),
            child: ListTile(
              onTap: () async  {
            //  Navigator.push(
             // context,
             // MaterialPageRoute(
              //builder: (_) => DonorDetailsScreen(
              await Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => DonorDetailsScreen(

              data: {
                ...data,
                "docId": docs[index].id,
              },
            ),
              ),
              );
              if (mounted) {
  setState(() {});
}
              },
              leading: const CircleAvatar(
              child: Icon(Icons.person),
              ),

              
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Text(
                data['receiptNo'] ?? '',
                style: const TextStyle(
                color: Colors.blue, 
                fontWeight: FontWeight.bold,
                fontSize: 12,
                ),
                ),
                Text(
                data['donorName'] ?? '',
                ),
                ],
                ),

              subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text(data['mobile'] ?? ''),
              Text("Mode: ${data['paymentMode']}"),
              Text("Date: ${data['date'] ?? ''}"),
              ],
              ),
              trailing: Text(
                "₹ ${data['amount']}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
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