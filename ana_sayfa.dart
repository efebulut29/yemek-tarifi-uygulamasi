import 'package:flutter/material.dart';
import '../data/yemek_verileri.dart';
import 'liste_sayfasi.dart';
import 'detay_sayfasi.dart';
import 'favoriler_sayfasi.dart';
import 'alisveris_listesi_sayfasi.dart';
import '../models/yemek.dart';
import '../widgets/proje_gorsel.dart'; 
import '../widgets/hover_builder.dart';

class AnaSayfa extends StatelessWidget {
  const AnaSayfa({super.key});

  @override
  Widget build(BuildContext context) {
    final Color hardalSari = Theme.of(context).primaryColor;

    // YENİ: Haftanın Menüsü verisini ayrı bir liste yerine ana listeden dinamik çekiyoruz
    final List<Yemek> haftaninMenusu = tumYemekler.where((yemek) => yemek.isWeeklySpecial).toList();

    return Scaffold(
      extendBodyBehindAppBar: true,
      // Yeni özelliklere ana sayfadan da kolay erişim için saydam AppBar eklendi
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.white),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FavorilerSayfasi())),
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AlisverisListesiSayfasi())),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. BÖLÜM: HERO ALANI (Büyük Karşılama Ekranı)
            // Kullanıcı uygulamayı açtığı gibi onu devasa, iştah açıcı bir fotoğrafla karşılamak istedim.
            // Bu sayede klasik bir tarif defterinden çok, lüks bir gastronomi dergisi havası veriyoruz.
            // Resmi en arkaya, üstüne siyah karanlık bir geçiş (gradyan), yazıları da en üste koyabilmek için Stack widget'ını kullandım.
            Stack(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.60,
                  width: double.infinity,
                  child: const ProjeGorsel(
                    gorselYolu: 'assets/images/hero.jpg', 
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  height: MediaQuery.of(context).size.height * 0.60,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.1),
                        const Color(0xFF161618).withOpacity(0.8),
                        const Color(0xFF161618), 
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 30,
                  left: 24,
                  right: 24,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        color: hardalSari,
                        child: const Text(
                          'ŞEFTEN TAVSİYE',
                          style: TextStyle(color: Color(0xFF161618), fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: 2.0),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        tumYemekler[1].ad.toUpperCase(), 
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.w900,
                          height: 1.0,
                          color: Colors.white,
                          letterSpacing: 1.0,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Klasik lezzetlerin modern sunumla buluştuğu eşsiz bir tarif.',
                        style: TextStyle(fontSize: 16, color: Colors.grey[400], height: 1.5),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // 2. BÖLÜM: ÖNE ÇIKANLAR 
            // Burada dümdüz alt alta bir liste yapmak yerine, bir resim solda bir resim sağda olacak 
            // şekilde (editorial) bir düzen kurdum. Kullanıcı ekranı aşağı kaydırırken (scroll)
            // gözünü yormadan, dergi sayfası çeviriyormuş gibi hissetsin istedim.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'ÖNE\nÇIKANLAR',
                        style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, height: 1.0, color: Colors.white, letterSpacing: 1.0),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const ListeSayfasi()));
                        },
                        style: TextButton.styleFrom(foregroundColor: hardalSari),
                        child: const Text('TÜM MENÜ', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                      )
                    ],
                  ),
                  const SizedBox(height: 40),
                  
                  _EditorialKart(yemek: tumYemekler[0], resimSagda: false),
                  const SizedBox(height: 40),
                  _EditorialKart(yemek: tumYemekler[2], resimSagda: true),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // 3. BÖLÜM: HAFTANIN MENÜSÜ
            // Bazen ne pişireceğimi bulmak çok zor oluyor. Ben de kullanıcı karar veremediğinde 
            // ona hazır bir seçki sunmak için bu bölümü ekledim.
            // Çalışma mantığı çok basit: tumYemekler listesinden isWeeklySpecial = true olanları 
            // filtreleyip ekrana basıyorum.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      border: Border.all(color: hardalSari, width: 1.5),
                    ),
                    child: Text(
                      'BU HAFTA',
                      style: TextStyle(color: hardalSari, fontWeight: FontWeight.bold, fontSize: 10, letterSpacing: 2.0),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'HAFTANIN\nMENÜSÜ',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, height: 1.0, color: Colors.white, letterSpacing: 1.0),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Usta şeflerimizin sizler için özenle bir araya getirdiği, tatların birbiriyle muazzam uyum sağladığı ziyafet menüsü.',
                    style: TextStyle(fontSize: 15, color: Colors.grey[400], height: 1.4),
                  ),
                  const SizedBox(height: 40),

                  EditorialHoverBuilder(
                    // Navigasyon Mantığı:
                    // Kullanıcı yemeğe tıkladığında Detay sayfasına geçmesini Navigator.push ile sağladım.
                    // Push metodunu seçtim çünkü yeni sayfayı eskisinin üzerine koyuyor, böylece otomatik olarak 
                    // cihazın sol üstünde bir "Geri" butonu çıkıyor ve akış hiç bozulmuyor.
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetaySayfasi(secilenYemek: haftaninMenusu[0]))),
                    builder: (context, isHovered) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeOutQuart,
                        decoration: BoxDecoration(
                          color: isHovered ? const Color(0xFF1A1A1C) : Colors.transparent,
                          boxShadow: isHovered 
                              ? [BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 20, offset: const Offset(0, 10))] 
                              : [],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.all(isHovered ? 16 : 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: SizedBox(
                                height: 280,
                                width: double.infinity,
                                child: AnimatedScale(
                                  scale: isHovered ? 1.05 : 1.0,
                                  duration: const Duration(milliseconds: 400),
                                  curve: Curves.easeOutQuart,
                                  child: ProjeGorsel(
                                    gorselYolu: haftaninMenusu[0].gorselYolu,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            AnimatedPadding(
                              padding: EdgeInsets.only(left: isHovered ? 8 : 0),
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeOutQuart,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    haftaninMenusu[0].kategori.toUpperCase(),
                                    style: TextStyle(color: hardalSari, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 2.0),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    haftaninMenusu[0].ad,
                                    style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900, height: 1.1),
                                  ),
                                  const SizedBox(height: 16),
                                  Row(
                                    children: [
                                      Icon(Icons.access_time, size: 16, color: Colors.grey[500]),
                                      const SizedBox(width: 6),
                                      Text(haftaninMenusu[0].hazirlamaSuresi, style: TextStyle(color: Colors.grey[500], fontSize: 13, fontWeight: FontWeight.bold)),
                                      const SizedBox(width: 20),
                                      Icon(Icons.restaurant, size: 16, color: Colors.grey[500]),
                                      const SizedBox(width: 6),
                                      Text(haftaninMenusu[0].porsiyon, style: TextStyle(color: Colors.grey[500], fontSize: 13, fontWeight: FontWeight.bold)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 40),
                  Container(height: 1, color: Colors.grey[850]), 
                  const SizedBox(height: 40),

                  ...haftaninMenusu.skip(1).map((yemek) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 30.0),
                      child: EditorialHoverBuilder(
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetaySayfasi(secilenYemek: yemek))),
                        builder: (context, isHovered) {
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeOutQuart,
                            padding: EdgeInsets.all(isHovered ? 12 : 0),
                            decoration: BoxDecoration(
                              color: isHovered ? const Color(0xFF1E1E20) : Colors.transparent,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: isHovered 
                                  ? [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 5))] 
                                  : [],
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: SizedBox(
                                    width: 100,
                                    height: 100,
                                    child: AnimatedScale(
                                      scale: isHovered ? 1.08 : 1.0,
                                      duration: const Duration(milliseconds: 400),
                                      curve: Curves.easeOutQuart,
                                      child: ProjeGorsel(
                                        gorselYolu: yemek.gorselYolu,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 24),
                                Expanded(
                                  child: AnimatedPadding(
                                    padding: EdgeInsets.only(left: isHovered ? 8 : 0),
                                    duration: const Duration(milliseconds: 400),
                                    curve: Curves.easeOutQuart,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          yemek.kategori.toUpperCase(),
                                          style: TextStyle(color: hardalSari, fontWeight: FontWeight.bold, fontSize: 10, letterSpacing: 1.5),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          yemek.ad,
                                          style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, height: 1.2),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          '${yemek.hazirlamaSuresi} • ${yemek.porsiyon}',
                                          style: TextStyle(color: Colors.grey[500], fontSize: 12),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                AnimatedPadding(
                                  padding: EdgeInsets.only(right: isHovered ? 8 : 0),
                                  duration: const Duration(milliseconds: 400),
                                  child: Icon(Icons.arrow_forward_ios, color: isHovered ? hardalSari : Colors.grey[800], size: 16),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    );
                  }).toList(),
                  
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EditorialKart extends StatelessWidget {
  final Yemek yemek;
  final bool resimSagda; 

  const _EditorialKart({required this.yemek, required this.resimSagda});

  @override
  Widget build(BuildContext context) {
    final Color hardalSari = Theme.of(context).primaryColor;

    return EditorialHoverBuilder(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetaySayfasi(secilenYemek: yemek))),
      builder: (context, isHovered) {
        List<Widget> icerik = [
          Expanded(
            flex: 5,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                height: 200,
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
          const SizedBox(width: 24),
          Expanded(
            flex: 4,
            child: AnimatedPadding(
              padding: EdgeInsets.only(left: isHovered ? 12 : 0),
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeOutQuart,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    yemek.kategori.toUpperCase(),
                    style: TextStyle(color: hardalSari, fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: 2.0),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    yemek.ad,
                    style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900, height: 1.1),
                  ),
                  const SizedBox(height: 24),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeOutQuart,
                    width: isHovered ? 80 : 40,
                    height: isHovered ? 4 : 2,
                    color: hardalSari,
                  ), 
                  const SizedBox(height: 12),
                  Text(
                    '${yemek.hazirlamaSuresi} • ${yemek.porsiyon}'.toUpperCase(),
                    style: TextStyle(color: Colors.grey[500], fontSize: 11, letterSpacing: 1.0),
                  ),
                ],
              ),
            ),
          ),
        ];

        if (resimSagda) {
          icerik = icerik.reversed.toList();
        }

        return AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOutQuart,
          decoration: BoxDecoration(
            color: isHovered ? const Color(0xFF1A1A1C) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isHovered 
                ? [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 5))] 
                : [],
          ),
          padding: EdgeInsets.all(isHovered ? 12 : 0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: icerik,
          ),
        );
      },
    );
  }
}
