import 'dart:math';
import 'package:flutter/material.dart';
import '../utils/image_loader.dart';

class BubbleData {
  late double x;
  late double y;
  late double size;
  late double speed;
  late Color color;
  late double opacity;
  late AnimationController controller;
  late Animation<double> animation;
  late String itemIcon;
  late String itemName;

  BubbleData({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.color,
    required this.opacity,
    required TickerProvider vsync,
  }) {
    controller = AnimationController(
      duration: Duration(milliseconds: (3000 + Random().nextInt(2000))),
      vsync: vsync,
    );
    animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeInOut),
    );
    controller.repeat();

    // Assign random item type and corresponding icon
    _assignRandomItem();
  }

  void _assignRandomItem() {
    final random = Random();
    final iconData = ImageLoader.getRandomIconData();
    itemIcon = iconData['path']!;
    itemName = iconData['name']!;
  }

  void dispose() => controller.dispose();
}
