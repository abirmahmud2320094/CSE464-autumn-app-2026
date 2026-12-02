import 'package:aut_cse464_class_project/models/student_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('StudentModel serializes to and from Firestore fields', () {
    const student = StudentModel(
      id: 1234567,
      name: 'Student Example',
      department: 'CSE',
      cgpa: 3.75,
    );

    expect(
      StudentModel.fromJson(student.toJson()).toJson(),
      student.toJson(),
    );
  });
}
