import 'package:flutter/material.dart';
import '../model/student.dart';

class StudentDetailsScreen extends StatelessWidget {
  const StudentDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Retrieve the arguments passed from previous screen
    final args = ModalRoute.of(context)?.settings.arguments;
    
    // Handle null case
    if (args == null || args is! Student) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(
          child: Text('No student data found'),
        ),
      );
    }
    
    final Student student = args;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Details'),
        elevation: 2,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.blue,
                  child: Text(
                    student.name[0],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildDetailCard(
                icon: Icons.person,
                title: 'Name',
                value: student.name,
              ),
              _buildDetailCard(
                icon: Icons.email,
                title: 'Email',
                value: student.email,
              ),
              _buildDetailCard(
                icon: Icons.book,
                title: 'Course',
                value: student.course,
              ),
              _buildDetailCard(
                icon: Icons.cake,
                title: 'Age',
                value: '${student.age} years',
              ),
              _buildDetailCard(
                icon: Icons.grade,
                title: 'Grade',
                value: student.grade,
              ),
              _buildDetailCard(
                icon: Icons.badge,
                title: 'Student ID',
                value: '#${student.id.toString().padLeft(4, '0')}',
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Back to List'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: Colors.blue),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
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
}