import 'package:flutter/material.dart';

import 'app_buttons.dart';
import 'app_colors.dart';
import 'app_field.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(children: [
            const Text('Create Account',
                style: TextStyle(
                    fontSize: 26, fontWeight: FontWeight.w800, color: C.text)),
            const SizedBox(height: 6),
            const Text("Let's get started!"),
            const SizedBox(height: 28),
            const AppField('Full Name', Icons.person_outline),
            const AppField('Email', Icons.mail_outline),
            const AppField('Password', Icons.lock_outline, obscure: true),
            const AppField('Confirm Password', Icons.lock_outline,
                obscure: true),
            const SizedBox(height: 6),
            PrimaryButton('Sign Up',
                () => Navigator.pushReplacementNamed(context, '/home')),
            const SizedBox(height: 24),
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Text.rich(TextSpan(
                text: 'Already have an account? ',
                style: TextStyle(fontSize: 13, color: C.text),
                children: [
                  TextSpan(
                      text: 'Login',
                      style: TextStyle(
                          color: C.primary, fontWeight: FontWeight.w600)),
                ],
              )),
            ),
          ]),
        ),
      );
}