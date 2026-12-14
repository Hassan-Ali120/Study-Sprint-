import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  final _data = AppData();

  void _addSubject() {
    final nameCtrl = TextEditingController();
    final instrCtrl = TextEditingController();
    final schedCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add New Course',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Course Name',
                hintText: 'e.g. Linear Algebra',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: instrCtrl,
              decoration: const InputDecoration(
                labelText: 'Instructor',
                hintText: 'e.g. Dr. Ahmed',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: schedCtrl,
              decoration: const InputDecoration(
                labelText: 'Schedule',
                hintText: 'e.g. Mon / Wed 10:00 AM',
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (nameCtrl.text.trim().isEmpty) return;
                  setState(() {
                    _data.subjects.add(
                      Subject(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        name: nameCtrl.text.trim(),
                        instructor: instrCtrl.text.trim(),
                        schedule: schedCtrl.text.trim(),
                      ),
                    );
                  });
                  Navigator.pop(context);
                },
                child: const Text('Add Course'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _deleteSubject(Subject s) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Course'),
        content: Text('Remove "${s.name}" from your courses?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() => _data.subjects.remove(s));
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.urgent),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showProgress(Subject s) {
    double attended = s.attendedClasses.toDouble();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                s.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Instructor: ${s.instructor}',
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Classes Attended',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text('${attended.toInt()} / ${s.totalClasses}'),
                ],
              ),
              Slider(
                value: attended,
                min: 0,
                max: s.totalClasses.toDouble(),
                divisions: s.totalClasses,
                activeColor: AppTheme.primary,
                onChanged: (v) => setSheet(() => attended = v),
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: attended / s.totalClasses,
                backgroundColor: AppTheme.lightBg,
                valueColor: AlwaysStoppedAnimation(
                  attended / s.totalClasses >= 0.75
                      ? AppTheme.success
                      : AppTheme.urgent,
                ),
                minHeight: 8,
              ),
              const SizedBox(height: 8),
              Text(
                attended / s.totalClasses >= 0.75
                    ? '✅ Attendance OK (${((attended / s.totalClasses) * 100).toInt()}%)'
                    : '⚠️  Low attendance (${((attended / s.totalClasses) * 100).toInt()}%) — 75% required',
                style: TextStyle(
                  color: attended / s.totalClasses >= 0.75
                      ? AppTheme.success
                      : AppTheme.urgent,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Course Progress',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Slider(
                value: s.progress,
                min: 0,
                max: 1,
                divisions: 20,
                activeColor: AppTheme.secondary,
                onChanged: (v) => setSheet(() => s.progress = v),
              ),
              Text('${(s.progress * 100).toInt()}% of syllabus covered'),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      s.attendedClasses = attended.toInt();
                    });
                    Navigator.pop(context);
                  },
                  child: const Text('Save Progress'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Courses'),
        backgroundColor: Colors.deepPurpleAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _addSubject,
            tooltip: 'Add Course',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addSubject,
        icon: const Icon(Icons.add),
        label: const Text('Add Course'),
      ),
      body: _data.subjects.isEmpty
          ? _emptyState()
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _data.subjects.length,
              itemBuilder: (_, i) => _courseCard(_data.subjects[i]),
            ),
    );
  }

  Widget _courseCard(Subject s) {
    final pct = s.attendedClasses / s.totalClasses;
    final ok = pct >= 0.75;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: AppTheme.cardDecoration,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => _showProgress(s),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: Text(s.name, style: AppTheme.cardTitle)),
                  IconButton(
                    icon: const Icon(
                      Icons.delete_outline,
                      color: Colors.redAccent,
                      size: 20,
                    ),
                    onPressed: () => _deleteSubject(s),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${s.instructor}  ·  ${s.schedule}',
                style: AppTheme.cardSubtitle,
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Attendance',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  Text(
                    '${s.attendedClasses}/${s.totalClasses}  (${(pct * 100).toInt()}%)',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: ok ? AppTheme.success : AppTheme.urgent,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: pct,
                  minHeight: 6,
                  backgroundColor: AppTheme.lightBg,
                  valueColor: AlwaysStoppedAnimation(
                    ok ? AppTheme.success : AppTheme.urgent,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Course Progress',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  Text(
                    '${(s.progress * 100).toInt()}%',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: s.progress,
                  minHeight: 6,
                  backgroundColor: AppTheme.lightBg,
                  valueColor: const AlwaysStoppedAnimation(AppTheme.primary),
                ),
              ),
              const SizedBox(height: 8),
              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'Tap to update →',
                  style: TextStyle(fontSize: 11, color: AppTheme.primary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.menu_book_outlined, size: 64, color: Colors.grey[300]),
          const SizedBox(height: 16),
          const Text(
            'No courses yet',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: _addSubject,
            icon: const Icon(Icons.add),
            label: const Text('Add your first course'),
          ),
        ],
      ),
    );
  }
}
