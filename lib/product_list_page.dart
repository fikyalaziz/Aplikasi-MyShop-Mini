import 'package:flutter/material.dart';
import 'product_detail_page.dart';

class ProductListPage extends StatelessWidget {
  final String category;

  ProductListPage({required this.category});

  final Map<String, List<Map<String, dynamic>>> productByCategory = {
    "Makanan": [
      {
        "name": "Nasi Mekar",
        "price": 15000,
        "icon": Icons.rice_bowl,
        "description": "Nasi Goreng yang digoreng sangat Lezat dan Mengembang."
      },
      {
        "name": "Burger",
        "price": 17000,
        "icon": Icons.lunch_dining,
        "description": "Burger Spesial khas Wonoayu yang Mengenyangkan."
      },
      {
        "name": "Ayam Spicy",
        "price": 27000,
        "icon": Icons.restaurant,
        "description": "Ayam Krispy yang sangat Pedas."
      },
    ],
    "Minuman": [
      {
        "name": "Es Teh",
        "price": 5000,
        "icon": Icons.local_cafe,
        "description": "Es Teh yang sangat segar dan harum."
      },
      {
        "name": "Kopi Susu",
        "price": 7000,
        "icon": Icons.coffee,
        "description":
            "Kopi Susu ciri Khas Wonoayu yang bercampur dengan Rempah Spesial."
      },
      {
        "name": "Susu Sapi",
        "price": 9000,
        "icon": Icons.local_drink,
        "description":
            "Susu segar yang baru saja diperas langsung dari sapi terpilih."
      },
    ],
    "Elektronik": [
      {
        "name": "TV 27inc\"",
        "price": 10000000,
        "icon": Icons.tv,
        "description":
            "TV super Mega yang membuat anda merasa berada didalamnya."
      },
      {
        "name": "Laptop",
        "price": 7300000,
        "icon": Icons.laptop,
        "description":
            "Laptop super kencang yang sangat berfungsi untuk dipergunakan kebutuhan Pekerjaan dsb."
      },
      {
        "name": "Headset",
        "price": 283000,
        "icon": Icons.headphones,
        "description":
            "Headseat kedap suara, super bass yang membuat anda terlena didalamnya."
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    final products = productByCategory[category] ?? [];

    return Scaffold(
      appBar: AppBar(title: Text("Kategori: $category")),
      body: GridView.builder(
        padding: EdgeInsets.all(10),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 4 / 5,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailPage(
                    name: p["name"],
                    price: p["price"],
                    icon: p["icon"],
                    description: p["description"],
                  ),
                ),
              );
            },
            child: Card(
              elevation: 3,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(p["icon"], size: 50),
                  SizedBox(height: 10),
                  Text(p["name"]),
                  SizedBox(height: 5),
                  Text("Rp ${p["price"]}"),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
