import 'package:flutter/material.dart';
import '../models/yemek.dart';
import '../widgets/proje_gorsel.dart';
import '../data/app_state.dart';

// Mutfak modu ve Porsiyon değişikliği için StatefulWidget'a dönüştürüldü
class DetaySayfasi extends StatefulWidget {
  final Yemek secilenYemek;

  const DetaySayfasi({super.key, required this.secilenYemek});

  @override
  State<DetaySayfasi> createState() => _DetaySayfasiState();
}

class _DetaySayfasiState extends State<DetaySayfasi> {
  late int guncelPorsiyon;
  late int anaPorsiyon;
  bool mutfakModu = false;

  @override
  void initState() {
    super.initState();
    // Porsiyon stringinden sayıyı ayıklar ("4 Kişilik" -> 4)
    final porsiyonStr =
        widget.secilenYemek.porsiyon.replaceAll(RegExp(r'[^0-9]'), '');
    anaPorsiyon = int.tryParse(porsiyonStr) ?? 1;
    if (anaPorsiyon == 0) anaPorsiyon = 1; // Güvenlik önlemi
    guncelPorsiyon = anaPorsiyon; // Başlangıçta ana porsiyona eşit
  }

  // Malzeme metninin başındaki sayıyı bulup porsiyona göre ölçekleyen zeki fonksiyon
  String _malzemeOlcekle(String malzeme) {
    if (guncelPorsiyon == anaPorsiyon) return malzeme;

    // Satırın başındaki rakamı veya ondalıklı kısmı bulur (Örn: "1.5 su bardağı")
    final match = RegExp(r'^([0-9.,]+)(.*)$').firstMatch(malzeme.trim());
    if (match != null) {
      String sayiStr = match.group(1)!;
      sayiStr = sayiStr.replaceAll(',', '.'); // Noktalı ondalığa çevir
      final double? miktar = double.tryParse(sayiStr);
      if (miktar != null) {
        // Yeni miktarı hesapla
        final double yeniMiktar = (miktar / anaPorsiyon) * guncelPorsiyon;
        // Tam sayı ise ".0" gösterme
        String yeniMiktarStr = yeniMiktar == yeniMiktar.roundToDouble()
            ? yeniMiktar.toInt().toString()
            : yeniMiktar.toStringAsFixed(1);
        return '$yeniMiktarStr${match.group(2)}'; // Örn: "3 su bardağı"
      }
    }
    return malzeme; // Sayı ile başlamıyorsa ("Tuz, karabiber") aynen bırakır
  }

  @override
  Widget build(BuildContext context) {
    final Color hardalSari = Theme.of(context).primaryColor;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        // Mutfak modundayken görseller gizlendiği için arkası solid siyah olur
        backgroundColor:
            mutfakModu ? const Color(0xFF161618) : Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white, size: 28),
        actions: [
          ValueListenableBuilder<List<Yemek>>(
            valueListenable: AppState().favoriler,
            builder: (context, favoriler, child) {
              final isFav = favoriler.contains(widget.secilenYemek);
              return IconButton(
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? hardalSari : Colors.white,
                  size: 28,
                ),
                onPressed: () => AppState().toggleFavori(widget.secilenYemek),
              );
            },
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // BÜYÜK GÖRSEL ALANI
                // Detay sayfasında görseli kocaman (ekranın %45'i) verdim çünkü yemeği 
                // cazip kılan şey fotoğrafıdır. 
                // Sadece Mutfak Modu açılırsa dikkati dağıtmamak için görseli tamamen saklıyorum.
                if (!mutfakModu)
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.45,
                    width: double.infinity,
                    child: ProjeGorsel(
                      gorselYolu: widget.secilenYemek.gorselYolu,
                      fit: BoxFit.cover,
                    ),
                  )
                else
                  SizedBox(height: kToolbarHeight * 2), // Sadece menü boşluğu

