import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../utils/animated_slide_widget.dart';

class SecondFragment extends StatefulWidget {
  const SecondFragment({super.key});

  @override
  State<SecondFragment> createState() => _SecondFragmentState();
}

class _SecondFragmentState extends State<SecondFragment> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      padding: const EdgeInsets.all(70),
      child: Row(
        children: [
          // Lottie.asset("assets/about_me_lottie.json",
          Lottie.asset("assets/about_me_1_lottie.json",
              height: 300, fit: BoxFit.cover),
          Expanded(
            child: AnimatedSlideWidget(
              xAxisNegativeOffset: 0,
              yAxisDuration: const Duration(milliseconds: 2500),
              sizeDuration: const Duration(milliseconds: 800),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'ABOUT ME',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    'I am a passionate Flutter developer with expertise in creating beautiful and functional mobile applications. With years of experience in the field, I specialize in UI/UX design and cross-platform development.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 50),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _skillCard('Flutter'),
                      const SizedBox(width: 20),
                      _skillCard('Dart'),
                      const SizedBox(width: 20),
                      _skillCard('UI/UX'),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _skillCard(String skill) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xfffaad1a),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        skill,
        style: const TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
    );
  }
}
