import 'package:flutter/material.dart';
import 'package:newsprint/theme/theme_provider.dart';
import '../theme/app_theme.dart';
import 'package:provider/provider.dart';


class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _dailyReminderEnabled = true;
  int _dailyGoalMinutes = 120;
  String _selectedSemester = 'Semester 5';

  final List<String> _semesters = ['Semester 1', 'Semester 2', 'Semester 3', 'Semester 4', 'Semester 5', 'Semester 6', 'Semester 7', 'Semester 8'];

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('STUDY PREFERENCES', style: AppTheme.sectionLabel),
          const SizedBox(height: 8),
          _card([
            _settingTile(
              icon: Icons.timer,
              title: 'Daily Study Goal',
              subtitle: '$_dailyGoalMinutes minutes',
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove_circle_outline, color: AppTheme.primary),
                    onPressed: () => setState(() { if (_dailyGoalMinutes > 30) _dailyGoalMinutes -= 30; }),
                  ),
                  Text('$_dailyGoalMinutes min', style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primary)),
                  IconButton(
                    icon: const Icon(Icons.add_circle_outline, color: AppTheme.primary),
                    onPressed: () => setState(() { if (_dailyGoalMinutes < 480) _dailyGoalMinutes += 30; }),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            _settingTile(
              icon: Icons.layers,
              title: 'Current Semester',
              subtitle: _selectedSemester,
              trailing: DropdownButton<String>(
                value: _selectedSemester,
                underline: const SizedBox(),
                style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold, fontSize: 13),
                items: _semesters.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                onChanged: (v) => setState(() => _selectedSemester = v!),
              ),
            ),
          ]),
          const SizedBox(height: 16),
          const Text('NOTIFICATIONS', style: AppTheme.sectionLabel),
          const SizedBox(height: 8),
          _card([
            SwitchListTile(
              activeThumbColor: AppTheme.primary,
              secondary: const Icon(Icons.notifications, color: AppTheme.primary),
              title: const Text('Push Notifications'),
              subtitle: const Text('Get alerts for deadlines'),
              value: _notificationsEnabled,
              onChanged: (v) => setState(() => _notificationsEnabled = v),
            ),
            const Divider(height: 1),
            SwitchListTile(
              activeThumbColor: AppTheme.primary,
              secondary: const Icon(Icons.alarm, color: AppTheme.primary),
              title: const Text('Daily Study Reminder'),
              subtitle: const Text('Reminder at 8:00 PM daily'),
              value: _dailyReminderEnabled,
              onChanged: (v) => setState(() => _dailyReminderEnabled = v),
            ),
          ]),
          const SizedBox(height: 16),
          const Text('APPEARANCE', style: AppTheme.sectionLabel),
          const SizedBox(height: 8),
          _card([
            SwitchListTile(
  secondary: const Icon(
    Icons.dark_mode,
    color: AppTheme.primary,
  ),
  title: const Text("Dark Mode"),
  subtitle: const Text("Enable Dark Theme"),
  value: themeProvider.isDarkMode,
  onChanged: (value) {
    themeProvider.toggleTheme(value);
  },
),
          ]),
          const SizedBox(height: 16),
          const Text('ACCOUNT', style: AppTheme.sectionLabel),
          const SizedBox(height: 8),
          _card([
            _settingTile(icon: Icons.info_outline, title: 'App Version', subtitle: 'StudySprint v1.0.0'),
            const Divider(height: 1),
            _settingTile(
              icon: Icons.delete_forever,
              title: 'Clear All Data',
              subtitle: 'Remove all subjects and assignments',
              titleColor: AppTheme.urgent,
              onTap: () => _confirmClear(),
            ),
          ]),
        ],
      ),
    );
  }

  void _confirmClear() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Clear All Data'),
        content: const Text('This will remove all your subjects, assignments, and timetable data. This cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.urgent),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }

  Widget _card(List<Widget> children) {
    return Container(
      decoration: AppTheme.cardDecoration,
      child: Column(children: children),
    );
  }

  Widget _settingTile({
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
    Color? titleColor,
  }) {
    return ListTile(
      leading: Icon(icon, color: titleColor ?? AppTheme.primary),
      title: Text(title, style: TextStyle(color: titleColor, fontWeight: FontWeight.w500)),
      subtitle: subtitle != null ? Text(subtitle, style: const TextStyle(fontSize: 12)) : null,
      trailing: trailing ?? (onTap != null ? const Icon(Icons.chevron_right, color: Colors.grey) : null),
      onTap: onTap,
    );
  }
}