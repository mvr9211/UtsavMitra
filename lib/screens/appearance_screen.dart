import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../providers/theme_provider.dart';

class AppearanceScreen extends StatelessWidget {
  const AppearanceScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final themeProvider =
        Provider.of<ThemeProvider>(context);

    return Scaffold(

      appBar: AppBar(
        title: const Text("Appearance"),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),

      body: Column(

        children: [

          const SizedBox(height: 20),

          ListTile(

            leading: const Icon(
              Icons.light_mode,
              color: Colors.orange,
            ),

            title: const Text(
              "Light Theme",
            ),

            subtitle: const Text(
              "Always use Light Mode",
            ),

            trailing: Radio<ThemeMode>(

              value: ThemeMode.light,

              groupValue:
                  themeProvider.themeMode,

              onChanged: (value) {

                if (value != null) {

                  themeProvider.setTheme(
                    value,
                  );

                }

              },

            ),

          ),

          const Divider(height: 1),

                    ListTile(

            leading: const Icon(
              Icons.dark_mode,
              color: Colors.indigo,
            ),

            title: const Text(
              "Dark Theme",
            ),

            subtitle: const Text(
              "Always use Dark Mode",
            ),

            trailing: Radio<ThemeMode>(

              value: ThemeMode.dark,

              groupValue:
                  themeProvider.themeMode,

              onChanged: (value) {

                if (value != null) {

                  themeProvider.setTheme(
                    value,
                  );

                }

              },

            ),

          ),

          const Divider(height: 1),

          ListTile(

            leading: const Icon(
              Icons.phone_android,
              color: Colors.green,
            ),

            title: const Text(
              "System Default",
            ),

            subtitle: const Text(
              "Follow device theme",
            ),

            trailing: Radio<ThemeMode>(

              value: ThemeMode.system,

              groupValue:
                  themeProvider.themeMode,

              onChanged: (value) {

                if (value != null) {

                  themeProvider.setTheme(
                    value,
                  );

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
                    Icons.info_outline,
                    color: Colors.deepOrange,
                  ),

                  const SizedBox(width: 12),

                  Expanded(

                    child: Text(

                      "Choose Light, Dark or System theme. "
                      "Your selection is automatically saved "
                      "and applied every time you open the app.",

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