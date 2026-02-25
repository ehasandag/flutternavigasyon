import 'package:flutter/material.dart';

class DoubleTapPage extends StatefulWidget {
  const DoubleTapPage({super.key});

  @override
  State<DoubleTapPage> createState() => _DoubleTapPageState();
}

class _DoubleTapPageState extends State<DoubleTapPage> {
  bool _liked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("DoubleTap Page")),
      body: Center(
        child: GestureDetector(
          onDoubleTap: () => setState(() => _liked = !_liked),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.favorite,
                size: 90,
                color: _liked ? Colors.red : Colors.grey,
              ),
              const SizedBox(height: 8),
              const Text("Çift tıkla ❤️", style: TextStyle(fontSize: 18)),
            ],
          ),
        ),
      ),
    );
  }
}
