import 'package:flutter/material.dart';
import '../models/yemek.dart';

// Projede sayfalar arası veri taşımak (favoriler ve alışveriş listesi) için 
// karışık paketler kullanmak yerine Flutter'ın kendi ValueNotifier'ını kullandım.
// Burası uygulamanın "hafızası" gibi çalışıyor. 
class AppState {
  // Singleton yapısı kurdum. Yani uygulamanın neresinde AppState() çağırırsam çağırayım, 
  // bana hep aynı listeleri verecek. Bunu yapmasaydım, her sayfa kendi favori listesini oluşturur 
  // ve veriler birbirine girerdi.
  static final AppState _instance = AppState._internal();
  factory AppState() => _instance;
  AppState._internal();

  // Favoriler Listesi
  // ValueNotifier kullanmamın nedeni: Bu listeye bir yemek eklendiğinde, ekrandaki 
  // kalp ikonunun renginin anında (setState kullanmadan) değişebilmesini sağlamak.
  final ValueNotifier<List<Yemek>> favoriler = ValueNotifier<List<Yemek>>([]);
  
  // Alışveriş Listesi
  // Kullanıcı detay sayfasındayken "malzemeleri alayım" deyip tek tuşla listeye atıyor.
  // Sonra marketteyken alışveriş listesi sayfasına girip bunları işaretleyebiliyor.
  // Bence bu bir yemek uygulamasının en olmazsa olmaz özelliklerinden biri.
  final ValueNotifier<List<String>> alisverisListesi = ValueNotifier<List<String>>([]);

  // ================== FAVORİ METOTLARI ==================
  void toggleFavori(Yemek yemek) {
    final list = List<Yemek>.from(favoriler.value);
    if (list.contains(yemek)) {
      list.remove(yemek); // Varsa çıkar
    } else {
      list.add(yemek); // Yoksa ekle
    }
    favoriler.value = list; // UI'ı güncelle
  }

  // ================== ALIŞVERİŞ LİSTESİ METOTLARI ==================
  void alisverisEkle(String malzeme) {
    final list = List<String>.from(alisverisListesi.value);
    if (!list.contains(malzeme)) { // Aynı malzemeden birden fazla eklenmesini engeller
      list.add(malzeme);
      alisverisListesi.value = list;
    }
  }

  void alisverisCikar(String malzeme) {
    final list = List<String>.from(alisverisListesi.value);
    list.remove(malzeme);
    alisverisListesi.value = list;
  }
}
