import 'package:flutter/material.dart';

class WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size s) {
    final p = Path()..moveTo(0, s.height * .45);
    p.quadraticBezierTo(
        s.width * .3, s.height * .1, s.width * .6, s.height * .45);
    p.quadraticBezierTo(
        s.width * .85, s.height * .7, s.width, s.height * .35);
    p.lineTo(s.width, s.height);
    p.lineTo(0, s.height);
    p.close();
    return p;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class Wave extends StatelessWidget {
  final double height;
  const Wave({super.key, this.height = 140});

  @override
  Widget build(BuildContext context) => ClipPath(
        clipper: WaveClipper(),
        child: Container(height: height, color: const Color(0xFFCFC6F7)),
      );
}