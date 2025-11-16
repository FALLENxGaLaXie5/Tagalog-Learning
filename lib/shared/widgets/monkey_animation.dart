import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class MonkeyAnimation extends StatelessWidget {
  const MonkeyAnimation({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Lottie.asset(
        'lib/assets/animations/monkey.json',
        width: 200,
        height: 200,
        fit: BoxFit.contain,
      ),
    );
  }
}