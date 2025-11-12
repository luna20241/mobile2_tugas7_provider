import 'package:flutter/material.dart';
import 'package:tugas5/detail_page.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Produk',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Product {
  final String name;
  final String image;
  final String description;

  Product({
    required this.name,
    required this.image,
    required this.description,
  });
}

class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);

  final List<Product> products = [
    Product(
      name: 'Samsung Galaxy S23',
      image: 'assets/images/samsung_s23.webp',
      description:
          'Flagship Samsung: Dynamic AMOLED 6.1\", 120Hz, SoC high-end, kamera 50MP. Cocok untuk foto & performa tinggi.',
    ),
    Product(
      name: 'iPhone 17',
      image: 'assets/images/iphone17.webp',
      description:
          'iPhone 17 dengan chipset terbaru A-series, desain ergonomis, ecosistem iOS yang stabil dan dukungan update panjang.',
    ),
    Product(
      name: 'vivo Y55s',
      image: 'assets/images/vivo Y55s.webp',
      description:
          'vivo Y55s: value-for-money. Layar AMOLED 90Hz, kamera 64MP, baterai 5000mAh, performa solid di kelas menengah.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Produk'),
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: ListTile(
              contentPadding: const EdgeInsets.all(8),
              leading: SizedBox(
                width: 100,
                height: 80,
                child: Image.asset(
                  p.image,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[200],
                      alignment: Alignment.center,
                      child: const Icon(Icons.broken_image),
                    ); // <- pastikan koma di akhir ekspresi widget
                  },
                ),
              ),
              title: Text(p.name),
              subtitle: Text(
                p.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(
                      name: p.name,
                      imagePath: p.image,
                      description: p.description,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}