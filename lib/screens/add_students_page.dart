import 'package:aut_cse464_class_project/models/student_model.dart';
import 'package:aut_cse464_class_project/provider/student_management_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddStudentsPage extends StatefulWidget {
  const AddStudentsPage({super.key, this.student, this.documentId});

  final StudentModel? student;
  final String? documentId;

  @override
  State<AddStudentsPage> createState() => _AddStudentsPageState();
}

class _AddStudentsPageState extends State<AddStudentsPage> {
  final formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController idController = TextEditingController();
  final TextEditingController cgpaController = TextEditingController();
  final TextEditingController disController = TextEditingController();

  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    final student = widget.student;
    if (student != null) {
      nameController.text = student.name;
      idController.text = student.id.toString();
      cgpaController.text = student.cgpa.toString();
      disController.text = student.department;
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    idController.dispose();
    cgpaController.dispose();
    disController.dispose();
    super.dispose();
  }

  Future<void> saveStudent() async {
    if (!formKey.currentState!.validate()) return;

    setState(() => isSaving = true);
    final student = StudentModel(
      id: int.parse(idController.text),
      name: nameController.text.trim(),
      department: disController.text.trim(),
      cgpa: double.parse(cgpaController.text),
    );

    try {
      final provider = Provider.of<StudentManagementProvider>(
        context,
        listen: false,
      );
      if (widget.documentId == null) {
        await provider.addStudent(student: student);
      } else {
        await provider.updateStudent(
          documentId: widget.documentId!,
          student: student,
        );
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.documentId == null
                ? 'Student saved successfully'
                : 'Student updated successfully',
          ),
        ),
      );
      Navigator.of(context).pop();
    } on FirebaseException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save student: ${error.message}')),
      );
    } finally {
      if (mounted) setState(() => isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.student == null ? "Add Student" : "Edit Student"),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),

      bottomNavigationBar: Container(
        padding: EdgeInsets.all(20),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            foregroundColor: Colors.white,
            backgroundColor: Colors.pink,
          ),
          onPressed: isSaving ? null : saveStudent,
          child: isSaving
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(
                  widget.student == null ? "Save Student" : "Update Student",
                ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  label: Text("Student Name"),
                  prefixIcon: Icon(Icons.person, color: Colors.pink),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Name is required";
                  } else if (value.length < 5) {
                    return "Name must be at least 5 letters";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 10),
              TextFormField(
                controller: idController,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  label: Text("Student ID"),
                  prefixIcon: Icon(Icons.person, color: Colors.pink),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),

                validator: (value) {
                  if (value == null || int.tryParse(value) == null) {
                    return "Enter a valid id";
                  }
                  if (value.length != 7) {
                    return "ID must be 7 digits";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 10),
              TextFormField(
                controller: cgpaController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  label: Text("Student CGPA"),
                  prefixIcon: Icon(Icons.numbers, color: Colors.pink),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                validator: (value) {
                  final cgpa = double.tryParse(value ?? '');
                  if (cgpa == null || cgpa < 0 || cgpa > 4) {
                    return "Enter a CGPA between 0 and 4";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 10),
              TextFormField(
                controller: disController,
                keyboardType: TextInputType.text,
                maxLines: 1,
                decoration: InputDecoration(
                  label: Text("Department"),
                  prefixIcon: Icon(Icons.person, color: Colors.pink),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Department is required";
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
