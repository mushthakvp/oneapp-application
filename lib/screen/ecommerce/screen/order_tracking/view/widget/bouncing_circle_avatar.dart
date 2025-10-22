// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class BouncingCircleAvatar extends StatefulWidget {
  const BouncingCircleAvatar({
    super.key,
    required this.bgColor,
    required this.icon,
  });

  final Color bgColor;
  final Widget icon;

  @override
  State<BouncingCircleAvatar> createState() => _BouncingCircleAvatarState();
}

class _BouncingCircleAvatarState extends State<BouncingCircleAvatar> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.9, end: 1.1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: CircleAvatar(
        radius: 35,
        backgroundColor: widget.bgColor.withOpacity(.1),
        child: CircleAvatar(
          radius: 25,
          backgroundColor: widget.bgColor,
          child: Center(child: widget.icon),
        ),
      ),
    );
  }
}