                // BİLGİ ALANI (Sarı Blok)
                // İsim, süre, porsiyon gibi bilgileri sayfanın ortasında böyle koca bir sarı bloğa koydum.
                // Çünkü beyaz arka plan kullanmak istemedim, bu hardal sarısı (accent) renk 
                // antrasit siyahıyla birleşince tam o istediğim premium dergi havasını yakaladı.
                Container(
                  color: hardalSari,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // TARİF ROZETLERİ (Şık kutucuklar halinde)
                      if (widget.secilenYemek.rozetler.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: widget.secilenYemek.rozetler
                                .map((r) => Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF161618),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(r.toUpperCase(),
                                          style: TextStyle(
                                              color: hardalSari,
                                              fontSize: 10,
                                              fontWeight: FontWeight.bold,
                                              letterSpacing: 1.0)),
                                    ))
                                .toList(),
                          ),
                        ),
                      Text(
                        widget.secilenYemek.ad.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 38,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF161618),
                          letterSpacing: 1.0,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 32),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          _SariBlokBilgi(
                              baslik: 'KATEGORİ',
                              deger: widget.secilenYemek.kategori),
                          _SariBlokBilgi(
                              baslik: 'SÜRE',
                              deger: widget.secilenYemek.hazirlamaSuresi),

                          // PORSİYON ÖLÇEĞİ (Eksi / Artı Butonları)
                          // Tarifler genelde 4 kişiliktir ama biz 2 kişiysek bunu kafadan hesaplamak çok zor oluyor.
                          // Bu yüzden buraya porsiyon butonları koydum. Buradaki sayıyı değiştirince (setState ile) 
                          // aşağıdaki tüm malzemelerin gramajları otomatik yeniden hesaplanıyor. Çok daha pratik oldu.
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('PORSİYON',
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF6C5110),
                                      letterSpacing: 1.5)),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      if (guncelPorsiyon > 1) {
                                        setState(() {
                                          guncelPorsiyon--;
                                        });
                                      }
                                    },
                                    child: const Icon(
                                        Icons.remove_circle_outline,
                                        size: 24,
                                        color: Color(0xFF161618)),
                                  ),
                                  const SizedBox(width: 12),
                                  Text('$guncelPorsiyon Kişilik',
                                      style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w900,
                                          color: Color(0xFF161618))),
                                  const SizedBox(width: 12),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        guncelPorsiyon++;
                                      });
                                    },
                                    child: const Icon(Icons.add_circle_outline,
                                        size: 24, color: Color(0xFF161618)),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // MUTFAK MODU (Kitchen Mode)
                      // Bu özelliği eklerken şunu düşündüm: Yemek yaparken telefon genelde tezgahın ucunda durur 
                      // ve o küçük yazıları okumak işkence olur. 
                      // Mutfak modunu açınca gereksiz her şey (resimler vb.) kayboluyor, yazılar kocaman oluyor.
                      // Gerçekten yemek yaparken inanılmaz işe yarıyor.
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        margin: const EdgeInsets.only(bottom: 30),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E1E20),
                          border: Border.all(
                              color:
                                  mutfakModu ? hardalSari : Colors.grey[800]!),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.restaurant_menu,
                                    color:
                                        mutfakModu ? hardalSari : Colors.white),
                                const SizedBox(width: 12),
                                Text(
                                  'MUTFAK MODU',
                                  style: TextStyle(
                                      color: mutfakModu
                                          ? hardalSari
                                          : Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.0),
                                ),
                              ],
                            ),
                            Switch(
                              value: mutfakModu,
                              onChanged: (val) {
                                setState(() {
                                  mutfakModu = val;
                                });
                              },
                              activeColor: hardalSari,
                              inactiveTrackColor: Colors.grey[800],
                            ),
                          ],
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const _EditorialBaslik(baslik: 'MALZEMELER'),
                          TextButton.icon(
                            onPressed: () {
                              for (var m in widget.secilenYemek.malzemeler) {
                                AppState().alisverisEkle(_malzemeOlcekle(m));
                              }
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: const Text(
                                      'Tüm malzemeler listeye eklendi!'),
                                  backgroundColor: hardalSari,
                                  behavior: SnackBarBehavior.floating,
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            },
                            icon: const Icon(Icons.add_shopping_cart, size: 16),
                            label: const Text('TÜMÜNÜ EKLE',
                                style: TextStyle(
                                    fontSize: 10,
                                    letterSpacing: 1.0,
                                    fontWeight: FontWeight.bold)),
                            style: TextButton.styleFrom(
                                foregroundColor: hardalSari),
                          )
                        ],
                      ),
                      const SizedBox(height: 24),

                      ...widget.secilenYemek.malzemeler.map((malzeme) {
                        final olcekliMalzeme = _malzemeOlcekle(malzeme);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                margin: const EdgeInsets.only(right: 14),
                                width: mutfakModu
                                    ? 12
                                    : 8, // Mutfak modunda belirteç büyür
                                height: mutfakModu ? 12 : 8,
                                color: hardalSari,
                              ),
                              Expanded(
                                child: Text(
                                  olcekliMalzeme,
                                  style: TextStyle(
                                    fontSize: mutfakModu
                                        ? 20
                                        : 16, // Mutfak Modu: Yazılar büyür
                                    color: mutfakModu
                                        ? Colors.white
                                        : Colors.white70, // Yüksek kontrast
                                    height: 1.5,
                                    fontWeight: mutfakModu
                                        ? FontWeight.w600
                                        : FontWeight.normal,
                                  ),
                                ),
                              ),
                              ValueListenableBuilder<List<String>>(
                                valueListenable: AppState().alisverisListesi,
                                builder: (context, liste, child) {
                                  final eklendiMi =
                                      liste.contains(olcekliMalzeme);
                                  return GestureDetector(
                                    onTap: () {
                                      if (eklendiMi) {
                                        AppState()
                                            .alisverisCikar(olcekliMalzeme);
                                      } else {
                                        AppState()
                                            .alisverisEkle(olcekliMalzeme);
                                      }
                                    },
                                    child: Icon(
                                      eklendiMi
                                          ? Icons.check_circle
                                          : Icons.add_circle_outline,
                                      color: eklendiMi
                                          ? hardalSari
                                          : Colors.grey[600],
                                      size: mutfakModu
                                          ? 30
                                          : 24, // Mutfak modunda ikonlar da büyür
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        );
                      }),

                      const SizedBox(height: 48),

                      // HAZIRLANIŞ ADIMLARI
                      // Adımları alt alta düz metin yazmak yerine iri numaralar (01, 02) koydum.
                      // Yemek yaparken kafanı kaldırıp tekrar telefona baktığında nerede kaldığını bulmak 
                      // bu dev numaralar sayesinde çok kolay oluyor.
                      const _EditorialBaslik(baslik: 'HAZIRLANIŞI'),
                      const SizedBox(height: 24),
                      ...widget.secilenYemek.yapilisAdimlari
                          .asMap()
                          .entries
                          .map((entry) {
                        int adimNo = entry.key + 1;
                        String adimMetni = entry.value;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 30.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '0$adimNo',
                                style: TextStyle(
                                  fontSize: mutfakModu
                                      ? 40
                                      : 32, // Mutfak modu sayıları devasa yapar
                                  fontWeight: FontWeight.w900,
                                  color: mutfakModu
                                      ? hardalSari
                                      : hardalSari.withOpacity(0.6),
                                ),
                              ),
                              const SizedBox(width: 20),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    adimMetni,
                                    style: TextStyle(
                                      fontSize:
                                          mutfakModu ? 22 : 16, // Dev adımlar
                                      color: mutfakModu
                                          ? Colors.white
                                          : Colors.white70,
                                      height: 1.6,
                                      fontWeight: mutfakModu
                                          ? FontWeight.w500
                                          : FontWeight.normal,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),

                      const SizedBox(height: 40),

                      // Mutfak modunda menüye dön butonunu gizlemek odaklanmayı artırır
                      if (!mutfakModu)
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('MENÜYE DÖN'),
                          ),
                        ),
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // ŞEFİN NOTLARI (Sabit Buton)
          // Bu butonu sağ alta (Positioned ile) sabitledim. Sayfayı aşağı da kaydırsan hep orada duruyor.
          // Klasik müşteri hizmetleri botları gibi, tarifin püf noktalarını okumak isteyenler tıklar diye düşündüm.
          Positioned(
            right: 0,
            bottom: 40,
            child: _SefinNotlariButonu(secilenYemek: widget.secilenYemek),
          ),
        ],
      ),
    );
  }
}

