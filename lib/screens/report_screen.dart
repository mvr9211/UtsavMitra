import 'package:flutter/material.dart';
//import 'report_service.dart';
import '../services/report_service.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'dart:io';
import 'package:open_file/open_file.dart';
import 'package:share_plus/share_plus.dart';
import 'package:cross_file/cross_file.dart';
import 'package:file_picker/file_picker.dart';
//import 'package:open_filex/open_filex.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reports"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          reportCard(
  context,
  Icons.people,
  "Collection Report",
  "Generate PDF of all donations",
  /*() async {
    await ReportService.generateCollectionReport(context);
  },*/
  () {
  showReportOptions(
    context,
    () => ReportService.generateCollectionReport(context),
  );
},
),

          reportCard(
  context,
  Icons.money_off,
  "Expense Report",
  "Generate PDF of all expenses",
  /* () async {
    await ReportService.generateExpenseReport(context);
  },*/

  () {
  showReportOptions(
    context,
    () => ReportService.generateExpenseReport(context),
  );
},
),

          reportCard(
  context,
  Icons.account_balance_wallet,
  "Financial Report",
  "Collection vs Expenses",
  
  /* () async {
    await ReportService.generateFinancialReport(context);
  }, */
  () {
  showReportOptions(
    context,
    () => ReportService.generateFinancialReport(context),
  );
},
),

/*
          reportCard(
            context,
            Icons.list_alt,
            "Donor List Report",
            "Complete donor list in PDF",
          ),

          reportCard(
            context,
            Icons.calendar_month,
            "Date Wise Report",
            "Generate report between two dates",
          ),

          */
        ],
      ),
    );
  }

/*
  Widget reportCard(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.orange.shade100,
          child: Icon(
            icon,
            color: Colors.deepOrange,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: ElevatedButton.icon(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("$title coming soon..."),
              ),
            );
          },
          icon: const Icon(Icons.picture_as_pdf),
          label: const Text("Generate"),
        ),
      ),
    );
  }
*/

Future<void> showReportOptions(
  BuildContext context,
  Future<File?> Function() generateReport,
) async {

  showModalBottomSheet(

    context: context,

    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(25),
      ),
    ),

    builder: (context) {

      return SafeArea(

        child: Column(

          mainAxisSize: MainAxisSize.min,

          children: [

            const SizedBox(height: 10),

            const Text(
              "Report Options",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Divider(),

            ListTile(

              leading: const Icon(Icons.visibility),

              title: const Text("Open Report"),

              onTap: () async {

                Navigator.pop(context);

                final file = await generateReport();

                if (file != null) {
                  await OpenFile.open(file.path);
                  
                }

              },

            ),

            ListTile(

              leading: const Icon(Icons.share),

              title: const Text("Share Report"),

              onTap: () async {

                Navigator.pop(context);

                final file = await generateReport();

                if (file != null) {

                  await Share.shareXFiles(
                    [XFile(file.path)],
                  );

                }

              },

            ),

            ListTile(

              leading: const Icon(Icons.save),

              title: const Text("Save Report"),

              onTap: () async {

                Navigator.pop(context);

                final file = await generateReport();

                if (file == null) return;

                /*String? output =
                    await FilePicker.platform.saveFile(
                  dialogTitle: "Save Report",
                  fileName: file.uri.pathSegments.last,
                );*/
                final bytes = await file.readAsBytes();

String? output =
    await FilePicker.platform.saveFile(
  dialogTitle: "Save Report",
  fileName: file.uri.pathSegments.last,
  bytes: bytes,
);

                debugPrint("Save path: $output");

                if (output != null) {

                  //await file.copy(output);

                  if (context.mounted) {

                    ScaffoldMessenger.of(context).showSnackBar(

                      SnackBar(
                        content: Text(
                          "Saved to\n$output",
                        ),
                      ),

                    );

                  }

                }

              },

            ),

            const SizedBox(height: 20),

          ],

        ),

      );

    },

  );

}

Widget reportCard(
  BuildContext context,
  IconData icon,
  String title,
  String subtitle,
  VoidCallback onPressed,
) {
  return Card(
    margin: const EdgeInsets.only(bottom: 15),
    elevation: 4,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15),
    ),
    child: ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.orange.shade100,
        child: Icon(
          icon,
          color: Colors.deepOrange,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(subtitle),
      trailing: ElevatedButton.icon(
        onPressed: onPressed,
        icon: const Icon(Icons.picture_as_pdf),
        label: const Text("Generate"),
      ),
    ),
  );
}

}