import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../models/yemek.dart';
import '../widgets/proje_gorsel.dart';
import 'detay_sayfasi.dart';

// FAVORİLER SAYFASI
// Bu sayfayı ekledim çünkü kullanıcı "bu yemeği sonra yaparım" dediğinde kaybetmesini istemedim.
// AppState içindeki ValueNotifier'ı dinliyor, yani başka bir sayfada bir yemeği favoriye alırsan 
// burası anında (uygulamayı kapatıp açmaya gerek kalmadan) kendini güncelliyor.
class FavorilerSayfasi extends StatelessWidget {
  const FavorilerSayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    final Color hardalSari = Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(
        title: const Text('FAVORİLER', style: TextStyle(letterSpacing: 2.0, fontWeight: FontWeight.w900)),
      ),
      // AppState içindeki favoriler listesini dinler, değiştiğinde sayfayı günceller
      body: ValueListenableBuilder<List<Yemek>>(
        valueListenable: AppState().favoriler,
        builder: (context, favoriler, child) {
          // Boş Durum (Empty State)
          if (favoriler.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 64, color: Colors.grey[800]),
                  const SizedBox(height: 16),
                  Text(
                    'Henüz favori tarif eklemediniz.',
                    style: TextStyle(color: Colors.grey[500], fontSize: 16),
                  ),
                ],
              ),
            );
          }

          // Dolu Durum: Favori Listesi
          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: favoriler.length,
            itemBuilder: (context, index) {
              final yemek = favoriler[index];
              return _FavoriKarti(yemek: yemek, hardalSari: hardalSari);
            },
          );
        },
      ),
    );
  }
}

// Şık ve editorial favori liste kartı
class _FavoriKarti extends StatelessWidget {
  final Yemek yemek;
  final Color hardalSari;

  const _FavoriKarti({required this.yemek, required this.hardalSari});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetaySayfasi(secilenYemek: yemek))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        color: const Color(0xFF1E1E20),
        child: Row(
          children: [
            SizedBox(
              width: 100,
              height: 100,
              child: ProjeGorsel(gorselYolu: yemek.gorselYolu, fit: BoxFit.cover),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(yemek.kategori.toUpperCase(), style: TextStyle(color: hardalSari, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                  const SizedBox(height: 4),
                  Text(yemek.ad, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            IconButton(
              icon: Icon(Icons.favorite, color: hardalSari),
              onPressed: () => AppState().toggleFavori(yemek), // Listeden çıkarma işlemi
            ),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}
