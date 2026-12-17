import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:open_file/open_file.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';
import 'package:cross_file/cross_file.dart';
import 'package:url_launcher/url_launcher.dart';
//import 'package:flutter/services.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'dart:convert';
import 'package:number_to_words/number_to_words.dart';
//import 'package:http/http.dart' as http;
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';
class DonorDetailsScreen extends StatelessWidget {

String toTitleCase(String text) {
  return text
      .split(' ')
      .map((word) {
        if (word.isEmpty) return word;
        return word[0].toUpperCase() +
            word.substring(1).toLowerCase();
      })
      .join(' ');
}
final Map<String, dynamic> data;
//final Map<String, dynamic> data;  

Future<void> generatePdf(BuildContext context) async {

  final font = pw.Font.ttf(
  await rootBundle.load(
    "assets/fonts/NotoSansDevanagari-Regular.ttf",
  ),
);

/* final boldFont = pw.Font.ttf(
  await rootBundle.load(
    "assets/fonts/NotoSansDevanagari-Bold.ttf",
  ),
);*/


  final uid = FirebaseAuth.instance.currentUser!.uid;

  final mandalDoc = await FirebaseFirestore.instance
      .collection("mandals")
      .doc(uid)
      .get();
  final mandalData =
    mandalDoc.data() as Map<String, dynamic>?;

  final mandalName =
    mandalData?["mandalName"] ?? "Ganesh Mandal";

  final logoBase64 = mandalData?["logoImage"];

pw.MemoryImage? logo;

if (logoBase64 != null && logoBase64.isNotEmpty) {
  logo = pw.MemoryImage(
    base64Decode(logoBase64),
  );
}

/* final logoUrl =
    data?["logo"] ?? ""; */

/*
 pw.MemoryImage? logo;

  if (logoUrl.isNotEmpty) {
    final response = await http.get(
      Uri.parse(logoUrl),
    );

    if (response.statusCode == 200) {
      logo = pw.MemoryImage(
        response.bodyBytes,
      );
    }
  }
  */
  final pdf = pw.Document();
//changes font 
  final theme = pw.ThemeData.withFont(
  base: font,
);


  /*final pageTheme = pw.PageTheme(
    margin: const pw.EdgeInsets.all(25),
  );*/
  final pageTheme = pw.PageTheme(
  theme: theme,
  pageFormat: PdfPageFormat.a4,
  margin: const pw.EdgeInsets.all(25),
);

  final amount =
    double.parse(data['amount'].toString()).toInt();

final amountInWords =
    NumberToWord().convert('en-in', amount);

    final appLogoBytes =
    (await rootBundle.load("assets/images/app_logo.png"))
        .buffer
        .asUint8List();

final appLogo = pw.MemoryImage(appLogoBytes);

  pdf.addPage(

    pw.MultiPage(
      //theme: theme, // chnaeg s

      pageTheme: pageTheme,

      build: (context) {

        return [

          //---------------------------------------------------
          // Header
          //---------------------------------------------------

/*
          pw.Container(

            padding: const pw.EdgeInsets.all(15),

            decoration: pw.BoxDecoration(

              color: PdfColors.orange700,

              borderRadius:
                  pw.BorderRadius.circular(8),

            ),

            
            child: pw.Column(
              */


              /*pw.Row(
  mainAxisAlignment: pw.MainAxisAlignment.center,
  children: [
    pw.Container(

      width: 340,

      padding: const pw.EdgeInsets.all(15),

      decoration: pw.BoxDecoration(

        color: PdfColors.orange700,

        borderRadius:
            pw.BorderRadius.circular(8),

      ),

      child: pw.Column(
  children: [
    
/*
    if (logo != null)
      pw.Container(
        height: 80,
        width: 80,
        child: pw.Image(
          logo,
          fit: pw.BoxFit.contain,
        ),
      ),

    if (logo != null)
      pw.SizedBox(height: 10),
*/
    pw.Text(
      mandalName,
      style: pw.TextStyle(
        fontSize: 24,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.white,
      ),
    ),

    pw.SizedBox(height: 8),

    pw.Text(
      "DONATION RECEIPT",
      style: pw.TextStyle(
        fontSize: 18,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.white,
      ),
    ),

    pw.Text(
      "Ganeshotsav 2026",
      style: pw.TextStyle(
        color: PdfColors.white,
      ),
    ),
  //],
//),


          //),
      ],
    ),
  ),

],
),
*/
/*
pw.Row(
  crossAxisAlignment: pw.CrossAxisAlignment.center,
  children: [

    if (logo != null)
      pw.Container(
        width: 120,
        height: 120,
        alignment: pw.Alignment.center,
        child: pw.Image(
          logo,
          fit: pw.BoxFit.contain,
        ),
      ),

    if (logo != null)
      pw.SizedBox(width: 25),

    pw.Expanded(
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [

          pw.Text(
            mandalName,
            style: pw.TextStyle(
              fontSize: 24,
              fontWeight: pw.FontWeight.bold,
            ),
          ),

          pw.SizedBox(height: 5),

          pw.Text(
            "DONATION RECEIPT",
            style: pw.TextStyle(
              fontSize: 20,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.orange700,
            ),
          ),

          pw.SizedBox(height: 5),

          pw.Text(
            "Ganeshotsav 2026",
            style: const pw.TextStyle(
              fontSize: 12,
            ),
          ),

        ],
      ),
    ),

  ],
),
*/

pw.Row(
  crossAxisAlignment: pw.CrossAxisAlignment.center,
  children: [

    // Mandal Logo
    if (logo != null)
      pw.Container(
        width: 100,
        height: 100,
        child: pw.Image(
          logo,
          fit: pw.BoxFit.contain,
        ),
      ),

    if (logo != null)
      pw.SizedBox(width: 20),

    // Mandal Name + Report Title
    pw.Expanded(
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [

          pw.Text(
            mandalName,
            style: pw.TextStyle(
              fontSize: 24,
              fontWeight: pw.FontWeight.bold,
            ),
          ),

          pw.SizedBox(height: 6),

          pw.Text(
            "DONATION RECEIPT",
            style: pw.TextStyle(
              fontSize: 20,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.orange700,
            ),
          ),

          pw.SizedBox(height: 5),

          pw.Text(
            "Ganeshutsav 2026",
            style: const pw.TextStyle(
              fontSize: 12,
            ),
          ),

        ],
      ),
    ),

    // App Logo
    pw.Container(
      width: 90,
      height: 90,
      child: pw.Image(
        appLogo,
        fit: pw.BoxFit.contain,
      ),
    ),

  ],
),
pw.SizedBox(height: 25),

          //pw.SizedBox(height: 20),

          //---------------------------------------------------
          // Receipt Information
          //---------------------------------------------------

          pw.Container(

            decoration: pw.BoxDecoration(

              border: pw.Border.all(),

            ),

            child: pw.Padding(

              padding: const pw.EdgeInsets.all(10),

              child: pw.Row(

                mainAxisAlignment:
                    pw.MainAxisAlignment.spaceBetween,

                children: [

                  pw.Column(

                    crossAxisAlignment:
                        pw.CrossAxisAlignment.start,

                    children: [

                      pw.Text(

                        "Receipt No",

                        style: pw.TextStyle(
                          fontWeight:
                              pw.FontWeight.bold,
                        ),

                      ),

                      pw.Text(
                        "${data['receiptNo']}",
                      ),

                    ],

                  ),

                  pw.Column(

                    crossAxisAlignment:
                        pw.CrossAxisAlignment.end,

                    children: [

                      pw.Text(

                        "Date",

                        style: pw.TextStyle(
                          fontWeight:
                              pw.FontWeight.bold,
                        ),

                      ),

                      pw.Text(
                        "${data['date']}",
                      ),

                    ],

                  ),

                ],

              ),

            ),

          ),

          pw.SizedBox(height: 20),

