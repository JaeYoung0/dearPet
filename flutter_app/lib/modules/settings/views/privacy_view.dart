import 'package:flutter/material.dart';

class PrivacyView extends StatelessWidget {
  const PrivacyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('개인정보 처리방침')),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Text('개인정보 처리방침 내용...'),
      ),
    );
  }
}
