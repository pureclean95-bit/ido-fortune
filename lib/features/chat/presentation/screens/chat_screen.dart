import 'package:flutter/material.dart';
class ChatScreen extends StatelessWidget {
  final String sessionId;
  const ChatScreen({super.key, required this.sessionId});
  @override
  Widget build(BuildContext context) => const Scaffold(
    body: Center(child: Text('채팅 화면 — 7단계 구현 예정')));
}