//---------------------------------------------------
// Donor Details
//---------------------------------------------------

pw.Container(
  width: double.infinity,
  decoration: pw.BoxDecoration(
    border: pw.Border.all(color: PdfColors.grey600),
    borderRadius: pw.BorderRadius.circular(6),
  ),
  padding: const pw.EdgeInsets.all(12),
  child: pw.Column(
    children: [

      pw.Row(
        children: [

          pw.Expanded(
            flex: 2,
            child: pw.Text(
              "Donor Name",
              style: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),

          pw.Expanded(
            flex: 4,
            child: pw.Text(
              "${data['donorName']}",
            ),
          ),

        ],
      ),

      pw.Divider(),

      pw.Row(
        children: [

          pw.Expanded(
            flex: 2,
            child: pw.Text(
              "Mobile Number",
              style: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),

          pw.Expanded(
            flex: 4,
            child: pw.Text(
              "${data['mobile']}",
            ),
          ),

        ],
      ),

      pw.Divider(),

      pw.Row(
        children: [

          pw.Expanded(
            flex: 2,
            child: pw.Text(
              "Payment Mode",
              style: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),

          pw.Expanded(
            flex: 4,
            child: pw.Text(
              "${data['paymentMode']}",
            ),
          ),

        ],
      ),

    ],
  ),
),

pw.SizedBox(height: 20),

//---------------------------------------------------
// Amount Section
//---------------------------------------------------

pw.Container(
  width: double.infinity,
  padding: const pw.EdgeInsets.all(18),
  decoration: pw.BoxDecoration(
    color: PdfColors.orange100,
    border: pw.Border.all(
      color: PdfColors.orange700,
      width: 2,
    ),
    borderRadius: pw.BorderRadius.circular(8),
  ),
  child: pw.Column(
    children: [

      pw.Text(
        "DONATION AMOUNT",
        style: pw.TextStyle(
          fontWeight: pw.FontWeight.bold,
          fontSize: 16,
        ),
      ),

      pw.SizedBox(height: 10),

      pw.Text(
        "Rs. ${data['amount']}",
        style: pw.TextStyle(
          fontSize: 32,
          fontWeight: pw.FontWeight.bold,
          color: PdfColors.red700,
        ),
      ),

    ],
  ),
),

pw.SizedBox(height: 20),

//---------------------------------------------------
// Amount In Words
//---------------------------------------------------

pw.Container(
  width: double.infinity,
  decoration: pw.BoxDecoration(
    border: pw.Border.all(),
    borderRadius: pw.BorderRadius.circular(6),
  ),
  padding: const pw.EdgeInsets.all(12),
  child: pw.Column(
    crossAxisAlignment:
        pw.CrossAxisAlignment.start,
    children: [

      pw.Text(
        "Amount In Words",
        style: pw.TextStyle(
          fontWeight: pw.FontWeight.bold,
          fontSize: 14,
        ),
      ),

      pw.SizedBox(height: 8),

      /*pw.Text(
        "Rupees $amountInWords Only",
        style: const pw.TextStyle(
          fontSize: 13,
        ),
      ), */

      pw.Text(
  "Rupees ${toTitleCase(amountInWords)} Only",
  style: const pw.TextStyle(
    fontSize: 13,
  ),
),

    ],
  ),
),

pw.SizedBox(height: 25),

//---------------------------------------------------
// Purpose
//---------------------------------------------------

pw.Container(
  width: double.infinity,
  padding: const pw.EdgeInsets.all(12),
  decoration: pw.BoxDecoration(
    border: pw.Border.all(),
    borderRadius: pw.BorderRadius.circular(6),
  ),
  child: pw.Row(
    children: [

      pw.Text(
        "Purpose : ",
        style: pw.TextStyle(
          fontWeight: pw.FontWeight.bold,
        ),
      ),

      pw.Text(
        "Ganeshutsav 2026 Vargani",
      ),

    ],
  ),
),

pw.SizedBox(height: 25),

//---------------------------------------------------
// Thank You
//---------------------------------------------------

pw.Center(
  child: pw.Text(
    " Thank You For Your Valuable Contribution ",
    style: pw.TextStyle(
      fontSize: 18,
      fontWeight: pw.FontWeight.bold,
      color: PdfColors.green700,
    ),
  ),
),

pw.SizedBox(height: 8),

pw.Center(
  child: pw.Text(
    "Your support helps us celebrate Ganeshutsav successfully.",
    style: const pw.TextStyle(
      fontSize: 12,
    ),
  ),
),

pw.SizedBox(height: 35),

//---------------------------------------------------
// Footer
//---------------------------------------------------

pw.Row(
  mainAxisAlignment:
      pw.MainAxisAlignment.spaceBetween,
  children: [

    pw.Column(
      children: [

        pw.Container(
          width: 140,
          child: pw.Divider(),
        ),

        pw.Text(
          "Treasurer",
          style: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
          ),
        ),

      ],
    ),

    pw.Column(
      children: [

        pw.Container(
          width: 170,
          child: pw.Divider(),
        ),

        pw.Text(
          "Authorized Signature",
          style: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
          ),
        ),

      ],
    ),

  ],
),

pw.SizedBox(height: 40),

pw.Center(
  child: pw.Text(
    "Generated using UtsavMitra By Manas Raundal",
    style: pw.TextStyle(
      color: PdfColors.grey600,
      fontSize: 10,
    ),
  ),
),
        ];

      },  

    ),

  );

