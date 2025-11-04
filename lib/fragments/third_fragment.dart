import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ThirdFragment extends StatefulWidget {
  const ThirdFragment({super.key});

  @override
  State<ThirdFragment> createState() => _ThirdFragmentState();
}

class _ThirdFragmentState extends State<ThirdFragment> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      padding: const EdgeInsets.all(70),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'MY PROJECTS',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                const Text(
                  'Here are some of my recent projects that showcase my skills and experience in mobile app development.',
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
                    _projectCard('E-commerce App'),
                    const SizedBox(width: 30),
                    _projectCard('Weather App'),
                    const SizedBox(width: 30),
                    _projectCard('Social Media App'),
                  ],
                ),
              ],
            ),
          ),
          Lottie.asset("assets/mobile_app_carousel_lottie.json",
              height: 400, fit: BoxFit.cover),
        ],
      ),
    );
  }

  Widget _projectCard(String projectName) {
    return Container(
      width: 200,
      height: 150,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey, width: 2),
      ),
      child: Center(
        child: Text(
          projectName,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
