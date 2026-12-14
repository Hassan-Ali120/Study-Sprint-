import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:newsprint/pages/drawer_tile.dart';
import 'package:newsprint/screens/sign_in.dart';
import '../theme/app_theme.dart';
import '../screens/profile_screen.dart';
import '../screens/timetable_screen.dart';
import '../screens/courses_screen.dart';
import '../screens/assigments_screen.dart';
import '../screens/notifications.dart';
// import '../screens/backup.dart';
import '../screens/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _navigate(BuildContext context, Widget page) {
    Navigator.pop(context); // close drawer
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  void _logout(BuildContext context) {
    Navigator.pop(context);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1E2638),
        title: const Text('Logout', style: TextStyle(color: Colors.white)),
        content: const Text(
          'Are you sure you want to log out?',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.black)),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context); // Close Dialog
              // 1. Firebase SignOut
              await FirebaseAuth.instance.signOut();

              Navigator.pushAndRemoveUntil(
                // ignore: use_build_context_synchronously
                context,
                MaterialPageRoute(
                  builder: (_) => const SignInScreen(),
                ), // <--- Uncomment this line after creating signin_screen
                (route) => false, // Pure stack clear karo
              );
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // 1. Check if user is registered & active in Firebase Session
    final user = FirebaseAuth.instance.currentUser;

    // If no session exists, display a basic safety state instead of fallback data
    if (user == null) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: const Center(
          child: Text(
            'No active registered session. Please sign in.',
            style: TextStyle(color: Colors.black54, fontSize: 16),
          ),
        ),
      );
    }

    // 2. Fetch authentic credentials directly from user's Firebase profile
    final displayName =
        user.displayName ?? user.email?.split('@').first ?? 'Registered User';
    final userEmail = user.email ?? 'No registered email';
    final avatarLetter = displayName.isNotEmpty
        ? displayName[0].toUpperCase()
        : '?';

    // Professional Theme Hex Colors
    const backgroundColor = Colors.white;
    const borderColor = Colors.black54;
    const accentBlue = AppTheme.accent;

    const appBarColor = Colors.purple;
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: appBarColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'StudySprint',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.white),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const NotificationsScreen()),
            ).then((_) => setState(() {})),
          ),
        ],
      ),

      // ─── Drawer ───────────────────────────────────────────────────────────────
      drawer: Drawer(
        child: Container(
          color: Colors.white, // Changed to pure white for a clean look
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.only(
                  top: 50,
                  left: 16,
                  right: 16,
                  bottom: 20,
                ),
                color: const Color(0xFF5B52E8),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: Colors.white10,
                      child: Text(
                        avatarLetter,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  displayName,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: const Icon(
                                  Icons.close,
                                  color: Colors.black54,
                                  size: 18,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            userEmail,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),
              const DrawerSection('Main', textColor: Colors.black),

              DrawerTile(
                title: 'Profile',
                themeColor: Colors.black,
                bgColor: Colors.transparent,
                icon: Icons.person_outline,
                onTap: () => _navigate(context, const ProfileScreen()),
              ),
              DrawerTile(
                title: 'Timetable',
                themeColor: Colors.black,
                bgColor: Colors.transparent,
                icon: Icons.calendar_month_outlined,
                onTap: () => _navigate(context, const TimetableScreen()),
              ),
              DrawerTile(
                title: 'My Courses',
                themeColor: Colors.black,
                bgColor: Colors.transparent,
                icon: Icons.menu_book_outlined,
                onTap: () => _navigate(context, const CoursesScreen()),
              ),
              DrawerTile(
                title: 'Assignments',
                themeColor: Colors.black,
                bgColor: Colors.transparent,
                icon: Icons.assignment_outlined,
                onTap: () => _navigate(context, const AssignmentsScreen()),
              ),
              DrawerTile(
                title: 'Notifications',
                themeColor: Colors.black,
                bgColor: Colors.transparent,
                icon: Icons.notifications_outlined,
                onTap: () => _navigate(context, const NotificationsScreen()),
              ),

              const DrawerSection('System'),

              // DrawerTile(
              //   title: 'Backup & Restore',
              //   themeColor: Colors.white,
              //   bgColor: Colors.transparent,
              //   icon: Icons.cloud_outlined,
              //   onTap: () => _navigate(context, const BackupScreen()),
              // ),
              DrawerTile(
                title: 'Settings',
                themeColor: Colors.black,
                bgColor: Colors.transparent,
                icon: Icons.settings_outlined,
                onTap: () => _navigate(context, const SettingsScreen()),
              ),
              DrawerTile(
                title: 'Logout',
                themeColor: AppTheme.logoutColor,
                bgColor: Colors.transparent,
                icon: Icons.logout,
                onTap: () => _logout(context),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      // ─── Body ─────────────────────────────────────────────────────────────────
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Date banner
            Container(
              width: double.infinity,
              color: backgroundColor,
              padding: const EdgeInsets.only(left: 20, bottom: 16),
              child: Text(
                _todayLabel(),
                style: const TextStyle(color: Colors.black26, fontSize: 13),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "TODAY'S SNAPSHOT",
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Goal progress
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.black38),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.local_fire_department,
                                  color: Colors.orangeAccent,
                                  size: 18,
                                ),
                                const SizedBox(width: 6),
                                const Text(
                                  '0',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  'Day streak',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            const Text(
                              '45/120 min',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: const LinearProgressIndicator(
                            value: 0.0,
                            minHeight: 8,
                            backgroundColor: borderColor,
                            valueColor: AlwaysStoppedAnimation(accentBlue),
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            '50% of daily goal',
                            style: TextStyle(
                              color: accentBlue,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Stats row
                  Row(
                    children: [
                      _statCard(
                        '4',
                        'Subjects',
                        Colors.black,
                        Colors.white,
                        borderColor,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CoursesScreen(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      _statCard(
                        '3',
                        'Pending',
                        Colors.black,
                        Colors.white,
                        borderColor,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AssignmentsScreen(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      _statCard(
                        '2',
                        'Due Soon',
                        accentBlue,
                        Colors.white,
                        borderColor,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AssignmentsScreen(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Upcoming assignments
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'UPCOMING ASSIGNMENTS',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AssignmentsScreen(),
                          ),
                        ),
                        child: const Text(
                          'See all →',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.blue,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: borderColor),
                    ),
                    child: const Center(
                      child: Text(
                        'No pending assignments 🎉',
                        style: TextStyle(color: Colors.black54, fontSize: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(
    String value,
    String label,
    Color color,
    Color cardColor,
    Color borderColor, {
    VoidCallback? onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderColor),
          ),
          child: Column(
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(fontSize: 11, color: Colors.black54),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _todayLabel() {
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final now = DateTime.now();
    return '${days[now.weekday - 1]}, ${now.day} ${months[now.month - 1]} ${now.year}';
  }
}

class DrawerSection extends StatelessWidget {
  final String title;
  final Color textColor;
  const DrawerSection(this.title, {this.textColor = Colors.white38, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: textColor,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
