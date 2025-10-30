import 'package:flutter/material.dart';
import '../model/student.dart';

class StudentListScreen extends StatelessWidget {
  const StudentListScreen({super.key});

  // Sample student data
  static final List<Student> students = [
    Student(
      id: 1,
      name: 'John Doe',
      email: 'john.doe@example.com',
      course: 'Computer Science',
      age: 20,
      grade: 'A',
    ),
    Student(
      id: 2,
      name: 'Jane Smith',
      email: 'jane.smith@example.com',
      course: 'Mathematics',
      age: 21,
      grade: 'A+',
    ),
    Student(
      id: 3,
      name: 'Mike Johnson',
      email: 'mike.johnson@example.com',
      course: 'Physics',
      age: 19,
      grade: 'B+',
    ),
    Student(
      id: 4,
      name: 'Emily Davis',
      email: 'emily.davis@example.com',
      course: 'Chemistry',
      age: 22,
      grade: 'A',
    ),
    Student(
      id: 5,
      name: 'David Wilson',
      email: 'david.wilson@example.com',
      course: 'Engineering',
      age: 20,
      grade: 'B',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student List'),
        elevation: 2,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blue,
                child: Text(
                  student.name[0],
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                student.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Text(student.course),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Navigate to student details using named route
                // and pass student object as arguments
                Navigator.pushNamed(
                  context,
                  '/student-details',
                  arguments: student,
                );
              },
            ),
          );
        },
      ),
    );
  }
}