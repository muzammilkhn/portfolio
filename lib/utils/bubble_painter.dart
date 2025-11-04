import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import '../models/bubble_data.dart';

class BubblePainter extends CustomPainter {
  final List<BubbleData> bubbles;
  final double animationValue;
  final Map<String, ui.Image> imageCache;

  BubblePainter(this.bubbles, this.animationValue, this.imageCache);

  @override
  void paint(Canvas canvas, Size size) {
    for (var bubble in bubbles) {
      final paint = Paint()
        ..color = bubble.color
        ..style = PaintingStyle.fill;

      // Calculate bubble position with floating animation
      final currentY = (bubble.y * size.height +
              sin(animationValue * 2 * pi + bubble.x * 10) * 20) %
          (size.height + bubble.size);

      final currentX = (bubble.x * size.width +
              cos(animationValue * 2 * pi + bubble.y * 10) * 15) %
          (size.width + bubble.size);

      final bubbleCenter = Offset(currentX, currentY);

      // Draw bubble with glow effect
      final glowPaint = Paint()
        ..color = bubble.color.withOpacity(bubble.opacity * 0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

      // Draw glow
      canvas.drawCircle(
        bubbleCenter,
        bubble.size + 5,
        glowPaint,
      );

      // Draw main bubble
      canvas.drawCircle(
        bubbleCenter,
        bubble.size,
        paint,
      );

      // Draw the image asset in the center of the bubble
      _drawImage(canvas, bubble.itemIcon, bubbleCenter, bubble.size);
    }
  }

  void _drawImage(
      Canvas canvas, String imagePath, Offset center, double bubbleSize) {
    final image = imageCache[imagePath];
    if (image == null) return;

    // Save the current canvas state
    canvas.save();

    // Create a circular clipping path for the image
    final clipRadius = bubbleSize *
        0.4; // Slightly smaller than half bubble size for better fit
    final clipPath = Path()
      ..addOval(Rect.fromCircle(center: center, radius: clipRadius));
    canvas.clipPath(clipPath);

    // Calculate the maximum size the image can be within the bubble (with some padding)
    final maxImageSize =
        bubbleSize * 0.7; // Reduced from 0.8 to provide better padding

    // Calculate aspect ratio of the original image
    final imageWidth = image.width.toDouble();
    final imageHeight = image.height.toDouble();
    final aspectRatio = imageWidth / imageHeight;

    // Calculate fitted dimensions maintaining aspect ratio
    double fitWidth, fitHeight;
    if (aspectRatio > 1) {
      // Landscape image
      fitWidth = maxImageSize;
      fitHeight = maxImageSize / aspectRatio;
    } else {
      // Portrait or square image
      fitHeight = maxImageSize;
      fitWidth = maxImageSize * aspectRatio;
    }

    // Ensure the image doesn't exceed the bubble boundaries
    if (fitWidth > maxImageSize) {
      fitWidth = maxImageSize;
      fitHeight = maxImageSize / aspectRatio;
    }
    if (fitHeight > maxImageSize) {
      fitHeight = maxImageSize;
      fitWidth = maxImageSize * aspectRatio;
    }

    // Create a rect for the image centered in the bubble with proper aspect ratio
    final imageRect = Rect.fromCenter(
      center: center,
      width: fitWidth,
      height: fitHeight,
    );

    // Create source rect (full image)
    final srcRect = Rect.fromLTWH(0, 0, imageWidth, imageHeight);

    // Create paint with better transparency and filtering for crisp images
    final imagePaint = Paint()
      ..colorFilter = ColorFilter.mode(
        Colors.white
            .withOpacity(0.95), // Increased opacity for better visibility
        BlendMode.modulate,
      )
      ..filterQuality = FilterQuality.high
      ..isAntiAlias = true;

    // Draw subtle shadow with proper aspect ratio
    final shadowOffset =
        bubbleSize * 0.02; // Dynamic shadow offset based on bubble size
    final shadowRect = Rect.fromCenter(
      center: Offset(center.dx + shadowOffset, center.dy + shadowOffset),
      width: fitWidth,
      height: fitHeight,
    );

    final shadowPaint = Paint()
      ..colorFilter = ColorFilter.mode(
        Colors.black.withOpacity(0.2), // Reduced shadow opacity
        BlendMode.modulate,
      )
      ..filterQuality = FilterQuality.high
      ..isAntiAlias = true;

    // Only draw shadow if the bubble is large enough
    if (bubbleSize > 30) {
      canvas.drawImageRect(image, srcRect, shadowRect, shadowPaint);
    }

    // Draw the main image with proper fitting
    canvas.drawImageRect(image, srcRect, imageRect, imagePaint);

    // Restore the canvas state (removes clipping)
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
