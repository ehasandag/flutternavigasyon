import 'package:flutter/material.dart';

class LongPressPage extends StatefulWidget {
  const LongPressPage({super.key});

  @override
  State<LongPressPage> createState() => _LongPressPageState();
}

class _LongPressPageState extends State<LongPressPage> {
  String _text = "Uzun bas";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("LongPress Page")),
      body: Center(
        child: GestureDetector(
          onLongPress: () => setState(() => _text = "Uzun basıldı ✅"),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(),
            ),
            child: Text(_text, style: const TextStyle(fontSize: 20)),
          ),
        ),
      ),
    );
  }
}