/*
  final dir = await getApplicationDocumentsDirectory();

final donorName = data['donorName']
    .toString()
    .replaceAll(' ', '_');

final file = File(
  "${dir.path}/${donorName}_${data['receiptNo']}.pdf",
);

await file.writeAsBytes(await pdf.save());
*/

final dir = await getApplicationDocumentsDirectory();

final receiptFolder = Directory(
  "${dir.path}/MandalReceipts",
);

if (!await receiptFolder.exists()) {
  await receiptFolder.create(recursive: true);
}

final donorName = data['donorName']
    .toString()
    .replaceAll(' ', '_');

final file = File(
  "${receiptFolder.path}/${donorName}_${data['receiptNo']}.pdf",
);

await file.writeAsBytes(await pdf.save());



showDialog(
  context: context,
  builder: (context) {
    return AlertDialog(
      title: const Text("Receipt Generated"),
      content: const Text("PDF saved successfully"),
      actions: [

        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text("Close"),
        ),

        ElevatedButton(
          onPressed: () async {
            await OpenFile.open(file.path);
          },
          child: const Text("Open PDF"),
        ),

        /* ElevatedButton(
          onPressed: () async {
            await OpenFile.open(receiptFolder.path);
          },
          child: const Text("Open Folder"),
        ), */

        ElevatedButton(
  onPressed: () async {
    await Share.shareXFiles(
      [XFile(file.path)],
      text: "Donation Receipt - ${data['receiptNo']}",
    );
  },
  child: const Text("Share PDF"),
),

        /*
        ElevatedButton(
          onPressed: () async {
            await Share.shareXFiles(
              [XFile(file.path)],
              text:
                  "Donation Receipt - ${data['receiptNo']}",
            );
          },
          child: const Text("Share"),
        ),*/

      ],
    );
  },
);

