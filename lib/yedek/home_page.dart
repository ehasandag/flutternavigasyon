import 'package:flutter/material.dart';
import 'package:flutternavigasyon/Kitap/kitap.dart';
import 'package:flutternavigasyon/Kitap/kitap_detay_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Page")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _burayaBirseylerGelecek(
              "Vadideki Zambak",
              "Viktor Hugo",
              onPressed: () {
                debugPrint("Vadideki Zambak");
              },
            ),
            _burayaBirseylerGelecek(
              "Vadideki Zambak",
              "Viktor Hugo",
              onPressed: () {
                debugPrint("birşeyler yazdım");
                Kitap kitap = Kitap(
                  kitapAdi: "Vadideki Zambak",
                  yazarAdi: "Viktor Hugo",
                  sayfaSayisi: 500,
                  turu: "Roman",
                );
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => KitapDetayPage(kitap: kitap),
                  ),
                );
              },
            ),
            _burayaBirseylerGelecek(
              "Vadideki Zambak",
              "Viktor Hugo",
              onPressed: () {
                debugPrint("birşeyler yazdım");
              },
            ),
            _burayaBirseylerGelecek(
              "Vadideki Zambak",
              "Viktor Hugo",
              onPressed: () {
                debugPrint("birşeyler yazdım");
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _burayaBirseylerGelecek(
    String kitapAdi,
    String yazarAdi, {
    required VoidCallback onPressed,
  }) {
    return Card(
      child: ListTile(
        title: Text(kitapAdi),
        subtitle: Text(yazarAdi),
        trailing: Icon(Icons.arrow_forward_ios),
        onTap: onPressed,
      ),
    );
  }
}
