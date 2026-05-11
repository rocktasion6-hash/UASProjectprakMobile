import 'package:flutter/material.dart';
import 'home_fragment.dart';
import 'produk_fragment.dart';
import 'akun_fragment.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomeFragment(),
    ProdukFragment(),
    AkunPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // 🔷 HEADER (menggantikan LinearLayout atas di XML)
      appBar: AppBar(
        backgroundColor: Color(0xFF241C1C),
        title: Row(
          children: [
            Image.asset(
              "assets/images/logo.png",
              width: 40,
              height: 40,
            ),
            SizedBox(width: 10),
            Text(
              "DistroKu",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),

      // 🔷 BODY (pengganti FrameLayout / container fragment)
      body: _pages[_selectedIndex],

      // 🔷 BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: "Produk",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Akun",
          ),
        ],
      ),
    );
  }
}