/*
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text(
      "Receipt Saved Successfully",
    ),
  ),
);*/

ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text(
      "Receipt saved in MandalReceipts folder",
    ),
  ),
);

}
/*
Future<void> openWhatsApp() async {

  final mobile =
      data['mobile'].toString();

  final url = Uri.parse(
    "https://wa.me/91$mobile",
  );  

  await launchUrl(
    url,
    mode: LaunchMode.externalApplication,
  );
}*/

//Future<void> openWhatsApp() async {
Future<void> openWhatsApp(BuildContext context) async {

  final uid = FirebaseAuth.instance.currentUser!.uid;

  final mandalDoc = await FirebaseFirestore.instance
      .collection("mandals")
      .doc(uid)
      .get();

  final mandalData =
      mandalDoc.data() as Map<String, dynamic>?;

  final mandalName =
      mandalData?["mandalName"] ?? "Ganesh Mandal";

  final mobile = data['mobile'].toString();

  final message = Uri.encodeComponent(
'''
🙏 धन्यवाद!

आपली वर्गणी प्राप्त झाली.

 $mandalName

🧾 पावती क्रमांक : ${data['receiptNo']}
💰 वर्गणी : ₹${data['amount']}


आपल्या सहकार्याबद्दल मनःपूर्वक धन्यवाद.


🙏 गणपती बाप्पा मोरया! 🙏
''',
  );

  final url = Uri.parse(
    "https://wa.me/91$mobile?text=$message",
  );

  /*if (await canLaunchUrl(url)) {
    await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    );
  } else {
    throw Exception("Could not open WhatsApp");
  }  */
  try {
  await launchUrl(
    url,
    mode: LaunchMode.externalApplication,
  );
} catch (e) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Unable to open WhatsApp"),
    ),
  );
}


}



