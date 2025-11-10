import 'package:flutter/material.dart';
import 'detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Navigation Flutter",
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Daftar produk dengan data lengkap
    final List<Map<String, String>> products = [
      {
        'name': 'Laptop',
        'image': 'https://images.unsplash.com/photo-1667940903819-9319fe82949f?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTB8fGxhcHRvcCUyMG1hY2Jvb2t8ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&q=60&w=500',
        'description': 'MacBook merupakan laptop premium dari Apple yang menggabungkan desain elegan, performa tinggi, dan efisiensi luar biasa. Ditenagai oleh chip Apple Silicon yang cepat dan hemat daya, MacBook mampu menjalankan berbagai tugas berat seperti desain grafis, pengeditan video, hingga pemrograman dengan mulus.'
      },
      {
        'name': 'HP',
        'image': 'https://images.unsplash.com/photo-1592286927505-1def25115558?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8aSUyMHBob25lfGVufDB8fDB8fHww&auto=format&fit=crop&q=60&w=500',
        'description': 'iPhone adalah smartphone premium dari Apple dengan desain elegan, performa cepat, dan kamera berkualitas tinggi. Ditenagai chip A-Series terbaru, iPhone menawarkan pengalaman mulus, layar jernih Super Retina XDR, serta sistem iOS yang aman dan mudah digunakan.'
      },
      {
        'name': 'TV',
        'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRHQR3XHlJ5997j9biqao3yHSb0tdhlvFF9kw&s',
        'description': 'Smart TV dengan resolusi 4K dan suara jernih untuk hiburan keluarga.'
      },
      {
        'name': 'Kamera',
        'image': 'https://images.unsplash.com/photo-1495707902641-75cac588d2e9?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTR8fEthbWVyYXxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&q=60&w=500',
        'description': 'Kamera Canon menawarkan kualitas gambar tajam dan warna alami. Dilengkapi fitur autofocus cepat, sensor canggih, dan desain ergonomis, cocok untuk pemula hingga fotografer profesional.'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Produk"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            leading: Image.network(
              product['image']!,
              width: 60,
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
                    imageUrl: product['image']!,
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
