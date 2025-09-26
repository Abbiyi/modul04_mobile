import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      title: 'Flexible',
      home: Scaffold(
        body: Column(
          children: [
            Flexible(fit: FlexFit.tight, flex: 12, child: playerView()),
            Expanded(
              flex: 2,
              child: bottomControlBar(Colors.black54, 350, 'Expanded'),
            ),
          ],
        ),
      ),
    );
  }

  Container playerView() {
    return Container(
      alignment: const Alignment(0.0, 0.0),
      child: const Text('Music Player'),
    );
  }

  Container bottomControlBar(Color color, double height, String text) {
    return Container(
      width: double.infinity,
      height: height,
      color: color,
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10),
      alignment: const Alignment(0.0, 0.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          controlButton('shuffle', 30, 1),
          controlButton('skip_previous', 30, 1),
          controlButton('play_circle_fill', 70, 2),
          controlButton('skip_next', 30, 1),
          controlButton('repeat', 30, 1),
        ],
      ),
    );
  }

  Flexible controlButton(String type, double size, int flex) {
    IconData icon;
    switch (type) {
      case 'shuffle':
        icon = Icons.shuffle;
        break;
      case 'skip_previous':
        icon = Icons.skip_previous;
        break;
      case 'play_circle_fill':
        icon = Icons.play_circle_fill;
        break;
      case 'skip_next':
        icon = Icons.skip_next;
        break;
      case 'repeat':
        icon = Icons.repeat;
        break;
      default:
        icon = Icons.error;
    }
    return Flexible(
      flex: flex,
      child: Icon(icon, size: size, color: Colors.white),
    );
  }
}

class BlueThumbBox extends StatelessWidget {
  const BlueThumbBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 75,
      height: 75,
      decoration: BoxDecoration(
        color: Colors.blue,
        border: Border.all(color: Colors.black, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(Icons.thumb_up, color: Colors.white, size: 40),
    );
  }
}