class _SefinNotlariButonu extends StatelessWidget {
  final Yemek secilenYemek;

  const _SefinNotlariButonu({required this.secilenYemek});

  void _notlariGoster(BuildContext context) {
    final Color hardalSari = Theme.of(context).primaryColor;

    // Alt Panel (showModalBottomSheet) Mantığı:
    // Şefin notları için kullanıcıyı yeni bir sayfaya atıp tariften koparmak istemedim.
    // Bunun yerine alttan kayarak açılan (BottomSheet) ve işi bitince aşağı kaydırarak kapanan bu yapıyı tercih ettim.
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
              color: Color(0xFF1E1E20),
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              boxShadow: [
                BoxShadow(
                    color: Colors.black54,
                    blurRadius: 20,
                    offset: Offset(0, -5))
              ]),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 24),
                  decoration: BoxDecoration(
                      color: Colors.grey[800],
                      borderRadius: BorderRadius.circular(2)),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'ŞEFTEN NOTLAR',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: 2.0),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: Colors.grey),
                  ),
                ],
              ),
              Container(width: 40, height: 3, color: hardalSari),
              const SizedBox(height: 30),
              if (secilenYemek.sefinNotlari.isNotEmpty)
                ...secilenYemek.sefinNotlari
                    .map((not) => Padding(
                          padding: const EdgeInsets.only(bottom: 20.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.lightbulb_outline,
                                  color: hardalSari, size: 22),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Text(not,
                                    style: const TextStyle(
                                        fontSize: 15,
                                        color: Colors.white70,
                                        height: 1.5)),
                              ),
                            ],
                          ),
                        ))
                    .toList()
              else
                const Padding(
                  padding: EdgeInsets.only(bottom: 20.0),
                  child: Text(
                    'Bu tarif için şefimizin özel bir notu bulunmuyor. Kendi dokunuşlarınızı katmaktan çekinmeyin!',
                    style: TextStyle(
                        fontSize: 15, color: Colors.white70, height: 1.5),
                  ),
                ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color hardalSari = Theme.of(context).primaryColor;
    return GestureDetector(
      onTap: () => _notlariGoster(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
            color: hardalSari,
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8), bottomLeft: Radius.circular(8)),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 15,
                  offset: const Offset(-2, 4))
            ]),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.restaurant, color: Color(0xFF161618), size: 16),
            SizedBox(width: 10),
            Text(
              'ŞEFTEN NOTLAR',
              style: TextStyle(
                  color: Color(0xFF161618),
                  fontWeight: FontWeight.w900,
                  fontSize: 12,
                  letterSpacing: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}

class _SariBlokBilgi extends StatelessWidget {
  final String baslik;
  final String deger;

  const _SariBlokBilgi({required this.baslik, required this.deger});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          baslik,
          style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6C5110),
              letterSpacing: 1.5),
        ),
        const SizedBox(height: 6),
        Text(
          deger.toUpperCase(),
          style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w900,
              color: Color(0xFF161618)),
        ),
      ],
    );
  }
}

class _EditorialBaslik extends StatelessWidget {
  final String baslik;

  const _EditorialBaslik({required this.baslik});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          baslik,
          style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: 2.0),
        ),
        const SizedBox(height: 8),
        Container(width: 50, height: 4, color: Theme.of(context).primaryColor),
      ],
    );
  }
}
