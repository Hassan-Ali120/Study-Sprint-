import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BackupScreen extends StatelessWidget {
  const BackupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Backup & Restore')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: AppTheme.lightCardDecoration,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.cloud_upload_outlined, color: AppTheme.primary),
                      SizedBox(width: 8),
                      Text('Last Backup', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('Never backed up', style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('BACKUP', style: AppTheme.sectionLabel),
            const SizedBox(height: 8),
            _actionCard(
              icon: Icons.cloud_upload,
              title: 'Back up to Cloud',
              subtitle: 'Save your data to cloud storage',
              color: AppTheme.primary,
              onTap: () => _showSnack(context, 'Backup feature coming soon!'),
            ),
            const SizedBox(height: 8),
            _actionCard(
              icon: Icons.download,
              title: 'Export to File',
              subtitle: 'Download your data as a JSON file',
              color: AppTheme.coursesColor,
              onTap: () => _showSnack(context, 'Export feature coming soon!'),
            ),
            const SizedBox(height: 20),
            const Text('RESTORE', style: AppTheme.sectionLabel),
            const SizedBox(height: 8),
            _actionCard(
              icon: Icons.cloud_download,
              title: 'Restore from Cloud',
              subtitle: 'Recover your last saved backup',
              color: AppTheme.success,
              onTap: () => _showSnack(context, 'Restore feature coming soon!'),
            ),
            const SizedBox(height: 8),
            _actionCard(
              icon: Icons.upload_file,
              title: 'Import from File',
              subtitle: 'Upload a previously exported file',
              color: AppTheme.warning,
              onTap: () => _showSnack(context, 'Import feature coming soon!'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: AppTheme.cardDecoration,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: Colors.white),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }

  void _showSnack(BuildContext ctx, String msg) {
    ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: Text(msg), backgroundColor: AppTheme.primary));
  }
}