const DonorDetailsScreen({
super.key,
required this.data,
});

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text("Donor Details"),
),
body: Padding(
padding: const EdgeInsets.all(20),
child: Card(
child: Padding(
padding: const EdgeInsets.all(20),
child: Column(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
Text(
"Receipt No : ${data['receiptNo'] ?? ''}",
style: const TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
),
),


            const SizedBox(height: 15),

            Text(
              "Donor Name : ${data['donorName'] ?? ''}",
            ),

            const SizedBox(height: 10),

            Text(
              "Mobile No : ${data['mobile'] ?? ''}",
            ),

            const SizedBox(height: 10),

            Text(
              "Amount : ₹${data['amount']}",
            ),

            const SizedBox(height: 10),

            Text(
              "Payment Mode : ${data['paymentMode']}",
            ),

            const SizedBox(height: 10),

            Text(
              "Date : ${data['date'] ?? ''}",
            ),
            const SizedBox(height: 30),

          SizedBox(
  width: double.infinity,
  child: ElevatedButton.icon(
    icon: const Icon(Icons.edit),
    label: const Text("Edit Donor"),
    onPressed: () {

      final nameController =
          TextEditingController(
        text: data['donorName'],
      );

      final mobileController =
          TextEditingController(
        text: data['mobile'],
      );

      final amountController =
          TextEditingController(
        text: data['amount'].toString(),
      );

      /* showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            
            title: const Text("Edit Donor"),

            /*content: SingleChildScrollView(
              child: Column(
                mainAxisSize:
                    MainAxisSize.min,
                children: [*/
                content: SingleChildScrollView(
  child: Padding(
    padding: EdgeInsets.only(
      bottom: MediaQuery.of(context).viewInsets.bottom,
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [

                  TextField(
                    controller:
                        nameController,
                    textInputAction: TextInputAction.next,
                    decoration:
                        const InputDecoration(
                      labelText:
                          "Donor Name",
                    ),
                  ),

                  //TextField(
                    //controller:
                       // mobileController,
                    TextField(
  controller: mobileController,
  keyboardType: TextInputType.phone,
  textInputAction: TextInputAction.next,
                    decoration:
                        const InputDecoration(
                      labelText:
                          "Mobile Number",
                    ),
                  ),

                  //TextField(
                    //controller:
                      //  amountController,
                      TextField(
  controller: amountController,
  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    //keyboardType:
                        //TextInputType.number,
              textInputAction: TextInputAction.next,
                    decoration:
                        const InputDecoration(
                      labelText:
                          "Amount",
                    ),
                  ),
                //],
              //),
           // ),
                           ],
              ),
            ),
          ),

            actions: [

              TextButton(
                onPressed: () {
                  Navigator.pop(
                      context);
                },
                child:
                    const Text("Cancel"),
              ),

              ElevatedButton(
                onPressed: () async {

                  await FirebaseFirestore
                      .instance
                      .collection(
                          'mandals')
                      .doc(FirebaseAuth
                          .instance
                          .currentUser!
                          .uid)
                      .collection(
                          'donations')
                      .doc(data['docId'])
                      .update({

                    'donorName':
                        nameController
                            .text
                            .trim(),

                    'mobile':
                        mobileController
                            .text
                            .trim(),

                    'amount':
                        double.parse(
                      amountController
                          .text,
                    ),
                  });

                  Navigator.pop(
                      context);

                  ScaffoldMessenger.of(
                          context)
                      .showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Donor Updated Successfully",
                      ),
                    ),
                  );
                },
                child:
                    const Text("Update"),
              ),
            ],
          );
        },
      );

      */
    
    showModalBottomSheet(
  context: context,
  isScrollControlled: true,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(
      top: Radius.circular(25),
    ),
  ),
  builder: (context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            const Text(
              "Edit Donor",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: nameController,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: "Donor Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: mobileController,
              keyboardType: TextInputType.phone,
              inputFormatters: [
  FilteringTextInputFormatter.digitsOnly,
  LengthLimitingTextInputFormatter(10),
],
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: "Mobile Number",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: amountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(
                labelText: "Amount",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: [

                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);

                    },
                    child: const Text("Cancel"),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      
                     /* final mobile = mobileController.text.trim();

if (mobile.length != 10 || !RegExp(r'^[0-9]{10}$').hasMatch(mobile)) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Please enter a valid 10-digit mobile number"),
      backgroundColor: Colors.red,
    ),
  );
  return;
}*/
final mobile = mobileController.text.trim();

/*if (mobile.length < 10) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Mobile number must contain 10 digits"),
      backgroundColor: Colors.red,
    ),
  );
  return;
}*/
if (mobile.length < 10) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Invalid Mobile Number"),
      content: const Text(
        "Mobile number must contain exactly 10 digits.",
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("OK"),
        ),
      ],
    ),
  );
  return;
}

