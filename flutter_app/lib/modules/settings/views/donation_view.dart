import 'package:flutter/material.dart';

class DonationView extends StatelessWidget {
  const DonationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('후원하기')),
      body: const Center(child: Text('후원 페이지')),
    );
  }
}
