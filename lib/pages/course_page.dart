import 'package:flutter/material.dart';
import '../models/course.dart';
import '../models/lecturer.dart';
import 'detail_page.dart';

class CoursePage extends StatelessWidget {
  final String courseName;
  final Lecturer lecturer;

  const CoursePage({
    super.key,
    required this.courseName,
    required this.lecturer,
  });

  @override
  Widget build(BuildContext context) {
    final meetings = List.generate(10, (i) {
      return Course(
        courseName: courseName,
        title: "Pertemuan ${i + 1}",
        lecturer: lecturer,
      );
    });

    return Scaffold(
      appBar: AppBar(title: Text(courseName)),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: meetings.length,
        itemBuilder: (context, index) {
          final m = meetings[index];

          return Card(
            child: ListTile(
              title: Text(m.title),
              subtitle: Text(
                lecturer.name,
                style: TextStyle(fontSize: 12),
              ),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(course: m),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}