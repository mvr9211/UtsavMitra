import 'dart:io';
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cross_file/cross_file.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';
import 'package:flutter/services.dart';
//import 'package:open_filex/open_filex.dart';
class ReportService {



  //--------------------------------------------------
  // Collection Report
  //--------------------------------------------------

  static Future<File?> generateCollectionReport(
    BuildContext context) async {

    try {

      final uid = FirebaseAuth.instance.currentUser!.uid;

      final mandalDoc = await FirebaseFirestore.instance
    .collection("mandals")
    .doc(uid)
    .get();

final mandalData = mandalDoc.data();
final logoBase64 = mandalData?["logoImage"];

final mandalName =
    mandalData?["mandalName"] ?? "GANESH MANDAL";

pw.MemoryImage? logo;

if (logoBase64 != null && logoBase64.isNotEmpty) {
  logo = pw.MemoryImage(
    base64Decode(logoBase64),
  );
}

      final snapshot = await FirebaseFirestore.instance
          .collection("mandals")
          .doc(uid)
          .collection("donations")
          .orderBy("createdAt")
          .get();

      if (snapshot.docs.isEmpty) {

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("No donation records found."),
          ),
        );

        return null;
      }
      final regularFont = pw.Font.ttf(
  await rootBundle.load(
    "assets/fonts/NotoSansDevanagari-Regular.ttf",
  ),
);

/*final boldFont = pw.Font.ttf(
  await rootBundle.load(
    "assets/fonts/NotoSansDevanagari-Bold.ttf",
  ),
);*/

      final pdf = pw.Document();

      final theme = pw.ThemeData.withFont(
 // base: font,
  base: regularFont,
 // bold: boldFont,
);

      double totalCollection = 0;

      final tableData = <List<String>>[];

      int sr = 1;

      for (final doc in snapshot.docs) {

        final data = doc.data();

        final amount =
            (data["amount"] ?? 0).toDouble();

        totalCollection += amount;

        tableData.add([
          sr.toString(),
          data["receiptNo"] ?? "",
          data["donorName"] ?? "",
          data["paymentMode"] ?? "",
          amount.toStringAsFixed(2),
          data["date"] ?? "",
        ]);

        sr++;
      }
      final appLogoBytes =
    (await rootBundle.load("assets/images/app_logo.png"))
        .buffer
        .asUint8List();

final appLogo = pw.MemoryImage(appLogoBytes);

