import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Basit state güncelleme örneği
  bool _isBannerLiked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Katalog Ana Sayfa'),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Görüntüyü doğrudan URL'den (API'den) çekme
          Image.network(
            'https://wantapi.com/assets/banner.png',
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
            // Görsel yüklenirken gösterilecek animasyon
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return const SizedBox(
                height: 200,
                child: Center(child: CircularProgressIndicator()),
              );
            },
            // Bağlantı hatası olursa gösterilecek ikon
            errorBuilder: (context, error, stackTrace) => const SizedBox(
              height: 200,
              child: Center(child: Icon(Icons.broken_image, size: 80, color: Colors.grey)),
            ),
          ),
          const SizedBox(height: 30),
          
          // State Güncelleme (setState)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Kataloğu Beğendiniz mi? ', style: TextStyle(fontSize: 16)),
              IconButton(
                icon: Icon(
                  _isBannerLiked ? Icons.favorite : Icons.favorite_border,
                  color: _isBannerLiked ? Colors.red : Colors.grey,
                  size: 30,
                ),
                onPressed: () {
                  setState(() {
                    _isBannerLiked = !_isBannerLiked;
                  });
                },
              ),
            ],
          ),
          
          const SizedBox(height: 40),
          
          // Sayfa Geçişi
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pushNamed(context, '/products');
            },
            icon: const Icon(Icons.shopping_bag),
            label: const Padding(
              padding: EdgeInsets.all(12.0),
              child: Text('Ürün Listesini Görüntüle', style: TextStyle(fontSize: 18)),
            ),
          ),
        ],
      ),
    );
  }
}