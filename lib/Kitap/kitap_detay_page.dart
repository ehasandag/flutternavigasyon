import 'package:flutter/material.dart';
import 'package:flutternavigasyon/Kitap/kitap.dart';

class KitapDetayPage extends StatelessWidget {
  final Kitap kitap;
  const KitapDetayPage({super.key, required this.kitap});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(kitap.kitapAdi!)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Kitap Adı: ${kitap.kitapAdi}"),
            Text("Yazar Adı: ${kitap.yazarAdi}"),
            Text("Sayfa Sayısı: ${kitap.sayfaSayisi}"),
            Text("Türü: ${kitap.turu}"),
          ],
        ),
      ),
    );
  }
}
