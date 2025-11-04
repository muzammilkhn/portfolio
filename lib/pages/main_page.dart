import 'package:flutter/material.dart';
import '../fragments/first_fragment.dart';
import '../fragments/second_fragment.dart';
import '../fragments/third_fragment.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> with TickerProviderStateMixin {
  late ScrollController _scrollController;
  late AnimationController _backgroundColorController;
  late Animation<Color?> _backgroundColorAnimation;

  final Color _firstSectionColor = const Color(0xff344c36);
  final Color _secondSectionColor = Colors.grey;
  final Color _thirdSectionColor = const Color(0xff0c3461);

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _backgroundColorController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _backgroundColorAnimation = ColorTween(
      begin: _firstSectionColor,
      end: _secondSectionColor,
    ).animate(CurvedAnimation(
      parent: _backgroundColorController,
      curve: Curves.easeInOut,
    ));

    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final scrollPosition = _scrollController.offset;
    final screenHeight = MediaQuery.of(context).size.height;

    if (scrollPosition < screenHeight) {
      final progress = (scrollPosition / screenHeight).clamp(0.0, 1.0);
      _backgroundColorController.value = progress;

      _backgroundColorAnimation = ColorTween(
        begin: _firstSectionColor,
        end: _secondSectionColor,
      ).animate(CurvedAnimation(
        parent: _backgroundColorController,
        curve: Curves.easeInOut,
      ));
    } else if (scrollPosition < screenHeight * 2) {
      final progress =
          ((scrollPosition - screenHeight) / screenHeight).clamp(0.0, 1.0);
      _backgroundColorController.value = progress;

      _backgroundColorAnimation = ColorTween(
        begin: _secondSectionColor,
        end: _thirdSectionColor,
      ).animate(CurvedAnimation(
        parent: _backgroundColorController,
        curve: Curves.easeInOut,
      ));
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _backgroundColorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _backgroundColorAnimation,
      builder: (context, child) {
        return Scaffold(
          backgroundColor:
              _backgroundColorAnimation.value ?? _firstSectionColor,
          body: SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                _tabbar(),
                SizedBox(
                    height: MediaQuery.of(context).size.height,
                    child: const FirstFragment()),
                SizedBox(
                    height: MediaQuery.of(context).size.height,
                    child: const SecondFragment()),
                SizedBox(
                    height: MediaQuery.of(context).size.height,
                    child: const ThirdFragment()),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _tabbar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      decoration: BoxDecoration(
          color: const Color(0xff526754),
          borderRadius: BorderRadius.circular(10)),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        const Text(
          "PORTFOLIO",
          style: TextStyle(
              color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold),
        ),
        const Row(
          children: [
            Text("Home",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w400)),
            SizedBox(width: 50),
            Text("My Work",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w400)),
            SizedBox(width: 50),
            Text("Case Study",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w400)),
            SizedBox(width: 50),
            Text("Live Site",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w400)),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 15),
          decoration: BoxDecoration(
              color: const Color(0xfffaad1a),
              borderRadius: BorderRadius.circular(5)),
          child: const Row(children: [
            Text("Let's Talk",
                style: TextStyle(
                    color: Color(0xff344c36),
                    fontSize: 14,
                    fontWeight: FontWeight.w600)),
            Icon(
              Icons.arrow_forward_rounded,
              color: Color(0xff344c36),
            )
          ]),
        )
      ]),
    );
  }
}
