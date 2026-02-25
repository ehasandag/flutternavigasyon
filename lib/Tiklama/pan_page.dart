import 'package:flutter/material.dart';

class PanPage extends StatefulWidget {
  const PanPage({super.key});

  @override
  State<PanPage> createState() => _PanPageState();
}

class _PanPageState extends State<PanPage> {
  double _x = 120;
  double _y = 200;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pan Page")),
      body: Stack(
        children: [
          const Center(
            child: Text(
              "Kırmızı kutuyu sürükle",
              style: TextStyle(fontSize: 18),
            ),
          ),
          Positioned(
            left: _x,
            top: _y,
            child: GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  _x += details.delta.dx;
                  _y += details.delta.dy;
                });
              },
              child: Container(width: 90, height: 90, color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
