import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseService {
  FirebaseService._internal();

  static final FirebaseService instance = FirebaseService._internal();

  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // ==========================
  // AUTH
  // ==========================

  User? get currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  bool get isLoggedIn => currentUser != null;

  Future<UserCredential> signUp({
    required String name,
    required String email,
    required String password,
    required String semester,
    required String phoneNumber, 
    required String studentId,   
    required String program,     
  }) async { 
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    await credential.user!.updateDisplayName(name);

    // Fixed: Now saving the extra parameters to your Firestore document
    await _db.collection('users').doc(credential.user!.uid).set({
      'uid': credential.user!.uid,
      'name': name,
      'email': email.trim(),
      'semester': semester,
      'phoneNumber': phoneNumber,
      'studentId': studentId,
      'program': program,
      'createdAt': FieldValue.serverTimestamp(),
    });

    return credential;
  }

  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) {
    return _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(
      email: email.trim(),
    );
  }

  // ==========================
  // USER COLLECTION
  // ==========================

  CollectionReference<Map<String, dynamic>> _collection(String name) {
    final uid = currentUser?.uid;

    if (uid == null) {
      throw Exception("User not signed in.");
    }

    return _db
        .collection('users')
        .doc(uid)
        .collection(name);
  }

  // ==========================
  // SUBJECTS
  // ==========================

  Stream<QuerySnapshot<Map<String, dynamic>>> getSubjects() {
    return _collection('subjects').snapshots();
  }

  Future<void> addSubject(Map<String, dynamic> data) {
    return _collection('subjects').add(data);
  }

  Future<void> updateSubject(
    String id,
    Map<String, dynamic> data,
  ) {
    return _collection('subjects').doc(id).update(data);
  }

  Future<void> deleteSubject(String id) {
    return _collection('subjects').doc(id).delete();
  }

  // ==========================
  // ASSIGNMENTS
  // ==========================

  Stream<QuerySnapshot<Map<String, dynamic>>> getAssignments() {
    return _collection('assignments')
        .orderBy('dueDate')
        .snapshots();
  }

  Future<void> addAssignment(Map<String, dynamic> data) {
    return _collection('assignments').add(data);
  }

  Future<void> updateAssignment(
    String id,
    Map<String, dynamic> data,
  ) {
    return _collection('assignments').doc(id).update(data);
  }

  Future<void> deleteAssignment(String id) {
    return _collection('assignments').doc(id).delete();
  }

  // ==========================
  // TIMETABLE
  // ==========================

  Stream<QuerySnapshot<Map<String, dynamic>>> getTimetable() {
    return _collection('timetable').snapshots();
  }

  Future<void> addTimetable(Map<String, dynamic> data) {
    return _collection('timetable').add(data);
  }

  Future<void> updateTimetable(
    String id,
    Map<String, dynamic> data,
  ) {
    return _collection('timetable').doc(id).update(data);
  }

  Future<void> deleteTimetable(String id) {
    return _collection('timetable').doc(id).delete();
  }

  // ==========================
  // NOTIFICATIONS
  // ==========================

  Stream<QuerySnapshot<Map<String, dynamic>>> getNotifications() {
    return _collection('notifications')
        .orderBy('time', descending: true)
        .snapshots();
  }

  Future<void> addNotification(Map<String, dynamic> data) {
    return _collection('notifications').add(data);
  }

  Future<void> updateNotification(
    String id,
    Map<String, dynamic> data,
  ) {
    return _collection('notifications').doc(id).update(data);
  }

  Future<void> deleteNotification(String id) {
    return _collection('notifications').doc(id).delete();
  }

  // ==========================
  // USER PROFILE
  // ==========================

  Future<DocumentSnapshot<Map<String, dynamic>>> getProfile() {
    return _db
        .collection('users')
        .doc(currentUser!.uid)
        .get();
  }

  Future<void> updateProfile(Map<String, dynamic> data) {
    return _db
        .collection('users')
        .doc(currentUser!.uid)
        .update(data);
  }
}