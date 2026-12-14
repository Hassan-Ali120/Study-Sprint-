import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';

class AssignmentsScreen extends StatefulWidget {
  const AssignmentsScreen({super.key});

  @override
  State<AssignmentsScreen> createState() => _AssignmentsScreenState();
}

class _AssignmentsScreenState extends State<AssignmentsScreen>
    with SingleTickerProviderStateMixin {
  final _data = AppData();
  late TabController _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  List<Assignment> _filtered(AssignmentStatus status) =>
      _data.assignments.where((a) => a.status == status).toList();

  String _daysLabel(Assignment a) {
    final diff = a.dueDate.difference(DateTime.now()).inDays;
    if (diff < 0) return 'Overdue by ${-diff}d';
    if (diff == 0) return 'Due today';
    if (diff == 1) return 'Due tomorrow';
    return 'Due in $diff days';
  }

  Color _statusColor(Assignment a) {
    if (a.status == AssignmentStatus.submitted) return AppTheme.success;
    if (a.status == AssignmentStatus.overdue) return AppTheme.urgent;
    final diff = a.dueDate.difference(DateTime.now()).inDays;
    if (diff <= 1) return AppTheme.urgent;
    if (diff <= 7) return AppTheme.warning;
    return AppTheme.success;
  }

  void _addAssignment() {
    final titleCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    String? selectedSubject = _data.subjects.isNotEmpty
        ? _data.subjects.first.name
        : null;
    DateTime dueDate = DateTime.now().add(const Duration(days: 7));

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Container(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: StatefulBuilder(
          builder: (_, set) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Add Assignment',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  hintText: 'e.g. Chapter 5 Summary',
                ),
              ),
              const SizedBox(height: 12),
              if (_data.subjects.isNotEmpty)
                DropdownButtonFormField<String>(
                  initialValue: selectedSubject,
                  decoration: const InputDecoration(labelText: 'Subject'),
                  items: _data.subjects
                      .map(
                        (s) => DropdownMenuItem(
                          value: s.name,
                          child: Text(s.name),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => set(() => selectedSubject = v),
                ),
              const SizedBox(height: 12),
              InkWell(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: dueDate,
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                  );
                  if (picked != null) set(() => dueDate = picked);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.lightBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.calendar_today,
                        color: AppTheme.primary,
                        size: 18,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Due: ${dueDate.day}/${dueDate.month}/${dueDate.year}',
                        style: const TextStyle(color: AppTheme.primary),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: notesCtrl,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (titleCtrl.text.trim().isEmpty) return;
                    setState(() {
                      _data.assignments.add(
                        Assignment(
                          id: DateTime.now().millisecondsSinceEpoch.toString(),
                          title: titleCtrl.text.trim(),
                          subjectName: selectedSubject ?? 'General',
                          dueDate: dueDate,
                          notes: notesCtrl.text.trim().isEmpty
                              ? null
                              : notesCtrl.text.trim(),
                        ),
                      );
                    });
                    Navigator.pop(context);
                  },
                  child: const Text('Add Assignment'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _markDone(Assignment a) {
    setState(() => a.status = AssignmentStatus.submitted);
  }

  void _deleteAssignment(Assignment a) {
    setState(() => _data.assignments.remove(a));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Assignments'),
        backgroundColor: const Color.fromARGB(255, 12, 84, 117),
        actions: [
          IconButton(icon: const Icon(Icons.add), onPressed: _addAssignment),
        ],
        bottom: TabBar(
          controller: _tabs,
          labelColor: Colors.black87,
          unselectedLabelColor: Colors.white60,
          indicatorColor: Colors.white,
          tabs: [
            Tab(
              text: 'Pending (${_filtered(AssignmentStatus.pending).length})',
            ),
            Tab(text: 'Done (${_filtered(AssignmentStatus.submitted).length})'),
            Tab(
              text: 'Overdue (${_filtered(AssignmentStatus.overdue).length})',
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addAssignment,
        child: const Icon(Icons.add),
      ),
      body: TabBarView(
        controller: _tabs,
        children: [
          _buildList(AssignmentStatus.pending),
          _buildList(AssignmentStatus.submitted),
          _buildList(AssignmentStatus.overdue),
        ],
      ),
    );
  }

  Widget _buildList(AssignmentStatus status) {
    final items = _filtered(status);
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.assignment_turned_in_outlined,
              size: 64,
              color: Colors.grey[300],
            ),
            const SizedBox(height: 12),
            Text(
              status == AssignmentStatus.pending
                  ? 'No pending assignments 🎉'
                  : 'Nothing here',
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (_, i) => _assignmentCard(items[i]),
    );
  }

  Widget _assignmentCard(Assignment a) {
    final color = _statusColor(a);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: AppTheme.cardDecoration,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 4,
              height: 60,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(a.title, style: AppTheme.cardTitle),
                  const SizedBox(height: 3),
                  Text(a.subjectName, style: AppTheme.cardSubtitle),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.schedule, size: 13, color: color),
                      const SizedBox(width: 4),
                      Text(
                        _daysLabel(a),
                        style: TextStyle(
                          fontSize: 12,
                          color: color,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  if (a.notes != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      a.notes!,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color.fromARGB(255, 158, 158, 158),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Column(
              children: [
                if (a.status == AssignmentStatus.pending)
                  IconButton(
                    icon: const Icon(
                      Icons.check_circle_outline,
                      color: AppTheme.success,
                    ),
                    onPressed: () => _markDone(a),
                    tooltip: 'Mark done',
                  ),
                IconButton(
                  icon: const Icon(
                    Icons.delete_outline,
                    color: Colors.redAccent,
                  ),
                  onPressed: () => _deleteAssignment(a),
                  tooltip: 'Delete',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
