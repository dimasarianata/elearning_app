import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../data/dummy_data.dart';
import 'course_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text("Mata Kuliah"),
        actions: [
          IconButton(
            onPressed: () =>
                context.read<ThemeProvider>().toggleTheme(),
            icon: Icon(theme.isDark
                ? Icons.light_mode
                : Icons.dark_mode),
          )
        ],
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: subjects.length,
        itemBuilder: (context, index) {
          final subject = subjects[index];
          final lecturer = lecturers[index];

          return Container(
            margin: EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.indigo,
                  Colors.indigoAccent,
                ],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              contentPadding: EdgeInsets.all(16),
              title: Text(
                subject,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                lecturer.name,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
              trailing: Icon(Icons.arrow_forward_ios,
                  color: Colors.white),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CoursePage(
                      courseName: subject,
                      lecturer: lecturer,
                    ),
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