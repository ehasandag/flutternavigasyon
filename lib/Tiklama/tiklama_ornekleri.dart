import 'package:flutter/material.dart';
import 'package:flutternavigasyon/Tiklama/doubletap_page.dart';
import 'package:flutternavigasyon/Tiklama/horizantal_page.dart';
import 'package:flutternavigasyon/Tiklama/longpress_page.dart';
import 'package:flutternavigasyon/Tiklama/pan_page.dart';
import 'package:flutternavigasyon/Tiklama/tap_page.dart';
import 'package:flutternavigasyon/Tiklama/vertical_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tıklama Türleri")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            linkYap(context, "onTap", const TapPage()),
            linkYap(context, "onDoubleTap", const DoubleTapPage()),
            linkYap(context, "onLongPress", const LongPressPage()),
            linkYap(context, "onPanUpdate", const PanPage()),
            linkYap(context, "onVerticalDragUpdate", const VerticalPage()),
            linkYap(context, "onHorizontalDragUpdate", const HorizontalPage()),
          ],
        ),
      ),
    );
  }
}

Widget linkYap(BuildContext context, String text, Widget page) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 18,
          color: Colors.blue,
          decoration: TextDecoration.underline,
        ),
      ),
    ),
  );
}
