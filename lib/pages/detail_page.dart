import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/course.dart';
import '../providers/attendance_provider.dart';
import 'teknik_sipil_page.dart';

class DetailPage extends StatelessWidget {
  final Course course;

  const DetailPage({super.key, required this.course});

  Widget menuItem(BuildContext context, String title, IconData icon) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("$title belum tersedia")),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final attend = context.watch<AttendanceProvider>();
    final isPresent = attend.isPresent(course.title);

    return Scaffold(
      appBar: AppBar(title: Text(course.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Info dosen
            ListTile(
              leading: const Icon(Icons.person),
              title: Text(course.lecturer.name),
              subtitle: const Text("Dosen Pengampu"),
            ),

            const SizedBox(height: 10),

            menuItem(context, "Forum Diskusi", Icons.forum),
            menuItem(context, "Pengumpulan Tugas", Icons.assignment),
            menuItem(context, "Kelas Online", Icons.video_call),

            // 🔥 PRESENSI REAL
            Card(
              child: ListTile(
                leading: const Icon(Icons.check_circle),
                title: const Text("Presensi"),
                subtitle: Text(
                  isPresent ? "Status: Hadir" : "Status: Belum hadir",
                ),
                trailing: Switch(
                  value: isPresent,
                  onChanged: (_) {
                    context
                        .read<AttendanceProvider>()
                        .toggle(course.title);
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const TeknikSipilPage(),
                  ),
                );
              },
              child: const Text("Lihat IPK (Teknik Sipil)"),
            ),
          ],
        ),
      ),
    );
  }
}