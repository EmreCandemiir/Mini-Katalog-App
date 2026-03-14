class Product {
  final int id;
  final String name;
  final double price;
  final String description;
  final String imageUrl;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.imageUrl,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    // 1. Fiyatı (price) güvenli bir şekilde double'a çevirme işlemi
    double parsedPrice = 0.0;
    if (json['price'] != null) {
      if (json['price'] is num) {
        // Eğer zaten sayı olarak geliyorsa
        parsedPrice = json['price'].toDouble();
      } else if (json['price'] is String) {
        // Eğer "$999" gibi String geliyorsa, sayı ve nokta (.) dışındaki tüm karakterleri ($, harf vb.) temizle
        String cleanPrice = json['price'].replaceAll(RegExp(r'[^0-9.]'), '');
        parsedPrice = double.tryParse(cleanPrice) ?? 0.0;
      }
    }

    // 2. ID alanını güvenli hale getirme (Bazen ID'ler de String "1" olarak gelebilir)
    int parsedId = 0;
    if (json['id'] != null) {
      if (json['id'] is int) {
        parsedId = json['id'];
      } else if (json['id'] is String) {
        parsedId = int.tryParse(json['id']) ?? 0;
      }
    }

    // 3. Görsel URL'si için alternatif anahtarları kontrol etme 
    // (API 'imageUrl' yerine sadece 'image' kullanıyor olabilir)
    String parsedImageUrl = 'https://via.placeholder.com/150';
    if (json['imageUrl'] != null) {
      parsedImageUrl = json['imageUrl'];
    } else if (json['image'] != null) {
      parsedImageUrl = json['image'];
    }

    return Product(
      id: parsedId,
      name: json['name'] ?? 'İsimsiz Ürün',
      price: parsedPrice,
      description: json['description'] ?? 'Bu ürün için açıklama bulunmuyor.',
      imageUrl: parsedImageUrl,
    );
  }
}