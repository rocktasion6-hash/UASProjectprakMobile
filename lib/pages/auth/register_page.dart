import 'package:flutter/material.dart';

import '../../services/auth_service.dart';

class RegisterPage extends StatefulWidget {

  @override
  _RegisterPageState createState() =>
      _RegisterPageState();
}

class _RegisterPageState
    extends State<RegisterPage> {

  final TextEditingController etEmail =
      TextEditingController();

  final TextEditingController etPassword =
      TextEditingController();

  final AuthService auth = AuthService();

  // 🔷 HANDLE REGISTER
  void handleRegister() async {

    String email =
        etEmail.text.trim();

    String password =
        etPassword.text.trim();

    // 🔷 Validasi
    if (email.isEmpty ||
        password.isEmpty) {

      showMessage(
          "Email dan password wajib diisi");

      return;
    }

    var result =
        await auth.register(
            email, password);

    showMessage(result["message"]);

    // 🔷 Jika Register Berhasil
    if (result["success"]) {

      Navigator.pop(context);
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

                  "Buat Akun Baru",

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

                  controller:
                      etPassword,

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

                // 🔷 BUTTON REGISTER
                SizedBox(

                  width: double.infinity,

                  child: ElevatedButton(

                    onPressed:
                        handleRegister,

                    style:
                        ElevatedButton
                            .styleFrom(

                      backgroundColor:
                          Colors.black,
                    ),

                    child:
                        Text("Register"),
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