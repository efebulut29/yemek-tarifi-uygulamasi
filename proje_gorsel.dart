import 'package:flutter/material.dart';

/// Bu widget projenin her yerinde görselleri güvenle göstermek için tasarlandı.
/// Eğer belirtilen yoldaki görsel (assets/images/...) henüz eklenmemişse, 
/// hata vermek yerine siyah/koyu gri bir alanda şık bir placeholder (geçici görsel) gösterir.
/// Böylece sen görselleri ekleyene kadar tasarım bozulmadan kalır.
class ProjeGorsel extends StatelessWidget {
  final String gorselYolu;
  final double? width;
  final double? height;
  final BoxFit fit;

  const ProjeGorsel({
    super.key,
    required this.gorselYolu,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      gorselYolu,
      width: width,
      height: height,
      fit: fit,
      // Görsel bulunamazsa çalışacak güvenli yapı
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width ?? double.infinity,
          height: height ?? double.infinity,
          color: const Color(0xFF222222), // Koyu arka planla uyumlu placeholder rengi
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.restaurant_menu, color: Colors.grey, size: 30),
                SizedBox(height: 8),
                Text(
                  'Görsel\nBekleniyor',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 9, letterSpacing: 1.0),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
