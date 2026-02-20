import 'package:flutter/material.dart';
import 'package:tunes_app/components/TuneBar.dart';
import 'package:tunes_app/models/BarData.dart';

// ignore: non_constant_identifier_names
List<TuneBar> TuneBars = const [
  TuneBar(color: Colors.red, data: BarData("sounds/note1.wav")),
  TuneBar(color: Colors.orange, data: BarData("sounds/note2.wav")),
  TuneBar(color: Colors.yellow, data: BarData("sounds/note3.wav")),
  TuneBar(color: Colors.green, data: BarData("sounds/note4.wav")),
  TuneBar(color: Colors.lightGreen, data: BarData("sounds/note5.wav")),
  TuneBar(color: Colors.lightBlue, data: BarData("sounds/note6.wav")),
  TuneBar(color: Colors.purple, data: BarData("sounds/note7.wav")),
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Tunes App"),
          centerTitle: true,
          backgroundColor: Colors.blueGrey,
        ),
        body: Column(
          // Every child is wrapped inside expanded so that they fit the screen without having to scroll down
          children: [
            Expanded(child: TuneBars[0]),
            Expanded(child: TuneBars[1]),
            Expanded(child: TuneBars[2]),
            Expanded(child: TuneBars[3]),
            Expanded(child: TuneBars[4]),
            Expanded(child: TuneBars[5]),
            Expanded(child: TuneBars[6]),
          ],
        ),
      ),
    );
  }
}
