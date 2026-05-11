import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'pages/splash/splash_page.dart';

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(

    url: 'https://zaydeogdnrritkvigreb.supabase.co',

    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InpheWRlb2dkbnJyaXRrdmlncmViIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzgxNDQ0MTUsImV4cCI6MjA5MzcyMDQxNX0.O0PL6A9rsnF1IzrORaibEAze0pF5oTgzjLZ2Ebwxzck',
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'DistroKu',

      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),

      home: SplashPage(),
    );
  }
}