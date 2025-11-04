import 'package:flutter/material.dart';

class AnimatedSlideWidget extends StatefulWidget {
  final Widget child;
  final Duration yAxisDuration, sizeDuration;
  final double xAxisNegativeOffset;
  
  const AnimatedSlideWidget({
    super.key,
    required this.child,
    required this.yAxisDuration,
    required this.sizeDuration,
    required this.xAxisNegativeOffset,
  });

  @override
  State<AnimatedSlideWidget> createState() => _AnimatedSlideWidgetState();
}

class _AnimatedSlideWidgetState extends State<AnimatedSlideWidget>
    with TickerProviderStateMixin {
  late AnimationController _moveController;
  late AnimationController _sizeController;

  late Animation<double> _offsetYAnimation;
  late Animation<double> _opacityAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _offsetXAnimation;

  @override
  void initState() {
    super.initState();

    _moveController =
        AnimationController(vsync: this, duration: widget.yAxisDuration);

    _sizeController =
        AnimationController(vsync: this, duration: widget.sizeDuration);

    // Slide up from bottom
    _offsetYAnimation = Tween<double>(begin: 200, end: 0).animate(
      CurvedAnimation(parent: _moveController, curve: Curves.easeOut),
    );

    // Fade in
    _opacityAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _moveController, curve: Curves.easeIn),
    );

    // Shrink size (scale) after Y slide completes
    _scaleAnimation = Tween<double>(begin: 1.1, end: 1.0).animate(
      CurvedAnimation(parent: _sizeController, curve: Curves.easeInOut),
    );

    // Move left while shrinking
    _offsetXAnimation =
        Tween<double>(begin: 0, end: widget.xAxisNegativeOffset).animate(
      CurvedAnimation(parent: _sizeController, curve: Curves.easeInOut),
    );

    // Delay and start Y animation
    Future.delayed(widget.yAxisDuration, () => _moveController.forward());

    // After Y completes, start scale + X movement
    _moveController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(widget.sizeDuration, () => _sizeController.forward());
      }
    });
  }

  @override
  void dispose() {
    _moveController.dispose();
    _sizeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_moveController, _sizeController]),
      builder: (context, child) {
        return Opacity(
          opacity: _opacityAnimation.value,
          child: Transform.translate(
            offset: Offset(_offsetXAnimation.value, _offsetYAnimation.value),
            child: Transform.scale(scale: _scaleAnimation.value, child: child),
          ),
        );
      },
      child: widget.child,
    );
  }
}
