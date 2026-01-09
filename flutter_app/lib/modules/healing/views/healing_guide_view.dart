import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/healing_controller.dart';

class HealingGuideView extends GetView<HealingController> {
  const HealingGuideView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('치유 가이드')),
      body: const Center(child: Text('치유 가이드 콘텐츠')),
    );
  }
}
