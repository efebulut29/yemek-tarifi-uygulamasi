import 'package:flutter/material.dart';
import '../data/yemek_verileri.dart';
import '../models/yemek.dart';
import '../widgets/proje_gorsel.dart';
import '../data/app_state.dart';
import '../widgets/hover_builder.dart';
import 'detay_sayfasi.dart';
import 'favoriler_sayfasi.dart';
import 'alisveris_listesi_sayfasi.dart';

class ListeSayfasi extends StatefulWidget {
  const ListeSayfasi({super.key});

  @override
  State<ListeSayfasi> createState() => _ListeSayfasiState();
}

class _ListeSayfasiState extends State<ListeSayfasi> {
  String aramaMetni = "";
  int? seciliSureDk; // Seçili olan süre (ör: 15, 30, 45). Null ise hepsi.
  List<Yemek> gosterilecekYemekler = [];

  @override
  void initState() {
    super.initState();
    gosterilecekYemekler = List.from(tumYemekler); 
  }

  // Arama ve Süre Filtrelerini aynı anda uygulayan ana metod
  void _uygulaFiltreler() {
    setState(() {
      gosterilecekYemekler = tumYemekler.where((yemek) {
        // 1. Arama Filtresi (Ad veya Kategori)
        final adUygun = yemek.ad.toLowerCase().contains(aramaMetni.toLowerCase());
        final kategoriUygun = yemek.kategori.toLowerCase().contains(aramaMetni.toLowerCase());
        bool kelimeUygun = aramaMetni.isEmpty || adUygun || kategoriUygun;
        
        // 2. Süre Filtresi
        bool sureUygun = true;
        if (seciliSureDk != null) {
          // String'den sadece rakamları alıp int'e çeviriyoruz ("30 Dk" -> 30)
          final sureStr = yemek.hazirlamaSuresi.replaceAll(RegExp(r'[^0-9]'), '');
          final sure = int.tryParse(sureStr) ?? 999;
          
          if (seciliSureDk == 45) { // 45 ve üstü
            sureUygun = sure >= 45;
          } else { // 15 veya 30 seçildiyse, o değer ve altındakiler
            sureUygun = sure <= seciliSureDk!;
          }
        }
        
        return kelimeUygun && sureUygun;
      }).toList();
    });
  }

  void _filtrele(String kelime) {
    aramaMetni = kelime;
    _uygulaFiltreler();
  }

  void _sureSec(int? sure) {
    seciliSureDk = sure;
    _uygulaFiltreler();
  }

