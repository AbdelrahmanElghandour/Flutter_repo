import 'package:flutter/material.dart';
import 'package:tunes_app/models/BarData.dart';

class TuneBar extends StatelessWidget {
  const TuneBar({super.key, required this.color, required this.data});
  final Color color;
  final BarData
  data; // BarData is a class that has the sound source and method to play the sound
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        data.playSound();
      },
      child: Container(
        height: 100,
        color: color,
        child: Row(mainAxisSize: MainAxisSize.max, children: [
        ],),
      ),
    );
  }
}