/*if (mobile.length > 10) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Mobile number cannot be more than 10 digits"),
      backgroundColor: Colors.red,
    ),
  );
  return;
} */
if (mobile.length > 10) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Invalid Mobile Number"),
      content: const Text(
        "Mobile number cannot be more than 10 digits.",
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("OK"),
        ),
      ],
    ),
  );
  return;
}

                      await FirebaseFirestore.instance
                          .collection('mandals')
                          .doc(FirebaseAuth.instance.currentUser!.uid)
                          .collection('donations')
                          .doc(data['docId'])
                          .update({

                        'donorName': nameController.text.trim(),
                        'mobile': mobileController.text.trim(),
                        'amount': double.parse(amountController.text),

                      });

                      //Navigator.pop(context);
                      Navigator.pop(context);

Navigator.pushReplacement(
  context,
  MaterialPageRoute(
    builder: (_) => DonorDetailsScreen(
      data: {
        ...data,
        "donorName": nameController.text.trim(),
        "mobile": mobileController.text.trim(),
        "amount": double.parse(amountController.text),
      },
    ),
  ),
);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Donor Updated Successfully",
                          ),
                        ),
                      );
                    },
                    child: const Text("Update"),
                  ),
                ),

              ],
            ),

          ],
        ),
      ),
    );
  },
);

    },
  ),
),


          Row(
  children: [

    Expanded(
      child: ElevatedButton.icon(
        icon: const Icon(Icons.picture_as_pdf),
        label: const Text("Generate PDF"),
        onPressed: () {
          generatePdf(context);
        },
      ),
    ),

    const SizedBox(width: 10),

    IconButton(
      icon: const Icon(
        Icons.chat,
        color: Colors.green,
        size: 35,
      ),
      onPressed: () {
        openWhatsApp(context);
      },
    ),
  ],
),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.share),
              label: const Text("Share Receipt"),
              onPressed: () async {

              final dir =   await getApplicationDocumentsDirectory();

              final receiptFolder = Directory(
                "${dir.path}/MandalReceipts",
              );

              if (!await receiptFolder.exists()) {
                await receiptFolder.create(
                  recursive: true,
                );
              }

              final donorName = data['donorName']
                    .toString()
                    .replaceAll(' ', '_');

                final file = File(
                  "${receiptFolder.path}/${donorName}_${data['receiptNo']}.pdf",
                );

                                
                if (await file.exists()) {
                  await Share.shareXFiles(
                    [XFile(file.path)],
                    text:
                        "Donation Receipt - ${data['receiptNo']}",
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Generate PDF First",
                      ),
                    ),
                  );
                }
              },
            ),
          ),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.delete),
              label: const Text("Delete Donor"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () async {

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
            Text("Delete Donor"),
          ],
        ),
        content: const Text(
          "Are you sure you want to delete this donor?\n\nThis action cannot be undone.",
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
      .collection('donations')
      .doc(data['docId'])
      .delete();

  if (context.mounted) {
    Navigator.pop(context); // Close dialog
Navigator.pop(context, true); // Close Donor Details and return

ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Donor deleted successfully"),
      ),
    );
  }
}
              /*
              
              onPressed: () async {
                await FirebaseFirestore.instance
                    .collection('mandals')
                    .doc(FirebaseAuth.instance.currentUser!.uid)
                    .collection('donations')
                    .doc(data['docId'])
                    .delete();

                Navigator.pop(context);
              },
              */
            ),
          ),
          ],
        ),
      ),
    ),
  ),
);


}
}
