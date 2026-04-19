import 'package:flutter/material.dart';
import '../data/app_state.dart';

// ALIŞVERİŞ LİSTESİ SAYFASI
// Bence tarif uygulamalarının en büyük eksiği bu: Yemeği beğeniyorsun ama markete gidince 
// "ne alacaktım" diye tarife geri dönüyorsun. 
// O yüzden bu sayfayı yaptım. Malzemeleri buraya atıyorsun, markette gezerken aldıkça siliyorsun. 
// Uygulamayı gerçek hayatta çok daha kullanışlı hale getirdi.
class AlisverisListesiSayfasi extends StatelessWidget {
  const AlisverisListesiSayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    final Color hardalSari = Theme.of(context).primaryColor;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('ALIŞVERİŞ LİSTESİ', style: TextStyle(letterSpacing: 2.0, fontWeight: FontWeight.w900)),
      ),
      // AppState içindeki alisverisListesi'ni dinler, değiştiğinde sayfayı günceller
      body: ValueListenableBuilder<List<String>>(
        valueListenable: AppState().alisverisListesi,
        builder: (context, liste, child) {
          // Boş Durum (Empty State)
          if (liste.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 64, color: Colors.grey[800]),
                  const SizedBox(height: 16),
                  Text(
                    'Alışveriş listeniz şu anda boş.',
                    style: TextStyle(color: Colors.grey[500], fontSize: 16),
                  ),
                ],
              ),
            );
          }

          // Dolu Durum: Liste
          return ListView.builder(
            padding: const EdgeInsets.all(24),
            itemCount: liste.length,
            itemBuilder: (context, index) {
              final malzeme = liste[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: Colors.grey[900]!)), // Estetik ayırıcı çizgi
                ),
                child: Row(
                  children: [
                    Icon(Icons.circle_outlined, color: hardalSari, size: 20),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        malzeme, 
                        style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.4),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.grey, size: 20),
                      onPressed: () => AppState().alisverisCikar(malzeme), // Listeden silme işlemi
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
