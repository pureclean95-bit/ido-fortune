import 'package:flutter/material.dart';
class LoginScreen extends StatelessWidget {
  final String? redirectPath;
  const LoginScreen({super.key, this.redirectPath});
  @override
  Widget build(BuildContext context) => const Scaffold(
    body: Center(child: Text('로그인 화면 — 3단계 구현 예정')));
}