      pdf.addPage(

        pw.MultiPage(

          theme: theme,

          pageFormat: PdfPageFormat.a4,

          build: (_) {

            return [

              /*pw.Center(

                child: pw.Text(

                  mandalName,

                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                  ),

                ),

              ),

              pw.SizedBox(height: 5),

              pw.Center(

                child: pw.Text(

                  "COLLECTION REPORT",

                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),

                ),

              ),
              */
              /*
              pw.Row(
  crossAxisAlignment: pw.CrossAxisAlignment.center,
  children: [

    if (logo != null)
      /*pw.Container(
        width: 60,
        height: 60,
        child: pw.ClipOval(
          child: pw.Image(
            logo,
            fit: pw.BoxFit.cover,
          ),
        ),
      ),*/

      pw.Container(
  width: 150,
  height: 150,
  alignment: pw.Alignment.center,
  child: pw.Image(
    logo,
    fit: pw.BoxFit.contain,
  ),
),

    if (logo != null)
      pw.SizedBox(width: 25),
      //pw.SizedBox(width: 50),

    pw.Expanded(
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [

          pw.Text(
            mandalName,
            style: pw.TextStyle(
              fontSize: 26,
              fontWeight: pw.FontWeight.bold,
            ),
          ),

          pw.SizedBox(height: 5),

          pw.Text(
            "COLLECTION REPORT",
            style: pw.TextStyle(
              fontSize: 20,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.orange700,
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
            "COLLECTION REPORT",
            style: pw.TextStyle(
              fontSize: 20,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.orange700,
            ),
          ),

        ],
      ),
    ),

    // App Logo
    pw.Container(
      width: 70,
      height: 70,
      child: pw.Image(
        appLogo,
        fit: pw.BoxFit.contain,
      ),
    ),

  ],
),

pw.SizedBox(height: 30),////new box

              pw.SizedBox(height: 20),

              pw.Table.fromTextArray(

                headers: const [

                  "Sr",

                  "Receipt",

                  "Donor",

                  "Mode",

                  "Amount",

                  "Date",

                ],

                data: tableData,

                border: pw.TableBorder.all(),

                headerDecoration:

                    const pw.BoxDecoration(

                  color: PdfColors.orange200,

                ),

                headerStyle: pw.TextStyle(

                  fontWeight: pw.FontWeight.bold,

                ),

                cellAlignment:

                    pw.Alignment.center,

              ),

              pw.SizedBox(height: 20),

              pw.Align(

                alignment:
                    pw.Alignment.centerRight,

                child: pw.Text(

                  "Total Collection : Rs. ${totalCollection.toStringAsFixed(2)}",

                  style: pw.TextStyle(

                    fontSize: 16,

                    fontWeight:
                        pw.FontWeight.bold,

                  ),

                ),

              ),
              pw.SizedBox(height: 30),

pw.Divider(),

pw.Center(
  child: pw.Text(
    "Generated by UtsavMitra",
    style: const pw.TextStyle(fontSize: 10),
  ),
),

            ];

          },

        ),

      );

      final dir =
          await getApplicationDocumentsDirectory();

      final file = File(
          "${dir.path}/Collection_Report.pdf");

      await file.writeAsBytes(
        await pdf.save(),
      );

      /*await OpenFile.open(file.path);

      await Share.shareXFiles(
        [
          XFile(file.path),
        ],
        text: "Collection Report",
      );*/
      return file;

    } catch (e) {

  ScaffoldMessenger.of(context).showSnackBar(

    SnackBar(
      content: Text(e.toString()),
    ),

  );

  return null;
    }
}
    
    /*
    catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(
          content: Text(e.toString()),
        ),

      );

    }

  }*/

  //--------------------------------------------------
// Expense Report
//--------------------------------------------------

static Future<File?> generateExpenseReport(
    BuildContext context) async {

  try {

    final uid = FirebaseAuth.instance.currentUser!.uid;
    final mandalDoc = await FirebaseFirestore.instance
    .collection("mandals")
    .doc(uid)
    .get();

final mandalData = mandalDoc.data();

final logoBase64 = mandalData?["logoImage"];

final mandalName =
    mandalData?["mandalName"] ?? "GANESH MANDAL";

pw.MemoryImage? logo;

if (logoBase64 != null && logoBase64.isNotEmpty) {
  logo = pw.MemoryImage(
    base64Decode(logoBase64),
  );
}

//final mandalName =
   // mandalData?["mandalName"] ?? "GANESH MANDAL";

    final snapshot = await FirebaseFirestore.instance
        .collection("mandals")
        .doc(uid)
        .collection("expenses")
        .orderBy("createdAt")
        .get();

    if (snapshot.docs.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("No expense records found."),
        ),
      );

      return null;
    }

    final regularFont = pw.Font.ttf(
  await rootBundle.load(
    "assets/fonts/NotoSansDevanagari-Regular.ttf",
  ),
);

/*final boldFont = pw.Font.ttf(
  await rootBundle.load(
    "assets/fonts/NotoSansDevanagari-Bold.ttf",
  ),
);*/

    final pdf = pw.Document();

    final theme = pw.ThemeData.withFont(
  //base: font,
   base: regularFont,
  //bold: boldFont,
);

    double totalExpense = 0;
    double totalPaid = 0;
    double totalPending = 0;

    final tableData = <List<String>>[];

    int sr = 1;

    for (final doc in snapshot.docs) {

      final data = doc.data();

      final total =
          (data["totalAmount"] ?? 0).toDouble();

      final paid =
          (data["paidAmount"] ?? 0).toDouble();

      final pending =
          (data["pendingAmount"] ?? 0).toDouble();

      totalExpense += total;
      totalPaid += paid;
      totalPending += pending;

      tableData.add([
        sr.toString(),
        data["expenseName"] ?? "",
        paid.toStringAsFixed(2),
        pending.toStringAsFixed(2),
        total.toStringAsFixed(2),
      ]);

      sr++;
    }

    final appLogoBytes =
    (await rootBundle.load("assets/images/app_logo.png"))
        .buffer
        .asUint8List();

