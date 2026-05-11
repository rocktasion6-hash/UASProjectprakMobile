import 'package:flutter/material.dart';

import '../home/home_page.dart';
import 'register_page.dart';

import '../../services/auth_service.dart';

class LoginPage extends StatefulWidget {

  @override
  _LoginPageState createState() =>
      _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final TextEditingController etEmail =
      TextEditingController();

  final TextEditingController etPassword =
      TextEditingController();

  final AuthService auth = AuthService();

  // 🔷 HANDLE LOGIN
  void handleLogin() async {

    String email = etEmail.text.trim();

    String password = etPassword.text.trim();

    // 🔷 Validasi
    if (email.isEmpty ||
        password.isEmpty) {

      showMessage(
          "Email dan password wajib diisi");

      return;
    }

    var result =
        await auth.login(
            email, password);

    showMessage(result["message"]);

    // 🔷 Jika Login Berhasil
    if (result["success"]) {

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(
          builder: (context) =>
              HomePage(),
        ),
      );
    }
  }

  // 🔷 SnackBar
  void showMessage(String msg) {

    ScaffoldMessenger.of(context)
        .showSnackBar(

      SnackBar(
        content: Text(msg),
      ),
    );
  }

  @override
  void dispose() {

    etEmail.dispose();
    etPassword.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.white,

      body: Padding(

        padding: EdgeInsets.all(24),

        child: Center(

          child: SingleChildScrollView(

            child: Column(

              children: [

                // 🔷 TITLE
                Text(

                  "Selamat Datang",

                  style: TextStyle(
                    fontSize: 28,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                SizedBox(height: 40),

                // 🔷 EMAIL
                TextField(

                  controller: etEmail,

                  decoration:
                      InputDecoration(

                    labelText: "Email",

                    border:
                        OutlineInputBorder(),
                  ),
                ),

                SizedBox(height: 16),

                // 🔷 PASSWORD
                TextField(

                  controller: etPassword,

                  obscureText: true,

                  decoration:
                      InputDecoration(

                    labelText:
                        "Password",

                    border:
                        OutlineInputBorder(),
                  ),
                ),

                SizedBox(height: 24),

                // 🔷 BUTTON LOGIN
                SizedBox(

                  width: double.infinity,

                  child: ElevatedButton(

                    onPressed: handleLogin,

                    style:
                        ElevatedButton .styleFrom(

                      backgroundColor:
                          Colors.black,
                    ),

                    child: Text("Login"),
                  ),
                ),

                SizedBox(height: 16),

                // 🔷 REGISTER
                GestureDetector(

                  onTap: () {

                    Navigator.push(

                      context,

                      MaterialPageRoute(
                        builder:
                            (context) =>
                                RegisterPage(),
                      ),
                    );
                  },

                  child: Text(

                    "Belum punya akun? Register",

                    style: TextStyle(
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}