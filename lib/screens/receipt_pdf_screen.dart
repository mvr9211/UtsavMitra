import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';
class ReceiptPdfScreen extends StatelessWidget {
  final Map<String, dynamic> data;

  const ReceiptPdfScreen({
    super.key,
    required this.data,
  });

  Future<void> generatePdf() async {
    final pdf = pw.Document();

    
    pdf.addPage(
  pw.Page(
    build: (context) {
      return pw.Container(
        padding: const pw.EdgeInsets.all(20),
        child: pw.Column(
          crossAxisAlignment:
              pw.CrossAxisAlignment.start,
          children: [

            pw.Center(
              child: pw.Text(
                "GANESH MANDAL",
                style: pw.TextStyle(
                  fontSize: 24,
                  fontWeight:
                      pw.FontWeight.bold,
                ),
              ),
            ),

            pw.Center(
              child: pw.Text(
                "DONATION RECEIPT",
                style: const pw.TextStyle(
                  fontSize: 18,
                ),
              ),
            ),

            pw.Divider(),

            pw.SizedBox(height: 20),

            pw.Text(
              "Receipt No : ${data['receiptNo']}",
            ),

            pw.SizedBox(height: 10),

            pw.Text(
              "Donor Name : ${data['donorName']}",
            ),

            pw.SizedBox(height: 10),

            pw.Text(
              "Mobile No : ${data['mobile']}",
            ),

            pw.SizedBox(height: 10),

            pw.Text(
              "Amount : Rs. ${data['amount']}",
            ),

            pw.SizedBox(height: 10),

            pw.Text(
              "Payment Mode : ${data['paymentMode']}",
            ),

            pw.SizedBox(height: 10),

            pw.Text(
              "Date : ${data['date']}",
            ),

            pw.SizedBox(height: 40),

            pw.Divider(),

            pw.Center(
              child: pw.Text(
                "Thank You For Your Donation",
              ),
            ),

            pw.SizedBox(height: 40),

            pw.Align(
              alignment:
                  pw.Alignment.centerRight,
              child: pw.Text(
                "Treasurer Signature",
              ),
            ),
          ],
        ),
      );
    },
  ),
);

    await Printing.layoutPdf(
      onLayout: (format) async =>
          pdf.save(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Receipt PDF"),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: generatePdf,
          child: const Text(
            "Generate Receipt PDF",
          ),
        ),
      ),
    );
  }
}