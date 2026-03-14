 Mini Katalog Uygulaması 

Flutter kullanılarak geliştirilmiş, hiçbir dış paket  bağımlılığı olmadan internetten dinamik veri çeken, kart tabanlı bir mini ürün katalog uygulamasıdır. 

Bu proje, Flutter'ın yerleşik kütüphanelerinin gücünü göstermek ve temel mimari yapıları (Routing, State Management, API Entegrasyonu) dış kütüphaneler olmadan sıfırdan inşa etmek amacıyla tasarlanmıştır.

Özellikler

Dinamik API Entegrasyonu: Ürün verileri ve banner görselleri canlı olarak `wantapi.com` adresinden çekilir.
Sıfır Dış Bağımlılık: Projede popüler `http` veya `dio` paketleri yerine tamamen Dart'ın yerleşik `dart:io` (HttpClient) kütüphanesi kullanılmıştır.
Güvenli JSON Ayrıştırma (Safe Parsing):** API'den gelen karmaşık veri yapıları (Liste veya Map) dinamik olarak algılanır. 
Sayfa Yönlendirmeleri:`Navigator` ve `Route Arguments` kullanılarak sayfalar arası veri aktarımı sağlanmıştır.
Basit State Yönetimi: `StatefulWidget` ve `setState` kullanılarak anlık UI güncellemeleri (Favori butonu durumu) simüle edilmiştir.
Responsive Grid Tasarım: Ürünler `GridView.builder` ile ekran boyutuna uyumlu kartlar (Card) halinde listelenir.

 Kullanılan Teknolojiler

SDK: Flutter & Dart
Geliştirme Ortamı:** Visual Studio Code
Test Ortamı:** Android Studio (Pixel 9 Emulator)
Kütüphaneler:
 `material.dart` (Arayüz tasarımı)
 `dart:io` (HTTP istekleri)
 `dart:convert` (JSON Encode/Decode)

 Proje Klasör Yapısı


```text
lib/
├── models/
│   └── product.dart          # JSON verisini Dart nesnesine çeviren model sınıfı
├── screens/
│   ├── home_page.dart        # Karşılama, Banner ve Favori durumu
│   ├── product_list_page.dart  # API isteği, GridView listeleme
│   └── product_detail_page.dart # Route arguments ile ürün detay gösterimi
└── main.dart                 # Uygulama başlangıcı ve Route tanımlamaları