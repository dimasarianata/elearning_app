import 'package:flutter/material.dart';
import 'profile_page.dart';
import 'pertemuan8_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  Widget buildMenuCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Widget page,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => page,
          ),
        );
      },
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 18),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),

        child: Row(
          children: [

            // ICON
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                icon,
                color: color,
                size: 28,
              ),
            ),

            const SizedBox(width: 18),

            // TEXT
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            Icon(
              Icons.arrow_forward_ios,
              size: 18,
              color: Colors.grey.shade500,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: const Color(0xFFF5F7FB),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        "E-Learning App",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade700,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        "Welcome back 👋",
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),

                  CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.blue.shade100,
                    child: Icon(
                      Icons.person,
                      color: Colors.blue.shade700,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // TITLE SECTION
              const Text(
                "Menu Pembelajaran",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 18),

              // MENU LIST
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [

                      // PERTEMUAN 8
                      buildMenuCard(
                        context: context,
                        title: "Pertemuan 8",
                        subtitle:
                            "Autocomplete dan Spinner",
                        icon: Icons.school,
                        color: Colors.blue,
                        page: const Pertemuan8Page(),
                      ),

                      // PROFILE
                      buildMenuCard(
                        context: context,
                        title: "Profile",
                        subtitle:
                            "Lihat dan edit data mahasiswa",
                        icon: Icons.person,
                        color: Colors.green,
                        page: const ProfilePage(),
                      ),

                      // COURSE
                      buildMenuCard(
                        context: context,
                        title: "Mata Kuliah",
                        subtitle:
                            "Daftar mata kuliah semester",
                        icon: Icons.menu_book,
                        color: Colors.orange,
                        page: const Pertemuan8Page(),
                      ),

                      // ASSIGNMENT
                      buildMenuCard(
                        context: context,
                        title: "Tugas",
                        subtitle:
                            "Lihat tugas dan deadline",
                        icon: Icons.assignment,
                        color: Colors.purple,
                        page: const Pertemuan8Page(),
                      ),

                      // QUIZ
                      buildMenuCard(
                        context: context,
                        title: "Quiz Online",
                        subtitle:
                            "Kerjakan quiz pembelajaran",
                        icon: Icons.quiz,
                        color: Colors.red,
                        page: const Pertemuan8Page(),
                      ),

                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: Container(
        height: 70,
        decoration: const BoxDecoration(
          color: Colors.white,
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.home,
                    color: Colors.blue),
                SizedBox(height: 4),
                Text(
                  "Home",
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 12,
                  ),
                ),
              ],
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.book_outlined,
                    color: Colors.grey),
                SizedBox(height: 4),
                Text(
                  "Course",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.person_outline,
                    color: Colors.grey),
                SizedBox(height: 4),
                Text(
                  "Profile",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}