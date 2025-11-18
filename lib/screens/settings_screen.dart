import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settings, child) {
        return CupertinoPageScaffold(
          navigationBar: const CupertinoNavigationBar(
            middle: Text('Settings'),
            backgroundColor: CupertinoColors.systemGrey5,
          ),
          child: SafeArea(
            child: ListView(
              padding: EdgeInsets.zero,
              children: <Widget>[
                // --- Section 1: Notifications Settings ---
                // 🚀 FIX: Changed .listAndData to the default constructor
                CupertinoListSection(
                  header: _buildHeader('NOTIFICATIONS'),
                  children: [
                    _buildSwitchSetting(
                      context,
                      title: 'Enable Alerts',
                      value: settings.enableAlerts,
                      onChanged: settings.setEnableAlerts,
                    ),
                    _buildSwitchSetting(
                      context,
                      title: 'Receive Newsletters',
                      value: settings.receiveNewsletters,
                      onChanged: settings.setReceiveNewsletters,
                    ),
                  ],
                ),

                // --- Section 2: Appearance Settings ---
                // 🚀 FIX: Changed .listAndData to the default constructor
                CupertinoListSection(
                  header: _buildHeader('APPEARANCE'),
                  children: [
                    _buildNavigationTile(
                      title: 'Theme',
                      subtitle: 'System',
                      onTap: () {
                        debugPrint('Tapped Theme Setting');
                      },
                    ),
                  ],
                ),

                // --- Section 3: App Info ---
                // 🚀 FIX: Changed .listAndData to the default constructor
                CupertinoListSection(
                  header: _buildHeader('APP INFO'),
                  children: [
                    _buildNavigationTile(
                      title: 'Privacy Policy',
                      onTap: () {},
                    ),
                    CupertinoListTile(
                      title: const Text('Version'),
                      trailing: const Text(
                        '1.0.0',
                        style: TextStyle(color: CupertinoColors.systemGrey),
                      ),
                      onTap: () {},
                    ),
                  ],
                ),

                // --- Logout Button Example ---
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: CupertinoButton(
                    color: CupertinoColors.systemRed,
                    child: const Text('Log Out'),
                    onPressed: () => _showLogoutConfirmation(context),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // --- Helper Widgets (Static and Shared) ---

  static Widget _buildHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0, bottom: 8.0),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 14,
          color: CupertinoColors.systemGrey,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  static Widget _buildNavigationTile({
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return CupertinoListTile(
      title: Text(title),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (subtitle != null)
            Text(
              subtitle,
              style: const TextStyle(color: CupertinoColors.systemGrey),
            ),
          const Icon(CupertinoIcons.chevron_right,
              color: CupertinoColors.systemGrey, size: 18),
        ],
      ),
      onTap: onTap,
    );
  }

  static Widget _buildSwitchSetting(
    BuildContext context, {
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return CupertinoListTile(
      title: Text(title),
      trailing: CupertinoSwitch(
        value: value,
        onChanged: onChanged,
        activeColor: CupertinoTheme.of(context).primaryColor,
      ),
      onTap: () => onChanged(!value),
    );
  }

  static void _showLogoutConfirmation(BuildContext context) {
    showCupertinoDialog<void>(
      context: context,
      builder: (BuildContext context) => CupertinoAlertDialog(
        title: const Text('Log Out'),
        content: const Text('Are you sure you want to log out?'),
        actions: <CupertinoDialogAction>[
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Cancel'),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              Navigator.pop(context);
              debugPrint('User logged out');
            },
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
  }
}
