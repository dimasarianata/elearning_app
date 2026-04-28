import 'lecturer.dart';

class Course {
  final String courseName;
  final String title;      
  final Lecturer lecturer;

  Course({
    required this.courseName,
    required this.title,
    required this.lecturer,
  });
}