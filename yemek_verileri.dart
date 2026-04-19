import '../models/yemek.dart';

// Burada verileri ayrı bir dosyada tuttum çünkü sayfa kodunun (UI) veriyle 
// iç içe geçip çorba olmasını istemedim. 
// Yarın öbür gün bu tarifleri internetten (örneğin Firebase'den) çekecek olursam, 
// sadece burayı değiştirip sayfa kodlarına hiç dokunmadan işi çözebilirim.
// Bu yapı kodun bakımını çok kolaylaştırıyor.

// Haftanın menüsü için ayrı, öne çıkanlar için ayrı listeler yapmak yerine, 
// tüm tarifleri tek bir listede topladım. 
// Arama yaparken veya filtrelerken işim çok daha kolay oluyor.
// İstediğim tarifi "isWeeklySpecial: true" yaparak ana sayfaya kolayca çekebiliyorum.
final List<Yemek> tumYemekler = [
  Yemek(
    id: '1',
    ad: 'Mercimek Çorbası',
    kategori: 'Çorbalar',
    hazirlamaSuresi: '30 Dk',
    porsiyon: '4 Kişilik',
    gorselYolu: 'assets/images/tarif1.jpg',
    rozetler: ['Klasik Lezzet', 'Pratik', 'Hafif'],
    malzemeler: [
      '1 su bardağı kırmızı mercimek',
      '1 adet soğan',
      '1 yemek kaşığı salça',
      'Tuz, nane, pul biber',
      '6 su bardağı su'
    ],
    yapilisAdimlari: [
      'Soğanı doğrayıp tencerede kavurun.',
      'Salçayı ekleyip kokusu çıkana kadar kavurmaya devam edin.',
      'Yıkanmış mercimekleri ve suyu ekleyin.',
      'Mercimekler yumuşayana kadar pişirin ve blenderdan geçirin.',
      'Baharatları ekleyip servis yapın.'
    ],
    sefinNotlari: [
      'Çorbanın kıvamı için suyu yavaş yavaş ekleyin ve kaynayana kadar karıştırın.',
      'Servisten önce üzerine pul biberli ve naneli sıcak tereyağı gezdirirseniz lezzeti katlanacaktır.',
    ],
  ),
  Yemek(
    id: '2',
    ad: 'Karnıyarık',
    kategori: 'Ana Yemek',
    hazirlamaSuresi: '60 Dk',
    porsiyon: '4 Kişilik',
    gorselYolu: 'assets/images/tarif2.jpg',
    rozetler: ['Misafirlik', 'Fırın Yemeği'],
    malzemeler: [
      '4 adet patlıcan',
      '200 gr kıyma',
      '1 adet soğan',
      '2 adet domates',
      '2 adet sivri biber',
      'Tuz, karabiber'
    ],
    yapilisAdimlari: [
      'Patlıcanları alacalı soyup kızartın.',
      'Ayrı bir tavada soğan ve kıymayı kavurun.',
      'Doğranmış domates ve biberleri ekleyip iç harcı hazırlayın.',
      'Patlıcanların ortasını yarıp iç harcı doldurun.',
      'Tepsiye dizip salçalı su ekleyerek fırında pişirin.'
    ],
    sefinNotlari: [
      'Patlıcanları kızartmadan önce 15 dakika tuzlu suda bekletirseniz acısı çıkacaktır.',
      'Kızartırken çok yağ çekmemesi için patlıcanları iyice kuruladığınızdan emin olun.',
    ],
  ),
  Yemek(
    id: '3',
    ad: 'Tavuk Sote',
    kategori: 'Ana Yemek',
    hazirlamaSuresi: '40 Dk',
    porsiyon: '3 Kişilik',
    gorselYolu: 'assets/images/tarif3.jpg',
    rozetler: ['Öğrenci Dostu', 'Hızlı Tarif'],
    malzemeler: [
      '500 gr tavuk göğsü',
      '1 adet soğan',
      '2 adet yeşil biber',
      '1 adet kırmızı biber',
      '1 yemek kaşığı salça',
      'Baharatlar'
    ],
    yapilisAdimlari: [
      'Tavukları küp küp doğrayıp tavada suyunu çekene kadar soteleyin.',
      'Soğan ve biberleri ekleyip kavurmaya devam edin.',
      'Salça ve yarım çay bardağı su ekleyin.',
      'Baharatları ilave edip 10 dakika daha pişirin.'
    ],
    sefinNotlari: [
      'Tavukları sotelerken ocağın altını çok kısmayın, aksi halde sularını salıp sertleşirler.',
      'İçerisine ince kıyılmış sarımsak eklerseniz aroması çok daha güçlü olur.',
    ],
  ),
  Yemek(
    id: '4',
    ad: 'Fırın Sütlaç',
    kategori: 'Tatlılar',
    hazirlamaSuresi: '45 Dk',
    porsiyon: '6 Kişilik',
    gorselYolu: 'assets/images/tarif4.jpg',
    rozetler: ['Klasik Lezzet', 'Hafif'],
    malzemeler: [
      '1 litre süt',
      '1 çay bardağı pirinç',
      '1 su bardağı şeker',
      '3 yemek kaşığı nişasta',
      '1 paket vanilya'
    ],
    yapilisAdimlari: [
      'Pirinci yıkayıp yumuşayana kadar haşlayın.',
      'Üzerine sütü ve şekeri ekleyip kaynamaya bırakın.',
      'Nişastayı az suyla açıp kaynayan süte yavaşça ekleyin.',
      'Koyulaşınca kaselere paylaştırıp fırın tepsisine dizin.',
      'Tepsiye yarısına kadar su koyup, fırında üzeri kızarana kadar pişirin.'
    ],
  ),
  Yemek(
    id: '5',
    ad: 'Çoban Salatası',
    kategori: 'Salatalar',
    hazirlamaSuresi: '15 Dk',
    porsiyon: '2 Kişilik',
    gorselYolu: 'assets/images/tarif5.jpg',
    rozetler: ['Hafif', 'Pratik'],
    malzemeler: [
      '3 adet domates',
      '2 adet salatalık',
      '1 adet kuru soğan',
      'Zeytinyağı, limon, tuz'
    ],
    yapilisAdimlari: [
      'Domates, salatalık ve soğanı küçük küpler halinde doğrayın.',
      'Geniş bir kaba alıp karıştırın.',
      'Üzerine zeytinyağı, limon ve tuz ekleyip harmanlayın.',
      'Taze nane veya maydanoz ile süsleyip servis edin.'
    ],
    sefinNotlari: [
      'Malzemeleri ne kadar küçük ve eşit boyutta doğrarsanız, salatanın kaşıktaki uyumu o kadar iyi olur.',
      'Zeytinyağı ve limonu salatayı servis etmeden hemen önce ekleyin ki sebzeler diriliğini kaybetmesin.',
    ],
  ),
  
  // HAFTANIN MENÜSÜ YEMEKLERİ (Artık ana listede, rozetli ve işaretli)
  Yemek(
    id: '6',
    ad: 'Fırında Biberiye Soslu Tavuk',
    kategori: 'Ana Yemek',
    hazirlamaSuresi: '50 Dk',
    porsiyon: '4 Kişilik',
    gorselYolu: 'assets/images/menu1.jpg', 
    rozetler: ['Haftanın Menüsü', 'Misafirlik', 'Doyurucu', 'Fırın Yemeği'], // "Haftanın Menüsü" rozeti eklendi
    isWeeklySpecial: true, // Ana sayfadaki filtrenin bulabilmesi için
    malzemeler: [
      '1 bütün tavuk (parçalanmış)',
      '3 dal taze biberiye',
      '2 diş sarımsak',
      '4 yemek kaşığı zeytinyağı',
      'Tuz, karabiber, kırmızı toz biber',
      'Yarım limonun suyu'
    ],
    yapilisAdimlari: [
      'Zeytinyağı, ezilmiş sarımsak, ince kıyılmış biberiye, limon suyu ve baharatları bir kapta karıştırın.',
      'Tavuk parçalarını bu sosa bulayıp en az 30 dakika marine edin.',
      'Marine edilmiş tavukları fırın tepsisine dizin.',
      'Önceden ısıtılmış 200 derece fırında üzeri kızarana kadar yaklaşık 40-45 dakika pişirin.'
    ],
    sefinNotlari: [
      'Tavukları fırına vermeden önce derilerinin üzerine ufak tereyağı parçaları koyarsanız nar gibi kızaracaktır.',
    ]
  ),
  Yemek(
    id: '7',
    ad: 'Kremalı Mantar Çorbası',
    kategori: 'Çorbalar',
    hazirlamaSuresi: '25 Dk',
    porsiyon: '4 Kişilik',
    gorselYolu: 'assets/images/menu2.jpg', 
    rozetler: ['Haftanın Menüsü', 'Hafif', 'Hızlı Tarif'],
    isWeeklySpecial: true,
    malzemeler: [
      '400 gr kültür mantarı',
      '1 adet soğan',
      '2 yemek kaşığı tereyağı',
      '2 yemek kaşığı un',
      '1 su bardağı krema',
      '4 su bardağı su veya tavuk suyu',
      'Tuz, karabiber'
    ],
    yapilisAdimlari: [
      'Mantarları ince ince dilimleyin, soğanı yemeklik doğrayın.',
      'Tereyağında soğanı pembeleşene kadar kavurun, ardından mantarları ekleyip suyunu salıp çekene kadar soteleyin.',
      'Unu ekleyip kokusu çıkana kadar kavurun.',
      'Suyu yavaş yavaş ekleyip topaklanmaması için sürekli karıştırın ve kaynamaya bırakın.',
      'Kaynadıktan sonra kremayı, tuz ve karabiberi ekleyip 5 dakika daha kısık ateşte pişirin.'
    ],
  ),
  Yemek(
    id: '8',
    ad: 'Pesto Soslu Penne',
    kategori: 'Makarnalar',
    hazirlamaSuresi: '20 Dk',
    porsiyon: '3 Kişilik',
    gorselYolu: 'assets/images/menu3.jpg', 
    rozetler: ['Haftanın Menüsü', 'Öğrenci Dostu', 'Pratik'],
    isWeeklySpecial: true,
    malzemeler: [
      '0.5 paket penne makarna',
      '3 yemek kaşığı fesleğenli pesto sos',
      '1 çay bardağı krema',
      '2 yemek kaşığı zeytinyağı',
      '1 diş sarımsak',
      'Rendelenmiş parmesan peyniri'
    ],
    yapilisAdimlari: [
      'Makarnayı tuzlu kaynar suda aldente kıvamında haşlayıp süzün.',
      'Geniş bir tavada zeytinyağı ve ezilmiş sarımsağı hafifçe çevirin.',
      'Krema ve pesto sosu ekleyip kısık ateşte 1-2 dakika karıştırarak sosu ısıtın.',
      'Haşlanmış makarnayı sosa ekleyip iyice harmanlayın.',
      'Üzerine parmesan peyniri serpiştirerek sıcak servis yapın.'
    ],
  ),
  Yemek(
    id: '9',
    ad: 'Cevizli Ev Baklavası',
    kategori: 'Tatlılar',
    hazirlamaSuresi: '90 Dk',
    porsiyon: '8 Kişilik',
    gorselYolu: 'assets/images/menu4.jpg', 
    rozetler: ['Haftanın Menüsü', 'Klasik Lezzet', 'Misafirlik'],
    isWeeklySpecial: true,
    malzemeler: [
      '1 paket baklavalık yufka',
      '250 gr eritilmiş tereyağı',
      '2 su bardağı ince çekilmiş ceviz içi',
      'Şerbeti için: 3 su bardağı şeker, 3.5 su bardağı su, 1 dilim limon'
    ],
    yapilisAdimlari: [
      'Öncelikle şerbet için su ve şekeri kaynatın, limon ekleyip kıvam alınca soğumaya bırakın.',
      'Fırın tepsisini yağlayın ve baklavalık yufkaların yarısını aralarına eritilmiş tereyağı sürerek üst üste dizin.',
      'Orta kata ceviz içini eşit şekilde yayın.',
      'Kalan yufkaları da aynı şekilde aralarını yağlayarak dizin.',
      'İstediğiniz şekilde dilimleyip kalan tereyağını üzerine gezdirin.',
      'Önceden ısıtılmış 180 derece fırında üzeri nar gibi kızarana kadar pişirin.',
      'Fırından çıkan sıcak baklavanın üzerine soğuk şerbeti döküp dinlenmeye bırakın.'
    ],
    sefinNotlari: [
      'Şerbeti dökerken şerbetin oda sıcaklığında (soğuk), baklavanın ise fırından yeni çıkmış (sıcak) olması çok önemlidir.',
      'Hamur katmanlarının arasına tereyağı sürerken fırça yardımıyla her yerin ıslandığına emin olun, böylece katlar çıtır çıtır ayrılacaktır.'
    ]
  ),
];
