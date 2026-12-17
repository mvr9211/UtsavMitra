
/*
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class ReceiptService {

  //--------------------------------------------------
  // Generate Receipt
  //--------------------------------------------------

  static Future<File> generateReceipt({

    required String receiptNo,
    required String donorName,
    required String mobile,
    required double amount,
    required String paymentMode,
    required String date,
    required String mandalName,

  }) async {

    final pdf = pw.Document();

    //--------------------------------------------------
    // Load Receipt Template
    //--------------------------------------------------

    final template = await rootBundle.load(
      "assets/images/receipt_template.png",
    );

    final templateImage = pw.MemoryImage(
      template.buffer.asUint8List(),
    );

    //--------------------------------------------------
    // Continue in Part 2...
        //--------------------------------------------------
    // PDF Page
    //--------------------------------------------------

    pdf.addPage(

      pw.Page(

        pageFormat: PdfPageFormat.a4,

        margin: pw.EdgeInsets.zero,

        build: (context) {

          return pw.Stack(

            children: [

              //--------------------------------------------------
              // Background Template
              //--------------------------------------------------

              pw.Positioned.fill(

                child: pw.Image(
                  templateImage,
                  fit: pw.BoxFit.fill,
                ),

              ),

              //--------------------------------------------------
              // Receipt Number
              //--------------------------------------------------

              pw.Positioned(
                top: 135,
                right: 70,

                child: pw.Text(
                  receiptNo,

                  style: pw.TextStyle(
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),

              //--------------------------------------------------
              // Date
              //--------------------------------------------------

              pw.Positioned(
                top: 170,
                right: 70,

                child: pw.Text(
                  date,

                  style: const pw.TextStyle(
                    fontSize: 14,
                  ),
                ),
              ),

              //--------------------------------------------------
              // Donor Name
              //--------------------------------------------------

              pw.Positioned(
                top: 250,
                left: 100,

                child: pw.Text(
                  donorName,

                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),

              //--------------------------------------------------
              // Mobile
              //--------------------------------------------------

              pw.Positioned(
                top: 290,
                left: 100,

                child: pw.Text(
                  mobile,

                  style: const pw.TextStyle(
                    fontSize: 15,
                  ),
                ),
              ),

              //--------------------------------------------------
              // Amount
              //--------------------------------------------------

              pw.Positioned(
                top: 330,
                left: 100,

                child: pw.Text(
                  "₹ ${amount.toStringAsFixed(0)}",

                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),

              //--------------------------------------------------
              // Payment Mode
              //--------------------------------------------------

              pw.Positioned(
                top: 370,
                left: 100,

                child: pw.Text(
                  paymentMode,

                  style: const pw.TextStyle(
                    fontSize: 15,
                  ),
                ),
              ),
                            //--------------------------------------------------
              // Mandal Name
              //--------------------------------------------------

              pw.Positioned(
                top: 75,
                left: 0,
                right: 0,
                child: pw.Center(
                  child: pw.Text(
                    mandalName,
                    style: pw.TextStyle(
                      fontSize: 22,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ),
              ),

              //--------------------------------------------------
              // Amount in Words
              //--------------------------------------------------

              pw.Positioned(
                left: 70,
                right: 70,
                bottom: 140,
                child: pw.Text(
                  "Rupees ${_capitalizeWords(_numberToWords(amount.toInt()))} Only",
                  style: const pw.TextStyle(
                    fontSize: 13,
                  ),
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

    final directory = await getTemporaryDirectory();

    final file = File(
      "${directory.path}/$receiptNo.pdf",
    );

    await file.writeAsBytes(
      await pdf.save(),
    );

    return file;
  }
    //--------------------------------------------------
  // Capitalize Each Word
  //--------------------------------------------------

  static String _capitalizeWords(String text) {
    return text
        .split(' ')
        .map((word) {
          if (word.isEmpty) return word;

          return word[0].toUpperCase() +
              word.substring(1).toLowerCase();
        })
        .join(' ');
  }

  //--------------------------------------------------
  // Number To Words
  //--------------------------------------------------

  static String _numberToWords(int number) {
    if (number == 0) return "Zero";

    final ones = [
      "",
      "One",
      "Two",
      "Three",
      "Four",
      "Five",
      "Six",
      "Seven",
      "Eight",
      "Nine",
      "Ten",
      "Eleven",
      "Twelve",
      "Thirteen",
      "Fourteen",
      "Fifteen",
      "Sixteen",
      "Seventeen",
      "Eighteen",
      "Nineteen"
    ];

    final tens = [
      "",
      "",
      "Twenty",
      "Thirty",
      "Forty",
      "Fifty",
      "Sixty",
      "Seventy",
      "Eighty",
      "Ninety"
    ];

    String convert(int n) {
      if (n < 20) {
        return ones[n];
      }

      if (n < 100) {
        return tens[n ~/ 10] +
            (n % 10 != 0 ? " ${ones[n % 10]}" : "");
      }

      if (n < 1000) {
        return "${ones[n ~/ 100]} Hundred" +
            (n % 100 != 0
                ? " ${convert(n % 100)}"
                : "");
      }

      if (n < 100000) {
        return "${convert(n ~/ 1000)} Thousand" +
            (n % 1000 != 0
                ? " ${convert(n % 1000)}"
                : "");
      }

      if (n < 10000000) {
        return "${convert(n ~/ 100000)} Lakh" +
            (n % 100000 != 0
                ? " ${convert(n % 100000)}"
                : "");
      }

      return "${convert(n ~/ 10000000)} Crore" +
          (n % 10000000 != 0
              ? " ${convert(n % 10000000)}"
              : "");
    }

    return convert(number);
  }
}

*/
