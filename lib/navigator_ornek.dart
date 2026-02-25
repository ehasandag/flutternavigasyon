import 'package:flutter/material.dart';

class NavigatorOrnek extends StatelessWidget {
  NavigatorOrnek({super.key});

  var gelenVeri = "Henüz veri gelmedi";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Navigator Örneği"), centerTitle: true),
      body: Center(
        child: Container(
          width: 280,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const BosSayfa()),
                  );
                },
                child: const Text("Sayfa geçişi (Boş Sayfa)"),
              ),

              const Divider(thickness: 1),

              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const VeriAlanSayfa(name: "Hasan"),
                    ),
                  );
                },
                child: const Text("Giderken Veri Götürme"),
              ),

              const Divider(thickness: 1),

              TextButton(
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const VeriGonderenSayfa(),
                    ),
                  );

                  if (context.mounted && result != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Gelen veri: $result")),
                    );
                    //geçici mesaj göstermek için kullanılır

                    //bunun yerine AlertDialog da kullanılabilir
                    AlertDialog(
                      title: const Text("Gelen Veri"),
                      content: Text(result),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Tamam"),
                        ),
                      ],
                    );
                  }
                },
                child: const Text("Veri alıp gelen yönlendirme"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BosSayfa extends StatelessWidget {
  const BosSayfa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("BosSayfa")),
      body: const Center(
        child: Text(
          "Bu sayfa boş geçiş örneği",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}

class VeriAlanSayfa extends StatelessWidget {
  final String name;

  const VeriAlanSayfa({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("VeriAlanSayfa")),
      body: Center(
        child: Text("Gelen veri: $name", style: const TextStyle(fontSize: 18)),
      ),
    );
  }
}

class VeriGonderenSayfa extends StatelessWidget {
  const VeriGonderenSayfa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("VeriGonderenSayfa")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context, "Başarılı şekilde geri döndü ✅");
          },
          child: const Text("Veri Gönder ve Geri Dön"),
        ),
      ),
    );
  }
}
