import 'package:flutter/material.dart';

class NoticeView extends StatelessWidget {
  const NoticeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('공지사항')),
      body: const Center(child: Text('공지사항이 없습니다')),
    );
  }
}
