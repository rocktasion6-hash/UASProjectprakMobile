import 'package:flutter/material.dart';
import 'dart:async';
import '../auth/login_page.dart'; // sesuaikan path kamu

class SplashPage extends StatefulWidget {
  @override
  _SplashPageState createState() => _SplashPageState();
} 

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // 🔷 Animasi fade (alpha)
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
  
    _controller.forward();

    // 🔷 Pindah halaman setelah 2 detik
    Timer(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: FadeTransition(
          opacity: _animation,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              ClipOval(
              child:Image.asset(
                "assets/images/logo.png",
                width: 150,
                height: 150,
                fit: BoxFit.cover,
              ),
            ),
              SizedBox(height: 16),

              Text(
                "DistroKu",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),

              Text(
                "Kelompok 4",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}