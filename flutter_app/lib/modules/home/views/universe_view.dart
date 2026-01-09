import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/palette.dart';
import '../controllers/home_controller.dart';

class UniverseView extends GetView<HomeController> {
  const UniverseView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: Palette.universeGradient),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.star, size: 100, color: Palette.starYellow),
              SizedBox(height: 20),
              Text(
                '우주',
                style: TextStyle(
                  fontSize: 32,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                '당신의 소중한 반려동물이\n별이 되어 빛나고 있습니다',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
