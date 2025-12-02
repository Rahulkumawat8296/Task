import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomeButtion extends StatelessWidget {
  final double height;
  final double width;
  final Widget child;

  const CustomeButtion({
    super.key,
    required this.height,
    required this.width,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.red,
      ),
      child: child,
    );
  }
}
