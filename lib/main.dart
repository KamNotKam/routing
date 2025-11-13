import 'package:flutter/material.dart';
import 'detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Navigasi Flutter',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  
  @override
  Widget build(BuildContext context) {
    // Tambahkan 1 merek baru: Xiaomi Mi 13
    final List<Map<String, String>> products = [
      {
        'name': 'Laptop Pro',
        'image': 'assets/laptop.jpg',
        'description': 'Laptop Pro dengan performa tinggi dan desain tipis elegan.'
      },
      {
        'name': 'Smartphone X',
        'image': 'assets/smartphone.webp',
        'description': 'Smartphone X dengan kamera ultra HD dan layar OLED 120Hz.'
      },
      {
        'name': 'Headphone Air',
        'image': 'assets/headphone.jpg',
        'description': 'Headphone Air dengan suara jernih dan konektivitas Bluetooth 5.3.'
      },
      {
        'name': 'Xiaomi Mi 13',
        'image': 'assets/xiaomi.jpeg',
        'description': 'Xiaomi Mi 13 dengan Snapdragon 8 Gen 2 dan kamera Leica profesional.'
      },
    ];
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Produk'),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            leading: Image.asset(
              product['image']!,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            title: Text(product['name']!),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(
                    itemTitle: product['name']!,
                    imagePath: product['image']!,
                    description: product['description']!,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
