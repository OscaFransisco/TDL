import 'dart:async';

import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_logo.dart';
import 'wave.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (mounted) Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Stack(children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: Stack(alignment: Alignment.bottomCenter, children: const [
              Wave(height: 200),
              Padding(
                padding: EdgeInsets.only(bottom: 40),
                child: CircularProgressIndicator(
                    color: C.primary, strokeWidth: 3),
              ),
            ]),
          ),
          Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: const [
              AppLogo(size: 100),
              SizedBox(height: 20),
              Text('To Do List',
                  style: TextStyle(
                      fontSize: 34, fontWeight: FontWeight.w800, color: C.text)),
              SizedBox(height: 6),
              Text('Plan. Organize. Get it done!',
                  style: TextStyle(color: C.grey, fontSize: 15)),
            ]),
          ),
        ]),
      );
}