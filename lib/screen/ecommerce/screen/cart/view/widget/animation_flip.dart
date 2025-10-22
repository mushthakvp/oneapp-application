// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:vivera/screen/ecommerce/const/app_colors.dart';

// class AnimatedFlipCounter extends StatefulWidget {
//   final double value;
//   final Duration duration;
//   final Curve curve;
//   final TextStyle? textStyle;

//   const AnimatedFlipCounter({
//     super.key,
//     required this.value,
//     this.duration = const Duration(milliseconds: 300),
//     this.curve = Curves.linear,
//     this.textStyle,
//   });

//   @override
//   _AnimatedFlipCounterState createState() => _AnimatedFlipCounterState();
// }

// class _AnimatedFlipCounterState extends State<AnimatedFlipCounter>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _animation;
//   late double _previousValue;

//   @override
//   void initState() {
//     super.initState();
//     _previousValue = widget.value;
//     _controller = AnimationController(
//       duration: const Duration(seconds: 2),
//       vsync: this,
//     );
//     _animation = _controller.drive(
//       Tween<double>(
//         begin: _previousValue,
//         end: widget.value,
//       ),
//     );
//   }

//   @override
//   void didUpdateWidget(AnimatedFlipCounter oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (oldWidget.value != widget.value) {
//       _previousValue = oldWidget.value;
//       _animation = Tween<double>(
//         begin: _previousValue,
//         end: widget.value,
//       ).animate(CurvedAnimation(
//         parent: _controller,
//         curve: widget.curve,
//       ));
//       _controller.forward(from: 0);
//     }
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: _animation,
//       builder: (BuildContext context, Widget? child) {
//         return Text(
//           '${_animation.value.toInt()}',
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//             fontFamily: GoogleFonts.urbanist().fontFamily,
//             color: AppColor.black,
//           ),
//           textAlign: TextAlign.center,
//         );
//       },
//     );
//   }
// }
