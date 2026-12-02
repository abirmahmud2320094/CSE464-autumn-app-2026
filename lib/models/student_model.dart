class StudentModel {
  final int id;
  final String name;
  final String department;
  final double cgpa;

  const StudentModel({
    required this.id,
    required this.name,
    required this.department,
    required this.cgpa,
  });

  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      department: json['department'] as String,
      cgpa: (json['cgpa'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'department': department,
    'cgpa': cgpa,
  };

  @override
  String toString() {
    return 'ID: $id, name: $name, department: $department, CGPA: $cgpa';
  }
}
