import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../models/bubble_data.dart';
import '../utils/animated_slide_widget.dart';
import '../utils/bubble_painter.dart';
import '../utils/image_loader.dart';

class FirstFragment extends StatefulWidget {
  const FirstFragment({super.key});

  @override
  State<FirstFragment> createState() => _FirstFragmentState();
}

class _FirstFragmentState extends State<FirstFragment>
    with TickerProviderStateMixin {
  late AnimationController _bubbleController;
  late List<BubbleData> _bubbles;
  bool _imagesLoaded = false;
  String? _hoveredBubbleName;
  Offset? _tooltipPosition;

  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();

    _bubbleController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    );
    _preloadImagesAndInitializeBubbles();
  }

  Future<void> _preloadImagesAndInitializeBubbles() async {
    // Preload all images
    await ImageLoader.preloadImages(ImageLoader.availableImagePaths);

    // Initialize bubbles after images are loaded
    _initializeBubbles();
    _bubbleController.repeat();

    setState(() {
      _imagesLoaded = true;
    });

    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => _opacity = 1.0);
      }
    });
  }

  void _initializeBubbles() {
    _bubbles = [];
    final random = Random();

    for (int i = 0; i < 15; i++) {
      _bubbles.add(
        BubbleData(
          x: random.nextDouble(),
          y: random.nextDouble(),
          size: 20 + random.nextDouble() * 20,
          speed: 0.5 + random.nextDouble() * 1.5,
          color: [
            // Colors.white.withOpacity(0.1),
            // const Color(0xfffaad1a).withOpacity(0.2),
            // Colors.white.withOpacity(0.05),
            const Color(0xff526754).withOpacity(0.4),
          ][random.nextInt(1)],
          opacity: 0.1 + random.nextDouble() * 0.3,
          vsync: this,
        ),
      );
    }
  }

  void _onHover(PointerEvent event) {
    final RenderBox? renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final size = renderBox.size;
    final position = event.localPosition;

    String? newHoveredBubble;

    // Check which bubble is being hovered
    for (var bubble in _bubbles) {
      final currentY = (bubble.y * size.height +
              sin(_bubbleController.value * 2 * pi + bubble.x * 10) * 20) %
          (size.height + bubble.size);

      final currentX = (bubble.x * size.width +
              cos(_bubbleController.value * 2 * pi + bubble.y * 10) * 15) %
          (size.width + bubble.size);

      final bubbleCenter = Offset(currentX, currentY);
      final distance = (position - bubbleCenter).distance;

      if (distance <= bubble.size) {
        newHoveredBubble = bubble.itemName;
        break;
      }
    }

    // Only update state if something changed
    if (newHoveredBubble != _hoveredBubbleName) {
      setState(() {
        _hoveredBubbleName = newHoveredBubble;
        _tooltipPosition = newHoveredBubble != null ? position : null;
      });
    } else if (newHoveredBubble != null && _tooltipPosition != position) {
      // Update tooltip position if hovering same bubble but position changed
      setState(() {
        _tooltipPosition = position;
      });
    }
  }

  void _onHoverExit() {
    setState(() {
      _hoveredBubbleName = null;
      _tooltipPosition = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          _buildFloatingBubbles(),
          Container(child: leftContent()),
          Align(alignment: Alignment.centerRight, child: imageContent())
        ],
      ),
    );
  }

  Widget leftContent() {
    return Padding(
      padding: const EdgeInsets.only(left: 70, top: 200),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AnimatedSlideWidget(
            xAxisNegativeOffset: -495,
            yAxisDuration: const Duration(milliseconds: 500),
            sizeDuration: const Duration(milliseconds: 900),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFFFB72B),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                'WELCOME TO PORTFOLIO',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
          const SizedBox(height: 0),
          AnimatedSlideWidget(
            xAxisNegativeOffset: -430,
            yAxisDuration: const Duration(milliseconds: 700),
            sizeDuration: const Duration(milliseconds: 800),
            child: const Text(
              'WELCOME TO',
              style: TextStyle(
                color: Colors.white,
                fontSize: 50,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
          ),
          const SizedBox(height: 0),
          AnimatedSlideWidget(
            xAxisNegativeOffset: -410,
            yAxisDuration: const Duration(milliseconds: 800),
            sizeDuration: const Duration(milliseconds: 700),
            child: const Text(
              'MY PORTFOLIO',
              style: TextStyle(
                color: Colors.white,
                fontSize: 50,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
          ),
          const SizedBox(height: 0),
          AnimatedSlideWidget(
            xAxisNegativeOffset: -380,
            yAxisDuration: const Duration(milliseconds: 900),
            sizeDuration: const Duration(milliseconds: 500),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'I AM ',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFB72B),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    ' MUZAMMIL ',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 50,
                      height: 1.1,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget imageContent() {
    return Align(
      alignment: Alignment.topRight,
      child: Padding(
        padding: EdgeInsets.only(top: 100),
        child: Lottie.asset(
          "assets/profile_avatar_lottie.json",
          height: 400,
          fit: BoxFit.fill,
        ),
      ),
    );
  }

  Widget _buildFloatingBubbles() {
    if (!_imagesLoaded) {
      return const SizedBox(); // Don't render bubbles until images are loaded
    }

    return Positioned.fill(
      child: MouseRegion(
        onHover: (event) => _onHover(event),
        onExit: (event) => _onHoverExit(),
        child: Stack(
          children: [
            AnimatedBuilder(
              animation: _bubbleController,
              builder: (context, child) {
                return CustomPaint(
                  painter: BubblePainter(
                    _bubbles,
                    _bubbleController.value,
                    ImageLoader.imageCache,
                  ),
                  size: Size.infinite,
                );
              },
            ),
            if (_hoveredBubbleName != null && _tooltipPosition != null)
              Positioned(
                left: (_tooltipPosition!.dx + 10)
                    .clamp(0.0, MediaQuery.of(context).size.width - 120),
                top: (_tooltipPosition!.dy - 35)
                    .clamp(10.0, MediaQuery.of(context).size.height - 50),
                child: AnimatedOpacity(
                  opacity: 1.0,
                  duration: const Duration(milliseconds: 200),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2C2C2C),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: const Color(0xFFFFB72B).withOpacity(0.3),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.4),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Text(
                      _hoveredBubbleName!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _bubbleController.dispose();
    for (var bubble in _bubbles) {
      bubble.dispose();
    }
    super.dispose();
  }
}
