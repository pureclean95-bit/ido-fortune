import 'package:flutter/material.dart';
class NoticeScreen extends StatelessWidget {
  final String nextRoute;
  const NoticeScreen({super.key, required this.nextRoute});
  @override
  Widget build(BuildContext context) => const Scaffold(
    body: Center(child: Text('주의사항 안내 — 온보딩 단계 구현 예정')));
}
