import 'package:cloud_firestore/cloud_firestore.dart';

class Subject {
  final String id;
  String name;
  String instructor;
  String schedule;
  int totalClasses;
  int attendedClasses;
  double progress;

  Subject({
    required this.id,
    required this.name,
    required this.instructor,
    required this.schedule,
    this.totalClasses = 40,
    this.attendedClasses = 0,
    this.progress = 0.0,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'instructor': instructor,
      'schedule': schedule,
      'totalClasses': totalClasses,
      'attendedClasses': attendedClasses,
      'progress': progress,
    };
  }

  factory Subject.fromMap(String id, Map<String, dynamic> map) {
    return Subject(
      id: id,
      name: map['name'] ?? '',
      instructor: map['instructor'] ?? '',
      schedule: map['schedule'] ?? '',
      totalClasses: map['totalClasses'] ?? 40,
      attendedClasses: map['attendedClasses'] ?? 0,
      progress: (map['progress'] ?? 0.0).toDouble(),
    );
  }
}

// ─── Assignment Model ─────────────────────────────────────────────────────────
enum AssignmentStatus { pending, submitted, overdue }

class Assignment {
  final String id;
  String title;
  String subjectName;
  DateTime dueDate;
  AssignmentStatus status;
  String? notes;

  Assignment({
    required this.id,
    required this.title,
    required this.subjectName,
    required this.dueDate,
    this.status = AssignmentStatus.pending,
    this.notes,
  });

  bool get isUrgent =>
      dueDate.difference(DateTime.now()).inDays <= 1 &&
      status == AssignmentStatus.pending;

  bool get isDueThisWeek =>
      dueDate.difference(DateTime.now()).inDays <= 7 &&
      status == AssignmentStatus.pending;

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'subjectName': subjectName,
      'dueDate': Timestamp.fromDate(dueDate),
      'status': status.name,
      'notes': notes,
    };
  }

  factory Assignment.fromMap(String id, Map<String, dynamic> map) {
    return Assignment(
      id: id,
      title: map['title'] ?? '',
      subjectName: map['subjectName'] ?? '',
      dueDate: (map['dueDate'] as Timestamp).toDate(),
      status: AssignmentStatus.values.firstWhere(
        (e) => e.name == map['status'],
        orElse: () => AssignmentStatus.pending,
      ),
      notes: map['notes'],
    );
  }
}
// ─── Notification Model ───────────────────────────────────────────────────────
class AppNotification {
  final String id;
  final String title;
  final String body;
  final DateTime time;
  bool isRead;

  AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    this.isRead = false,
  });
}

class TimetableSlot {
  final String id;
  String subjectName;
  String day;
  String startTime;
  String endTime;
  String room;

  TimetableSlot({
    required this.id,
    required this.subjectName,
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.room,
  });

  Map<String, dynamic> toMap() {
    return {
      'subjectName': subjectName,
      'day': day,
      'startTime': startTime,
      'endTime': endTime,
      'room': room,
    };
  }

  factory TimetableSlot.fromMap(
      String id,
      Map<String, dynamic> map,
      ) {
    return TimetableSlot(
      id: id,
      subjectName: map['subjectName'] ?? '',
      day: map['day'] ?? '',
      startTime: map['startTime'] ?? '',
      endTime: map['endTime'] ?? '',
      room: map['room'] ?? '',
    );
  }
}

// ─── App State (simple in-memory store) ──────────────────────────────────────
class AppData {
  static final AppData _instance = AppData._internal();
  factory AppData() => _instance;
  AppData._internal();

  // Subjects
  List<Subject> subjects = [
    Subject(
      id: 's1',
      name: 'Calculus',
      instructor: 'Dr. Ahmed',
      schedule: 'Mon / Wed 9:00 AM',
      totalClasses: 40,
      attendedClasses: 28,
      progress: 0.62,
    ),
    Subject(
      id: 's2',
      name: 'Mobile Application Development',
      instructor: 'Prof. Sara',
      schedule: 'Tue / Thu 11:00 AM',
      totalClasses: 38,
      attendedClasses: 30,
      progress: 0.78,
    ),
    Subject(
      id: 's3',
      name: 'Object-Oriented Programming',
      instructor: 'Mr. Bilal',
      schedule: 'Mon / Fri 1:00 PM',
      totalClasses: 35,
      attendedClasses: 20,
      progress: 0.50,
    ),
    Subject(
      id: 's4',
      name: 'Digital Logic Design',
      instructor: 'Ms. Fatima',
      schedule: 'Wed / Fri 3:00 PM',
      totalClasses: 36,
      attendedClasses: 31,
      progress: 0.86,
    ),
  ];

