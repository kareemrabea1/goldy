import 'package:flutter/material.dart';

class CustomBotton extends StatelessWidget {
  const CustomBotton({
    super.key,
    required this.text,
    this.onTap,
    this.color,
    this.radius,
  });
  final String text;
  final Function()? onTap;
  final Color? color;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Center(
        child: Container(
          width: MediaQuery.of(context).size.width / 2,
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(radius ?? 20),
          ),
          child: Center(
            child: Text(text, style: TextStyle(color: Colors.black)),
          ),
        ),
      ),
    );
  }
}
