import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../../services/user_provider.dart';
import '../widgets/student_bottom_nav.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _emailAlerts = false;
  bool _smsReminders = true;
  bool _darkMode = false;
  String _selectedLanguage = 'English';

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final isDark = userProvider.themeMode == ThemeMode.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Settings & Preferences',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('ACCOUNT SETTINGS'),
            _buildCard(context, [
              _buildListTile('Edit Profile', Icons.person_outline, onTap: () {}),
              _buildDivider(context),
              _buildListTile('Change Password', Icons.lock_outline, onTap: () {}),
            ]),
            const SizedBox(height: 24),
            _buildSectionHeader('NOTIFICATIONS'),
            _buildCard(context, [
              _buildSwitchTile(context, 'Push Notifications', Icons.notifications_none, _pushNotifications, (val) => setState(() => _pushNotifications = val)),
              _buildDivider(context),
              _buildSwitchTile(context, 'Email Alerts', Icons.email_outlined, _emailAlerts, (val) => setState(() => _emailAlerts = val)),
              _buildDivider(context),
              _buildSwitchTile(context, 'SMS Reminders', Icons.sms_outlined, _smsReminders, (val) => setState(() => _smsReminders = val)),
            ]),
            const SizedBox(height: 24),
            _buildSectionHeader('PREFERENCES'),
            _buildCard(context, [
              _buildSwitchTile(context, 'Dark Mode', Icons.dark_mode_outlined, isDark, (val) {
                userProvider.setThemeMode(val ? ThemeMode.dark : ThemeMode.light);
              }),
              _buildDivider(context),
              ListTile(
                leading: const Icon(Icons.language, color: AppColors.primary),
                title: const Text('Language', style: TextStyle(fontWeight: FontWeight.w600)),
                trailing: DropdownButton<String>(
                  value: _selectedLanguage,
                  underline: const SizedBox(),
                  onChanged: (String? newValue) {
                    if (newValue != null) setState(() => _selectedLanguage = newValue);
                  },
                  items: <String>['English', 'Amharic'].map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
              ),
            ]),
            const SizedBox(height: 24),
            _buildSectionHeader('SUPPORT & LEGAL'),
            _buildCard(context, [
              _buildListTile('Help Center', Icons.help_outline, onTap: () {}),
              _buildDivider(context),
              _buildListTile('Contact Us', Icons.support_agent, onTap: () {}),
              _buildDivider(context),
              _buildListTile('Privacy Policy', Icons.privacy_tip_outlined, onTap: () {}),
            ]),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 56),
                backgroundColor: Colors.red.shade50,
                foregroundColor: Colors.red,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: Colors.red.shade100),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.logout, size: 20),
                  SizedBox(width: 12),
                  Text('Logout', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
      bottomNavigationBar: const StudentBottomNav(currentIndex: 3),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.2),
      ),
    );
  }

  Widget _buildCard(BuildContext context, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildListTile(String title, IconData icon, {VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap,
    );
  }

  Widget _buildSwitchTile(BuildContext context, String title, IconData icon, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      secondary: Icon(icon, color: AppColors.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      value: value,
      activeColor: AppColors.primary,
      onChanged: onChanged,
    );
  }

  Widget _buildDivider(BuildContext context) {
    return Divider(height: 1, indent: 56, endIndent: 16, color: Theme.of(context).dividerColor);
  }
}
