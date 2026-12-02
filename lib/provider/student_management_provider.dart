import 'package:aut_cse464_class_project/models/student_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class StudentManagementProvider {
  StudentManagementProvider({FirebaseFirestore? firestore})
    : _students = (firestore ?? FirebaseFirestore.instance).collection(
        'students',
      );

  final CollectionReference<Map<String, dynamic>> _students;

  Stream<QuerySnapshot<Map<String, dynamic>>> get studentsStream =>
      _students.orderBy('name').snapshots();

  Future<void> addStudent({required StudentModel student}) async {
    await _students.add(student.toJson());
  }

  Future<void> updateStudent({
    required String documentId,
    required StudentModel student,
  }) async {
    await _students.doc(documentId).update(student.toJson());
  }

  Future<void> deleteStudent({required String documentId}) async {
    await _students.doc(documentId).delete();
  }
}