  Widget _buildSureCipi(String etiket, int? sureValue, Color hardalSari) {
    final bool secili = seciliSureDk == sureValue;
    return GestureDetector(
      onTap: () => _sureSec(sureValue),
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: secili ? hardalSari : const Color(0xFF1E1E20),
          border: Border.all(color: secili ? hardalSari : Colors.grey[800]!),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          etiket,
          style: TextStyle(
            color: secili ? const Color(0xFF161618) : Colors.grey[400],
            fontWeight: secili ? FontWeight.bold : FontWeight.normal,
            fontSize: 12,
            letterSpacing: 1.0,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color hardalSari = Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(
        title: const Text('TÜM LİSTE', style: TextStyle(letterSpacing: 2.0, fontWeight: FontWeight.w900)),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FavorilerSayfasi())),
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AlisverisListesiSayfasi())),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ARAMA ÇUBUĞU
          // TextField ekledim çünkü kullanıcı spesifik bir tarifi (mesela "Karnıyarık") 
          // ararken yüzlerce tarif arasında tek tek kaydırmakla uğraşmasın.
          // onChanged özelliğiyle her harf girildiğinde (setState ile) listeyi anlık olarak filtreliyorum.
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 12),
            child: TextField(
              onChanged: _filtrele,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Tarif veya kategori ara...',
                hintStyle: TextStyle(color: Colors.grey[600]),
                prefixIcon: Icon(Icons.search, color: hardalSari),
                filled: true,
                fillColor: const Color(0xFF1E1E20), 
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey[800]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: hardalSari),
                ),
              ),
            ),
          ),
          
          // SÜREYE GÖRE HIZLI SEÇİM FİLTRELERİ
          // Bu özelliği eklememin nedeni uygulamayı biraz daha günlük hayata uygun hale getirmekti.
          // Çoğu zaman "vaktim yok, 15 dakikada ne yapabilirim" diye düşünürüz. 
          // Bu butonlarla kullanıcı karmaşık filtre ekranlarına gitmeden tek tıkla listeyi kısaltabiliyor.
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                _buildSureCipi('Tümü', null, hardalSari),
                _buildSureCipi('15 Dk Altı', 15, hardalSari),
                _buildSureCipi('30 Dk Altı', 30, hardalSari),
                _buildSureCipi('45+ Dk', 45, hardalSari),
              ],
            ),
          ),
          const SizedBox(height: 20),
          
          Expanded(
            child: gosterilecekYemekler.isEmpty
                ? Center(
                    child: Text('Aradığınız kriterde tarif bulunamadı.', style: TextStyle(color: Colors.grey[500], fontSize: 16)),
                  )
                : // LİSTELEME MANTIĞI: ListView.builder
                  // Burada normal bir Column yerine ListView.builder kullanmamın sebebi tamamen performans.
                  // Tarif sayısı artsa bile, builder sadece o an ekranda görünen kartları (lazy loading mantığıyla) 
                  // belleğe alıp çiziyor. Böylece uygulama hiç yavaşlamıyor.
                  ListView.builder(
                    padding: const EdgeInsets.only(bottom: 40),
                    itemCount: gosterilecekYemekler.length,
                    itemBuilder: (context, index) {
                      final yemek = gosterilecekYemekler[index];
                      final bool resimSolda = index % 2 == 0;
                      
                      return EditorialHoverBuilder(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => DetaySayfasi(secilenYemek: yemek)));
                        },
                        builder: (context, isHovered) {
                          List<Widget> icerik = [
                            Expanded(
                              flex: 5,
                              child: ClipRRect(
                                borderRadius: resimSolda 
                                    ? const BorderRadius.only(topLeft: Radius.circular(8), bottomLeft: Radius.circular(8))
                                    : const BorderRadius.only(topRight: Radius.circular(8), bottomRight: Radius.circular(8)),
                                child: SizedBox(
                                  height: 240,
                                  child: AnimatedScale(
                                    scale: isHovered ? 1.05 : 1.0,
                                    duration: const Duration(milliseconds: 400),
                                    curve: Curves.easeOutQuart,
                                    child: ProjeGorsel(
                                      gorselYolu: yemek.gorselYolu,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 4,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.easeOutQuart,
                                padding: EdgeInsets.all(isHovered ? 24 : 20),
                                decoration: BoxDecoration(
                                  color: isHovered ? const Color(0xFF232325) : const Color(0xFF1E1E20),
                                  borderRadius: resimSolda 
                                      ? const BorderRadius.only(topRight: Radius.circular(8), bottomRight: Radius.circular(8))
                                      : const BorderRadius.only(topLeft: Radius.circular(8), bottomLeft: Radius.circular(8)),
                                ),
                                height: 240,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            yemek.kategori.toUpperCase(),
                                            style: TextStyle(color: hardalSari, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2.0),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        ValueListenableBuilder<List<Yemek>>(
                                          valueListenable: AppState().favoriler,
                                          builder: (context, favoriler, child) {
                                            final isFav = favoriler.contains(yemek);
                                            return GestureDetector(
                                              onTap: () => AppState().toggleFavori(yemek),
                                              child: AnimatedScale(
                                                scale: isHovered ? 1.1 : 1.0,
                                                duration: const Duration(milliseconds: 200),
                                                child: Icon(
                                                  isFav ? Icons.favorite : Icons.favorite_border,
                                                  color: hardalSari,
                                                  size: 20,
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      yemek.ad,
                                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white, height: 1.1),
                                    ),
                                    const SizedBox(height: 12),
                                    // TARİF ROZETLERİ (Kartın içinde 1 veya 2 tane gösterme)
                                    if (yemek.rozetler.isNotEmpty)
                                      Wrap(
                                        spacing: 6,
                                        runSpacing: 6,
                                        children: yemek.rozetler.take(2).map((rozet) => Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                                          decoration: BoxDecoration(
                                            color: Colors.grey[850],
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                          child: Text(rozet.toUpperCase(), style: TextStyle(color: Colors.grey[300], fontSize: 8, fontWeight: FontWeight.bold)),
                                        )).toList(),
                                      ),
                                    const Spacer(),
                                    AnimatedContainer(
                                      duration: const Duration(milliseconds: 400),
                                      curve: Curves.easeOutQuart,
                                      width: isHovered ? 60 : 40,
                                      height: isHovered ? 4 : 2,
                                      color: hardalSari,
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      'SÜRE: ${yemek.hazirlamaSuresi.toUpperCase()}',
                                      style: const TextStyle(fontSize: 10, color: Colors.grey, letterSpacing: 1.5),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ];

                          if (!resimSolda) {
                            icerik = icerik.reversed.toList();
                          }

                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeOutQuart,
                            margin: const EdgeInsets.only(bottom: 24),
                            decoration: BoxDecoration(
                              boxShadow: isHovered 
                                  ? [BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 10))] 
                                  : [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 5, offset: const Offset(0, 2))],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: icerik,
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
