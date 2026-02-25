import 'package:flutter/material.dart';

class HorizontalPage extends StatefulWidget {
  const HorizontalPage({super.key});

  @override
  State<HorizontalPage> createState() => _HorizontalPageState();
}

class _HorizontalPageState extends State<HorizontalPage> {
  double _left = 120;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Horizontal Drag Page")),
      body: Stack(
        children: [
          const Center(
            child: Text(
              "Kutuyu sadece sağ/sol sürükle",
              style: TextStyle(fontSize: 18),
            ),
          ),
          Positioned(
            left: _left,
            top: 220,
            child: GestureDetector(
              onHorizontalDragUpdate: (details) {
                setState(() {
                  _left += details.delta.dx;
                });
              },
              child: Container(width: 90, height: 90, color: Colors.orange),
            ),
          ),
        ],
      ),
    );
  }
}
