import 'package:flutter/material.dart';

import 'app_buttons.dart';
import 'app_colors.dart';
import 'app_field.dart';
import 'app_logo.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  void _toHome(BuildContext context) =>
      Navigator.pushReplacementNamed(context, '/home');

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(children: [
              const SizedBox(height: 40),
              const AppLogo(size: 80),
              const SizedBox(height: 16),
              const Text('To Do List',
                  style: TextStyle(
                      fontSize: 30, fontWeight: FontWeight.w800, color: C.text)),
              const SizedBox(height: 6),
              const Text('Welcome back!', style: TextStyle(color: C.grey)),
              const SizedBox(height: 32),
              const AppField('Email', Icons.mail_outline),
              const AppField('Password', Icons.lock_outline, obscure: true),
              const SizedBox(height: 6),
              PrimaryButton('Login', () => _toHome(context)),
              const SizedBox(height: 16),
              Row(children: const [
                Expanded(child: Divider()),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Text('or', style: TextStyle(color: C.grey)),
                ),
                Expanded(child: Divider()),
              ]),
              const SizedBox(height: 16),
              OutlineBtn(
                onTap: () => _toHome(context),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text('G ',
                          style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.w900,
                              fontSize: 18)),
                      Text('Login with Google'),
                    ]),
              ),
              const SizedBox(height: 24),
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/signup'),
                child: const Text.rich(TextSpan(
                  text: "Don't have an account? ",
                  style: TextStyle(color: C.text, fontSize: 13),
                  children: [
                    TextSpan(
                        text: 'Sign Up',
                        style: TextStyle(
                            color: C.primary, fontWeight: FontWeight.w600)),
                  ],
                )),
              ),
            ]),
          ),
        ),
      );
}