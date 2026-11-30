import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppLogo extends StatelessWidget {
  final double size;
  const AppLogo({super.key, this.size = 90});

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: C.primary,
          borderRadius: BorderRadius.circular(size * .28),
        ),
        child: Icon(Icons.check_rounded, color: Colors.white, size: size * .65),
      );
}