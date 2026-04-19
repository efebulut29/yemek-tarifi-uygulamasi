import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'pages/ana_sayfa.dart';

// Projenin en başı burası. Uygulama ilk açıldığında main() fonksiyonu çalışıyor.
void main() {
  // Burada tepedeki saat ve şarj göstergesinin olduğu kısmı (status bar) transparan yaptım.
  // Çünkü koyu renkli, fotoğrafların ön planda olduğu bir tasarım seçtim.
  // Siyah kalın bir çubuk kalsaydı uygulamanın o şık, dergi gibi havasını bozacaktı.
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  
  // runApp() metodu, verdiğimiz ana widget'ı alıp ekrana çizer.
  runApp(const LezzetDefterimApp());
}

class LezzetDefterimApp extends StatelessWidget {
  const LezzetDefterimApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Renkleri her sayfada tek tek yazmamak için en başta tanımladım.
    // Koyu antrasit ve hardal sarısı seçtim çünkü sıradan bir yemek uygulaması gibi değil, 
    // lüks bir restoran menüsü ya da bir gastronomi dergisi gibi premium dursun istedim.
    const Color koyuArkaPlan = Color(0xFF161618); 
    const Color hardalSari = Color(0xFFE5B05C); 
    const Color acikGri = Color(0xFFAFAFAF); 

    // MaterialApp, Flutter'ın temel yapı taşı. Sayfalar arası geçiş yapabilmek (Navigator)
    // ve temayı her yere uygulayabilmek için projeyi bununla sardım.
    return MaterialApp(
      title: 'Lezzet Defterim',
      debugShowCheckedModeBanner: false, // Sağ üstteki kırmızı "DEBUG" etiketini gizliyor
      
      // Temayı buradan (ThemeData) verdim ki ileride renk değiştirmek istersem 
      // projeyi tek tek gezmeyeyim, sadece buradan tek bir satırla tüm uygulamayı değiştirebileyim.
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: koyuArkaPlan, // Tüm sayfaların varsayılan arka planı
        primaryColor: hardalSari,
        
        // Normalde AppBar (üst menü) gölgeli ve renkli olur. Ben bilerek şeffaf 
        // ve gölgesiz (elevation: 0) yaptım. Çünkü arkadaki yemek fotoğraflarıyla 
        // bütünleştiğinde çok daha havalı ve modern duruyor.
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent, 
          elevation: 0, 
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w800,
            letterSpacing: 3.0, // Harf arası boşluklarla katalog/dergi görünümü sağlandı
          ),
        ),
        
        // Keskin hatlı, köşesiz ve tam kaplayan modern buton tasarımı
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: hardalSari,
            foregroundColor: koyuArkaPlan, // Buton yazısı kontrast için koyu renk
            elevation: 0,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero, // Yuvarlak hatlar iptal edildi (Sert, premium görünüm)
            ),
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
            textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, letterSpacing: 1.5),
          ),
        ),
        
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: acikGri),
        ),
      ),
      
      // Uygulama açılır açılmaz ekrana ilk olarak AnaSayfa widget'ını basıyor.
      home: const AnaSayfa(),
    );
  }
}
