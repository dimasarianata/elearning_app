import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'login_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Map<String, dynamic>? user;

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {
    final data = await AuthService.getUser();
    setState(() {
      user = data;
    });
  }

  void showEditDialog() {
    if (user == null) return;

    final kelasController =
        TextEditingController(text: user!['kelas']);
    final universitasController =
        TextEditingController(text: user!['universitas']);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Edit Profile"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: kelasController,
              decoration: InputDecoration(labelText: "Kelas"),
            ),
            TextField(
              controller: universitasController,
              decoration: InputDecoration(labelText: "Universitas"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () async {
              user!['kelas'] = kelasController.text;
              user!['universitas'] = universitasController.text;

              await AuthService.updateProfile(user!);

              Navigator.pop(context);
              await loadUser();
            },
            child: Text("Simpan"),
          )
        ],
      ),
    );
  }

  Widget buildInfoTile(String title, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey[700]),
          SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: TextStyle(
                      fontSize: 12, color: Colors.grey)),
              SizedBox(height: 2),
              Text(value,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600)),
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (user == null) {
      return Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: Color(0xFFF5F6FA),
      body: SafeArea(
        child: Column(
          children: [

            // 🔥 HEADER
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Profile",
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold)),
                  Icon(Icons.settings)
                ],
              ),
            ),

            // 🔥 AVATAR
            CircleAvatar(
              radius: 45,
              backgroundColor: Colors.blue.shade100,
              child: Icon(Icons.person,
                  size: 50, color: Colors.blue),
            ),

            SizedBox(height: 12),

            Text(user!['username'],
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold)),

            SizedBox(height: 20),

            // 🔥 CARD INFO
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: Column(
                  children: [

                    buildInfoTile(
                        "NIM", user!['nim'], Icons.badge),
                    buildInfoTile(
                        "Kelas", user!['kelas'], Icons.class_),
                    buildInfoTile(
                        "Universitas",
                        user!['universitas'],
                        Icons.school),

                    SizedBox(height: 30),

                    // 🔥 BUTTON EDIT
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: showEditDialog,
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                              vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(12),
                          ),
                        ),
                        child: Text("Edit Profile"),
                      ),
                    ),

                    SizedBox(height: 10),

                    // 🔥 BUTTON LOGOUT
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () async {
                          await AuthService.logout();

                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (_) => LoginPage()),
                            (route) => false,
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                              vertical: 14),
                          foregroundColor: Colors.red,
                          side: BorderSide(color: Colors.red),
                        ),
                        child: Text("Logout"),
                      ),
                    ),

                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}