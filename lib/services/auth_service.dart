import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {

  final supabase = Supabase.instance.client;

  // 🔷 LOGIN
  Future<Map<String, dynamic>> login(
      String email,
      String password) async {

    try {

      await supabase.auth.signInWithPassword(

        email: email,
        password: password,
        
      );

      return {
        "success": true,
        "message": "Login berhasil",
      };

    } catch (e) {

      return {
        "success": false,
        "message": e.toString(),
      };
    }
  }

  // 🔷 REGISTER
  Future<Map<String, dynamic>> register(
      String email,
      String password) async {

    try {

      await supabase.auth.signUp(

        email: email,
        password: password,
      );

      return {
        "success": true,
        "message": "Register berhasil",
      };

    } catch (e) {

      return {
        "success": false,
        "message": e.toString(),
      };
    }
  }

  // 🔷 LOGOUT
  Future<void> logout() async {

    await supabase.auth.signOut();
  }

  // 🔷 CEK USER LOGIN
  User? getCurrentUser() {

    return supabase.auth.currentUser;
  }
}