import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/product.dart';

// Bu sınıf, gerçek bir API'den veri çekmeyi SİMÜLE eder.
// Gerçek hayatta http.get(url) ile sunucudan gelecek olan JSON,
// burada projenin içine gömülü bir dosyadan (assets/data/products.json) okunuyor.
class ProductService {
  static Future<List<Product>> loadProducts() async {
    // 1. Adım: JSON dosyasını metin (String) olarak oku
    final String jsonString =
        await rootBundle.loadString('assets/data/products.json');

    // 2. Adım: Metni Dart'ın anlayacağı bir listeye çevir (decode)
    final List<dynamic> jsonList = jsonDecode(jsonString);

    // 3. Adım: Listedeki her bir JSON öğesini Product nesnesine dönüştür
    return jsonList.map((item) => Product.fromJson(item)).toList();
  }
}