  // Assignments
  List<Assignment> assignments = [
    Assignment(
      id: 'a1',
      title: 'Row Echelon Form',
      subjectName: 'Calculus',
      dueDate: DateTime.now().add(const Duration(days: 1)),
      status: AssignmentStatus.pending,
      notes: 'Solve exercises 3.1 to 3.5 from textbook',
    ),
    Assignment(
      id: 'a2',
      title: 'Lab Report',
      subjectName: 'Mobile Application Development',
      dueDate: DateTime.now().add(const Duration(days: 3)),
      status: AssignmentStatus.pending,
      notes: 'Include screenshots and Flutter code snippets',
    ),
    Assignment(
      id: 'a3',
      title: 'Polymorphism Demo',
      subjectName: 'Object-Oriented Programming',
      dueDate: DateTime.now().add(const Duration(days: 10)),
      status: AssignmentStatus.pending,
    ),
    Assignment(
      id: 'a4',
      title: 'Karnaugh Map Exercise',
      subjectName: 'Digital Logic Design',
      dueDate: DateTime.now().subtract(const Duration(days: 2)),
      status: AssignmentStatus.submitted,
    ),
    Assignment(
      id: 'a5',
      title: 'Integration Assignment',
      subjectName: 'Calculus',
      dueDate: DateTime.now().subtract(const Duration(days: 5)),
      status: AssignmentStatus.overdue,
    ),
  ];

  // Timetable
  List<TimetableSlot> timetable = [
    TimetableSlot(id: 't1', subjectName: 'Calculus', day: 'Monday', startTime: '9:00 AM', endTime: '10:30 AM', room: 'Room 201'),
    TimetableSlot(id: 't2', subjectName: 'Object-Oriented Programming', day: 'Monday', startTime: '1:00 PM', endTime: '2:30 PM', room: 'Lab 3'),
    TimetableSlot(id: 't3', subjectName: 'Mobile Application Development', day: 'Tuesday', startTime: '11:00 AM', endTime: '12:30 PM', room: 'Room 305'),
    TimetableSlot(id: 't4', subjectName: 'Calculus', day: 'Wednesday', startTime: '9:00 AM', endTime: '10:30 AM', room: 'Room 201'),
    TimetableSlot(id: 't5', subjectName: 'Digital Logic Design', day: 'Wednesday', startTime: '3:00 PM', endTime: '4:30 PM', room: 'Room 102'),
    TimetableSlot(id: 't6', subjectName: 'Mobile Application Development', day: 'Thursday', startTime: '11:00 AM', endTime: '12:30 PM', room: 'Room 305'),
    TimetableSlot(id: 't7', subjectName: 'Object-Oriented Programming', day: 'Friday', startTime: '1:00 PM', endTime: '2:30 PM', room: 'Lab 3'),
    TimetableSlot(id: 't8', subjectName: 'Digital Logic Design', day: 'Friday', startTime: '3:00 PM', endTime: '4:30 PM', room: 'Room 102'),
  ];

  // Notifications
  List<AppNotification> notifications = [
    AppNotification(id: 'n1', title: 'Assignment Due Tomorrow', body: 'Row Echelon Form for Calculus is due tomorrow.', time: DateTime.now().subtract(const Duration(hours: 2)), isRead: false),
    AppNotification(id: 'n2', title: 'New Grade Posted', body: 'Your Karnaugh Map result is now available.', time: DateTime.now().subtract(const Duration(hours: 5)), isRead: false),
    AppNotification(id: 'n3', title: 'Class Cancelled', body: 'Monday Calculus class is cancelled.', time: DateTime.now().subtract(const Duration(days: 1)), isRead: true),
    AppNotification(id: 'n4', title: 'Study Reminder', body: "Don't forget to review OOP concepts before Thursday.", time: DateTime.now().subtract(const Duration(days: 2)), isRead: true),
  ];

  int get unreadCount => notifications.where((n) => !n.isRead).length;
}