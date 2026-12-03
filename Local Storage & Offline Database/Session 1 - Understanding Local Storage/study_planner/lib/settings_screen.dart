import 'package:flutter/material.dart';
import 'app_settings.dart';

class SettingsScreen extends StatelessWidget {
  final AppSettings settings;
  const SettingsScreen({super.key, required this.settings});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Settings'),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Dark mode'),
                  value: settings.darkMode,
                  onChanged: (val) => settings.toggleDarkMode(val),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => settings.toggleLoggedIn(),
                  child: Text(settings.loggedIn ? 'Log out' : 'Log in'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