final appLogo = pw.MemoryImage(appLogoBytes);

    pdf.addPage(

      pw.MultiPage(

        theme: theme,

        pageFormat: PdfPageFormat.a4,

        build: (_) {

          return [

            /*
            pw.Center(
              child: pw.Text(
                mandalName,
                style: pw.TextStyle(
                  fontSize: 24,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),

            pw.SizedBox(height: 5),

            pw.Center(
              child: pw.Text(
                "EXPENSE REPORT",
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
            */

            /*
           
            pw.Row(
  crossAxisAlignment: pw.CrossAxisAlignment.center,
  children: [

    if (logo != null)
      /*pw.Container(
        width: 60,
        height: 60,
        child: pw.ClipOval(
          child: pw.Image(
            logo,
            fit: pw.BoxFit.cover,
          ),
        ),
      ),*/

      pw.Container(
  width: 150,
  height: 150,
  alignment: pw.Alignment.center,
  child: pw.Image(
    logo,
    fit: pw.BoxFit.contain,
  ),
),

    if (logo != null)
      //pw.SizedBox(width: 20),
      pw.SizedBox(width: 25),

    pw.Expanded(
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [

          pw.Text(
            mandalName,
            style: pw.TextStyle(
              fontSize: 26,
              fontWeight: pw.FontWeight.bold,
            ),
          ),

          pw.SizedBox(height: 5),

          pw.Text(
            "EXPENSE REPORT",
            style: pw.TextStyle(
              fontSize: 20,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.orange700,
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
            "EXPENSE REPORT",
            style: pw.TextStyle(
              fontSize: 20,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.orange700,
            ),
          ),

        ],
      ),

    
   
    ),

    // App Logo
    pw.Container(
      width: 70,
      height: 70,
      child: pw.Image(
        appLogo,
        fit: pw.BoxFit.contain,
      ),
    ),

  ],
),
pw.SizedBox(height: 30),

            pw.SizedBox(height: 20),

            pw.Table.fromTextArray(

              headers: const [

                "Sr",

                "Expense",

                "Paid",

                "Pending",

                "Total",

              ],

              data: tableData,

              border: pw.TableBorder.all(),

              headerDecoration:
                  const pw.BoxDecoration(
                color: PdfColors.orange200,
              ),

              headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
              ),

              cellAlignment:
                  pw.Alignment.center,

            ),

            pw.SizedBox(height: 20),

            pw.Align(

              alignment:
                  pw.Alignment.centerRight,

              child: pw.Column(

                crossAxisAlignment:
                    pw.CrossAxisAlignment.end,

                children: [

                  pw.Text(
                    "Total Expense : Rs. ${totalExpense.toStringAsFixed(2)}",
                  ),

                  pw.Text(
                    "Total Paid : Rs. ${totalPaid.toStringAsFixed(2)}",
                  ),

                  pw.Text(
                    "Total Pending : Rs. ${totalPending.toStringAsFixed(2)}",
                  ),

                ],

              ),

            ),

pw.SizedBox(height: 30),

pw.Divider(),

pw.Center(
  child: pw.Text(
    "Generated by UtsavMitra",
    style: const pw.TextStyle(fontSize: 10),
  ),
),
          ];

        },

      ),

    );

    final dir =
        await getApplicationDocumentsDirectory();

    final file = File(
      "${dir.path}/Expense_Report.pdf",
    );

    await file.writeAsBytes(
      await pdf.save(),
    );

    return file;

    /*await OpenFile.open(file.path);

    await Share.shareXFiles(
      [
        XFile(file.path),
      ],
      text: "Expense Report",
    );
    */

  } catch (e) {

  ScaffoldMessenger.of(context).showSnackBar(

    SnackBar(
      content: Text(e.toString()),
    ),

  );

  return null;

}

