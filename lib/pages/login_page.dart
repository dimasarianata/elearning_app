import 'package:flutter/material.dart';
import 'main_page.dart';
import '../services/auth_service.dart';
import 'register_page.dart'; // 

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final username = TextEditingController();
  final password = TextEditingController();

  void login() async {
  bool success = await AuthService.login(
    username.text,
    password.text,
  );

  if (success) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => MainPage()),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Login gagal")),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.lightBlueAccent],
          ),
        ),
        child: Center(
          child: Card(
            margin: EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  // 🔹 TITLE
                  Text(
                    "Login",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 20),

                  // 🔹 EMAIL
                TextField(
                          controller: username,
                          decoration: InputDecoration(labelText: "Username"),
                          ),

                  // 🔹 PASSWORD
                  TextField(
                    controller: password,
                    obscureText: true,
                    decoration: InputDecoration(labelText: "Password"),
                  ),

                  SizedBox(height: 20),

                  // 🔹 LOGIN BUTTON
                  ElevatedButton(
                    onPressed: login,
                    child: Text("Masuk"),
                  ),

                  SizedBox(height: 10),

                  // 🔥 TOMBOL REGISTER (INI YANG KAMU MAU)
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RegisterPage(),
                        ),
                      );
                    },
                    child: Text(
                      "Belum punya akun? Daftar",
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}