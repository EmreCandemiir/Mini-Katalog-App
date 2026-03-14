import 'dart:convert';
import 'dart:io'; // Dış paket kullanmadan HTTP isteği yapmak için
import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  List<Product> _products = [];
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _fetchProductsFromApi();
  }

  // API'den JSON çekme işlemi (dart:io kullanarak)
  // API'den JSON çekme işlemi (dart:io kullanarak)
  Future<void> _fetchProductsFromApi() async {
    try {
      final url = Uri.parse('https://wantapi.com/products.php');
      final request = await HttpClient().getUrl(url);
      final response = await request.close();

      if (response.statusCode == 200) {
        final jsonString = await response.transform(utf8.decoder).join();
        final dynamic decodedData = json.decode(jsonString); // Gelen veriyi dinamik alıyoruz
        
        List<dynamic> jsonResponse = [];

        // Gelen veri doğrudan bir liste mi? [...]
        if (decodedData is List) {
          jsonResponse = decodedData;
        } 
        // Gelen veri bir Map (Sözlük) mü? {...}
        else if (decodedData is Map<String, dynamic>) {
          // Eğer API veriyi "data", "products" gibi bir key içinde gönderiyorsa onu bulalım
          if (decodedData.containsKey('data') && decodedData['data'] is List) {
            jsonResponse = decodedData['data'];
          } else if (decodedData.containsKey('products') && decodedData['products'] is List) {
            jsonResponse = decodedData['products'];
          } else {
            // Key ismini bilmiyorsak, Map içindeki ilk Listeyi otomatik bul
            jsonResponse = decodedData.values.firstWhere(
              (value) => value is List, 
              orElse: () => [],
            );
          }
        }
        
        setState(() {
          _products = jsonResponse.map((data) => Product.fromJson(data)).toList();
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = 'Sunucu hatası: ${response.statusCode}';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'İnternet bağlantınızı kontrol edin veya API yanıt vermiyor.';
        _isLoading = false;
      });
      debugPrint("API Çekme Hatası: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ürünlerimiz')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _errorMessage.isNotEmpty
              ? Center(child: Text(_errorMessage, style: const TextStyle(color: Colors.red)))
              : _products.isEmpty
                  ? const Center(child: Text('Gösterilecek ürün bulunamadı.'))
                  : GridView.builder(
                      padding: const EdgeInsets.all(12),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.75, // Kart oranı
                      ),
                      itemCount: _products.length,
                      itemBuilder: (context, index) {
                        final product = _products[index];
                        return GestureDetector(
                          onTap: () {
                            // Route Arguments kullanımı
                            Navigator.pushNamed(
                              context,
                              '/product_detail',
                              arguments: product,
                            );
                          },
                          child: Card(
                            elevation: 4,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                    child: Image.network(
                                      product.imageUrl,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 50),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        product.name,
                                        style: const TextStyle(fontWeight: FontWeight.bold),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${product.price} TL',
                                        style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
    );
  }
}