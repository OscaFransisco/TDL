import 'package:flutter/material.dart';

import 'app_buttons.dart';
import 'app_colors.dart';
import 'wave.dart';

class DonePage extends StatelessWidget {
  const DonePage({super.key});

  Widget _confetti(double l, double t, Color c, double a) => Positioned(
        left: l,
        top: t,
        child: Transform.rotate(
          angle: a,
          child: Container(
            width: 8,
            height: 14,
            decoration: BoxDecoration(
                color: c, borderRadius: BorderRadius.circular(3)),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Stack(children: [
          const Align(
              alignment: Alignment.bottomCenter, child: Wave(height: 120)),
          SafeArea(
            child: Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                SizedBox(
                  width: 260,
                  height: 190,
                  child: Stack(alignment: Alignment.center, children: [
                    _confetti(30, 20, Colors.orange, .5),
                    _confetti(210, 10, Colors.blue, 1),
                    _confetti(60, 120, Colors.green, 2),
                    _confetti(220, 120, Colors.red, .8),
                    _confetti(20, 80, Colors.indigo, 1.2),
                    _confetti(240, 70, Colors.amber, .3),
                    Container(
                      width: 110,
                      height: 110,
                      decoration: const BoxDecoration(
                          color: C.green, shape: BoxShape.circle),
                      child: const Icon(Icons.check_rounded,
                          color: Colors.white, size: 70),
                    ),
                  ]),
                ),
                const SizedBox(height: 10),
                const Text('Task Completed!',
                    style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: C.text)),
                const SizedBox(height: 8),
                const Text('Great job! Keep going!',
                    style: TextStyle(color: C.grey)),
                const SizedBox(height: 36),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: PrimaryButton(
                    'Back to Home',
                    () => Navigator.pushNamedAndRemoveUntil(
                        context, '/home', (_) => false),
                  ),
                ),
              ]),
            ),
          ),
        ]),
      );
}