import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../providers/language_provider.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final languageProvider =
        Provider.of<LanguageProvider>(context);

    return Scaffold(

      appBar: AppBar(
        title: const Text("Language"),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),

      body: Column(

        children: [

          const SizedBox(height: 20),

          ListTile(

            leading: const Text(
              "🇬🇧",
              style: TextStyle(fontSize: 28),
            ),

            title: const Text(
              "English",
            ),

            subtitle: const Text(
              "Use English Language",
            ),

            trailing: Radio<String>(

              value: "en",

              groupValue:
                  languageProvider.locale.languageCode,

              onChanged: (value) {

                if (value != null) {

                  languageProvider.setLanguage(value);

                }

              },

            ),

          ),

          const Divider(height: 1),

                    ListTile(

            leading: const Text(
              "🇮🇳",
              style: TextStyle(fontSize: 28),
            ),

            title: const Text(
              "मराठी",
            ),

            subtitle: const Text(
              "मराठी भाषा वापरा",
            ),

            trailing: Radio<String>(

              value: "mr",

              groupValue:
                  languageProvider.locale.languageCode,

              onChanged: (value) {

                if (value != null) {

                  languageProvider.setLanguage(value);

                }

              },

            ),

          ),

          const SizedBox(height: 30),

          Card(

            margin: const EdgeInsets.symmetric(
              horizontal: 16,
            ),

            child: Padding(

              padding: const EdgeInsets.all(16),

              child: Row(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const Icon(
                    Icons.language,
                    color: Colors.deepOrange,
                  ),

                  const SizedBox(width: 12),

                  Expanded(

                    child: Text(

                      "Choose your preferred language. "
                      "The selected language will be saved "
                      "automatically and restored when you "
                      "open the app again.",

                      style: TextStyle(
                        color: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.color,
                      ),

                    ),

                  ),

                ],

              ),

            ),

          ),

        ],

      ),

    );

  }

}