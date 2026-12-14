import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final _data = AppData();

  String _timeAgo(DateTime t) {
    final diff = DateTime.now().difference(t);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }

  void _markAllRead() {
    setState(() {
      for (var n in _data.notifications) {
        n.isRead = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final unread = _data.notifications.where((n) => !n.isRead).toList();
    final read = _data.notifications.where((n) => n.isRead).toList();

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
        title: const Text('Notifications', style: TextStyle(fontWeight: FontWeight.w600)),
        actions: [
          if (_data.unreadCount > 0)
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: TextButton.icon(
                onPressed: _markAllRead,
                icon: const Icon(Icons.done_all_rounded, color: Colors.white, size: 18),
                label: const Text('Mark all read', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
              ),
            ),
        ],
      ),
      body: _data.notifications.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.notifications_off_outlined, size: 72, color: Colors.grey[300]),
                  const SizedBox(height: 12),
                  const Text('All caught up! No notifications', style: TextStyle(color: Colors.grey, fontSize: 15, fontWeight: FontWeight.w500)),
                ],
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (unread.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.only(left: 4, bottom: 10),
                    child: Text('NEW', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.primary, letterSpacing: 1.2)),
                  ),
                  ...unread.map((n) => _notifCard(n)),
                  const SizedBox(height: 20),
                ],
                if (read.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.only(left: 4, bottom: 10),
                    child: Text('EARLIER', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey[600], letterSpacing: 1.2)),
                  ),
                  ...read.map((n) => _notifCard(n)),
                ],
              ],
            ),
    );
  }

  Widget _notifCard(AppNotification n) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: n.isRead ? Colors.white : AppTheme.primary,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: n.isRead ? Colors.grey[200]! : AppTheme.primary,
          width: 1,
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: CircleAvatar(
            radius: 22,
            backgroundColor: n.isRead ? Colors.grey[100] : AppTheme.primary,
            child: Icon(
              n.isRead ? Icons.notifications_none_rounded : Icons.notifications_active_rounded,
              color: n.isRead ? Colors.grey[600] : AppTheme.primary,
              size: 22,
            ),
          ),
          title: Text(
            n.title, 
            style: TextStyle(
              fontWeight: n.isRead ? FontWeight.w600 : FontWeight.bold, 
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Text(n.body, style: TextStyle(fontSize: 13, color: Colors.grey[600], height: 1.2)),
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(_timeAgo(n.time), style: TextStyle(fontSize: 11, color: Colors.grey[500], fontWeight: FontWeight.w500)),
              if (!n.isRead) ...[
                const SizedBox(height: 8),
                Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppTheme.primary, shape: BoxShape.circle)),
              ],
            ],
          ),
          onTap: () => setState(() => n.isRead = true),
        ),
      ),
    );
  }
}