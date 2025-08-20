import 'package:flutter/material.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 간단한 스플래시 → 로그인으로 전환
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 900), () {
        if (context.mounted) {
          Navigator.pushReplacementNamed(context, '/login');
        }
      });
    });

    return const Scaffold(
      body: SafeArea(
        child: Center(
          child: Text(
            'ZERO\nWAITING',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 44,
              height: .95,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
        ),
      ),
    );
  }
}
