// lib/models/yemek.dart

// Bu dosyayı bir Yemek "şablonu" yaratmak için oluşturdum.
// Kod yazarken "bu yemeğin adı neydi, görseli text miydi?" diye düşünmek yerine 
// bir Model kullanmak çok daha güvenli. Böylece Yemek tipinde bir nesne oluşturduğumda
// benden neleri girmemi beklediğini IDE direkt gösteriyor, hata yapma riskim sıfıra iniyor.
class Yemek {
  final String id;
  final String ad;
  final String kategori;
  final String hazirlamaSuresi;
  final String porsiyon;
  final String gorselYolu; 
  
  // Malzemeler ve yapılış adımlarını tek bir uzun metin (String) yapmak yerine 
  // Liste (List) olarak tuttum. Bu sayede detay sayfasında bunları alt alta 
  // numaralandırarak veya icon koyarak (ListView ile) çok daha rahat gösterebiliyorum.
  final List<String> malzemeler; 
  final List<String> yapilisAdimlari;
  
  // Rozetleri kullanıcının dikkatini çekmek için ekledim ("Pratik", "Hafif" vs).
  // Şefin Notları da uygulamayı sadece bir tarif defteri olmaktan çıkarıp,
  // sanki bir uzmandan tavsiye alıyormuşuz gibi bir his vermesi için var.
  final List<String> sefinNotlari; 
  final List<String> rozetler; 
  
  // Bu değişkeni (flag) ana sayfada özel bir bölüm oluşturmak için ekledim.
  // "True" ise bu yemek ana sayfadaki "Haftanın Menüsü"ne otomatik düşüyor.
  final bool isWeeklySpecial; 

  // Constructor kısmında required kullandım ki, yeni bir yemek eklerken 
  // yanlışlıkla resmini veya adını boş geçmeyeyim. Eksik veri olursa uygulama zaten derlenmez.
  Yemek({
    required this.id,
    required this.ad,
    required this.kategori,
    required this.hazirlamaSuresi,
    required this.porsiyon,
    required this.gorselYolu,
    required this.malzemeler,
    required this.yapilisAdimlari,
    this.sefinNotlari = const [], // Tarifin notu yoksa varsayılan olarak boş liste gelir
    this.rozetler = const [], // Varsayılan boş rozet listesi
    this.isWeeklySpecial = false, // Varsayılan olarak normal tarif
  });
}
