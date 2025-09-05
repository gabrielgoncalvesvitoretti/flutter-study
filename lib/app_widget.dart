import 'package:flutter/material.dart';
import 'package:flutter_sandbox/container.dart';
import 'package:flutter_sandbox/home_view.dart';
import 'package:flutter_sandbox/study/profile_view.dart';

// import 'package:flutter_sandbox/container.dart';
// import 'package:flutter_sandbox/home_view.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: '',
      debugShowCheckedModeBanner: false,
      home: HomeView(),
    );
  }
}
