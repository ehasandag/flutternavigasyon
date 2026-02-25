import 'package:flutter/material.dart';

class VerticalPage extends StatefulWidget {
  const VerticalPage({super.key});

  @override
  State<VerticalPage> createState() => _VerticalPageState();
}

class _VerticalPageState extends State<VerticalPage> {
  double _top = 200;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Vertical Drag Page")),
      body: Stack(
        children: [
          const Center(
            child: Text(
              "Kutuyu sadece yukarı/aşağı sürükle",
              style: TextStyle(fontSize: 18),
            ),
          ),
          Positioned(
            left: 140,
            top: _top,
            child: GestureDetector(
              onVerticalDragUpdate: (details) {
                setState(() {
                  _top += details.delta.dy;
                });
              },
              child: Container(width: 90, height: 90, color: Colors.green),
            ),
          ),
        ],
      ),
    );
  }
}