/*

  catch (e) {

    ScaffoldMessenger.of(context).showSnackBar(

      SnackBar(
        content: Text(e.toString()),
      ),

    );

  }
  */

}

//--------------------------------------------------
// Financial Report
//--------------------------------------------------

static Future<File?> generateFinancialReport(
    BuildContext context) async {

  try {

    final uid = FirebaseAuth.instance.currentUser!.uid;

    final mandalDoc = await FirebaseFirestore.instance
    .collection("mandals")
    .doc(uid)
    .get();

final mandalData = mandalDoc.data();

double openingBalance =
    (mandalData?["openingBalance"] ?? 0).toDouble();

final logoBase64 = mandalData?["logoImage"];

final mandalName =
    mandalData?["mandalName"] ?? "GANESH MANDAL";

pw.MemoryImage? logo;

if (logoBase64 != null && logoBase64.isNotEmpty) {
  logo = pw.MemoryImage(
    base64Decode(logoBase64),
  );
}

//final mandalName =
   // mandalData?["mandalName"] ?? "GANESH MANDAL";

    //--------------------------------------------------
    // Read Donations
    //--------------------------------------------------

    final donationSnapshot = await FirebaseFirestore.instance
        .collection("mandals")
        .doc(uid)
        .collection("donations")
        .get();

    //--------------------------------------------------
    // Read Expenses
    //--------------------------------------------------

    final expenseSnapshot = await FirebaseFirestore.instance
        .collection("mandals")
        .doc(uid)
        .collection("expenses")
        .get();

    double totalCollection = 0;
    double totalExpense = 0;

    //--------------------------------------------------
    // Total Collection
    //--------------------------------------------------

    for (var doc in donationSnapshot.docs) {

      final amount =
          (doc["amount"] ?? 0).toDouble();

      totalCollection += amount;

    }

    //--------------------------------------------------
    // Total Expense
    //--------------------------------------------------

    for (var doc in expenseSnapshot.docs) {

      final amount =
          (doc["paidAmount"] ?? 0).toDouble();

      totalExpense += amount;

    }

    final balance =
        openingBalance + totalCollection - totalExpense;

    //--------------------------------------------------
    // Create PDF
    //--------------------------------------------------

    final regularFont = pw.Font.ttf(
  await rootBundle.load(
    "assets/fonts/NotoSansDevanagari-Regular.ttf",
  ),
);

/* final boldFont = pw.Font.ttf(
  await rootBundle.load(
    "assets/fonts/NotoSansDevanagari-Bold.ttf",
  ),
); */
    
    final pdf = pw.Document();

    final theme = pw.ThemeData.withFont(
 // base: font,
  base: regularFont,
  // bold: boldFont,
);
    final appLogoBytes =
    (await rootBundle.load("assets/images/app_logo.png"))
        .buffer
        .asUint8List();

final appLogo = pw.MemoryImage(appLogoBytes);

      pdf.addPage(
        pw.Page(
          
          pageFormat: PdfPageFormat.a4,
            
          build: (_) {
            return pw.Column(

              crossAxisAlignment:
                  pw.CrossAxisAlignment.start,

              children: [

                /*

                pw.Center(

                  child: pw.Text(

                    mandalName,

                    style: pw.TextStyle(

                      fontSize: 24,

                      fontWeight:
                          pw.FontWeight.bold,

                    ),

                  ),

                ),

                pw.SizedBox(height: 8),

                pw.Center(

                  child: pw.Text(

                    "FINANCIAL REPORT",

                    style: pw.TextStyle(

                      fontSize: 18,

                      fontWeight:
                          pw.FontWeight.bold,

                    ),

                  ),

                ),
                */
                /*
                pw.Row(
    crossAxisAlignment: pw.CrossAxisAlignment.center,
    children: [

      if (logo != null)
        /*pw.Container(
          width: 60,
          height: 60,
          child: pw.ClipOval(
            child: pw.Image(
              logo,
              fit: pw.BoxFit.cover,
            ),
          ),
        ),*/
      /* pw.Container(
    width: 70,
    height: 70,
    alignment: pw.Alignment.center,
    child: pw.Image(
      logo,
      fit: pw.BoxFit.contain,
    ),
  ),*/
  pw.Container(
    width: 150,
    height: 150,
    alignment: pw.Alignment.center,
    child: pw.Image(
      logo,
      fit: pw.BoxFit.contain,
    ),
  ),

      if (logo != null)
        //pw.SizedBox(width: 20),
        pw.SizedBox(width: 25),

      pw.Expanded(
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [

            pw.Text(
              mandalName,
              style: pw.TextStyle(
                fontSize: 26,
                fontWeight: pw.FontWeight.bold,
              ),
            ),

            pw.SizedBox(height: 5),

            pw.Text(
              "FINANCIAL REPORT",
              style: pw.TextStyle(
                fontSize: 20,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.orange700,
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
              //"श्री गणेश मंडळ",
              style: pw.TextStyle(
                fontSize: 24,
                fontWeight: pw.FontWeight.bold,
              ),
            ),

            pw.SizedBox(height: 6),

            pw.Text(
              "FINANCIAL REPORT",
              style: pw.TextStyle(
                fontSize: 20,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.orange700,
              ),
            ),

          ],
        ),
      ),

      // App Logo
      pw.Container(
        width: 70,
        height: 70,
        child: pw.Image(
          appLogo,
          fit: pw.BoxFit.contain,
        ),
      ),

    ],
  ),
  pw.SizedBox(height: 30),

                pw.Divider(),

                pw.SizedBox(height: 25),

                pw.Container(

                  padding: const pw.EdgeInsets.all(15),

                  decoration: pw.BoxDecoration(

                    border: pw.Border.all(),

                  ),

                  child: pw.Column(

                    children: [

                      reportRow(
                        "Opening Balance",
                        openingBalance,
                      ),

                        pw.SizedBox(height: 12),

                      reportRow(
                        "Total Collection ",
                        totalCollection,
                      ),

                      pw.SizedBox(height: 12),

                      reportRow(
                        "Total Expense",
                        totalExpense,
                      ),

                      pw.Divider(),

                      reportRow(
                        "Current Balance",
                        balance,
                      ),

                    ],

                  ),

                ),

                pw.SizedBox(height: 30),

pw.Divider(),

pw.Center(
  child: pw.Text(
    "Generated by UtsavMitra",
    style: const pw.TextStyle(fontSize: 10),
  ),
),  
              ],

            );

          },

        ),

      );

    //--------------------------------------------------
    // Save PDF
    //--------------------------------------------------

    final directory =
        await getApplicationDocumentsDirectory();

    final file = File(
      "${directory.path}/Financial_Report.pdf",
    );

    await file.writeAsBytes(
      await pdf.save(),
    );

    //--------------------------------------------------
    // Open
    //--------------------------------------------------

    await OpenFile.open(file.path);
    

    //--------------------------------------------------
    // Share
    //--------------------------------------------------

    /*
    await Share.shareXFiles(

      [

        XFile(file.path),

      ],

      text: "Financial Report",

    );*/
    return file;

  } catch (e) {

  ScaffoldMessenger.of(context).showSnackBar(

    SnackBar(

      content: Text(e.toString()),

    ),

  );

  return null;

}
/*
  catch (e) {

    ScaffoldMessenger.of(context).showSnackBar(

      SnackBar(

        content: Text(e.toString()),

      ),

    );

  } */

}

//--------------------------------------------------
// Reusable Report Row
//--------------------------------------------------

static pw.Widget reportRow(
  String title,
  double value,
) {

  return pw.Row(

    mainAxisAlignment:
        pw.MainAxisAlignment.spaceBetween,

    children: [

      pw.Text(

        title,

        style: pw.TextStyle(

          fontWeight:
              pw.FontWeight.bold,

        ),

      ),

      pw.Text(

        "Rs. ${value.toStringAsFixed(2)}",

      ),

    ],

  );

}

}