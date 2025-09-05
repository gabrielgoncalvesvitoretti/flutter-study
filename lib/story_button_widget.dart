import 'package:flutter/material.dart';
import 'package:gradient_borders/gradient_borders.dart';

class StoryButtonWidget extends StatelessWidget {
  const StoryButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      margin: const EdgeInsets.symmetric(
        horizontal: 4,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: const GradientBoxBorder(
          gradient: LinearGradient(
            transform: GradientRotation(2),
            begin: Alignment.bottomLeft,
            end: Alignment.centerRight,
            colors: [
              Color(0xFFf58529),
              Color(0xffdd2a7b),
              Color(0xff8134af),
              Color(0xff515bd4),
              Color(0xfffeda75)
            ],
          ),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(15),
          border: const GradientBoxBorder(
            width: 2,
            gradient: LinearGradient(
              colors: [
                Color(0xFFf58529),
                Color(0xffdd2a7b),
                Color(0xff8134af),
                Color(0xff515bd4),
                Color(0xfffeda75)
              ],
            ),
          ),
          image: const DecorationImage(
              image: NetworkImage(
                  'https://i.pinimg.com/originals/3d/d4/73/3dd473193e731fc956ea1dd7d80bb930.jpg'),
              fit: BoxFit.cover),
        ),
      ),
    );
  }
}
