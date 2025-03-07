import 'package:flutter/material.dart';

class LikeIcon extends StatefulWidget {
  @override
  _LikeIconState createState() => _LikeIconState();
}

class _LikeIconState extends State<LikeIcon> {
  double _opacity = 1.0;

  @override
  void initState() {
    super.initState();
    _startFadeOut();
  }

  void _startFadeOut() {
    Future.delayed(const Duration(microseconds: 50), () {
      if (mounted) {
        setState(() {
          _opacity = 0.0; // Start fading out
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedOpacity(
        duration: const Duration(seconds: 1), // Smooth fade-out
        opacity: _opacity,
        child: const Icon(
          Icons.favorite,
          size: 100,
          color: Colors.red,
        ),
      ),
    );
  }
}
