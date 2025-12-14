import 'package:flutter/material.dart';
import 'package:instinct_mobile/screens/product_featured_list_screen.dart';

import '../widgets/section_tile.dart';

class Product {
  final int id;
  final String name;
  final String imageUrl;
  final double price;

  Product({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
  });
}

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  List<Product> products = [
    Product(
      id: 1,
      name: 'Product 1',
      imageUrl: 'https://picsum.photos/200/300',
      price: 100,
    ),
    Product(
      id: 2,
      name: 'Product 2',
      imageUrl: 'https://picsum.photos/200/300',
      price: 200,
    ),
    Product(
      id: 3,
      name: 'Product 3',
      imageUrl: 'https://picsum.photos/200/300',
      price: 300,
    ),
    Product(
      id: 4,
      name: 'Product 4',
      imageUrl: 'https://picsum.photos/200/300',
      price: 400,
    ),
    Product(
      id: 5,
      name: 'Product 5',
      imageUrl: 'https://picsum.photos/200/300',
      price: 500,
    ),
    Product(
      id: 6,
      name: 'Product 6',
      imageUrl: 'https://picsum.photos/200/300',
      price: 600,
    ),
    Product(
      id: 7,
      name: 'Product 7',
      imageUrl: 'https://picsum.photos/200/300',
      price: 700,
    ),
    Product(
      id: 8,
      name: 'Product 8',
      imageUrl: 'https://picsum.photos/200/300',
      price: 800,
    ),
    Product(
      id: 9,
      name: 'Product 9',
      imageUrl: 'https://picsum.photos/200/300',
      price: 900,
    ),
    Product(
      id: 10,
      name: 'Product 10',
      imageUrl: 'https://picsum.photos/200/300',
      price: 1000,
    ),
    Product(
      id: 11,
      name: 'Product 11',
      imageUrl: 'https://picsum.photos/200/300',
      price: 1100,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product List')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            FeaturedProductsSection(products: products),
            SectionTileWidget(label: 'Popular Products', onTap: () {}),
            SingleChildScrollView(
              scrollDirection: .horizontal,
              child: Row(
                children: List.generate(products.length, (index) {
                  return ProductCard(product: products[index]);
                }),
              ),
            ),

            SectionTileWidget(label: 'New Products', onTap: () {}),
            SingleChildScrollView(
              scrollDirection: .horizontal,
              child: Row(
                children: List.generate(products.length, (index) {
                  return ProductCard(product: products[index]);
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      height: 350,
      child: Card(
        child: Column(
          children: [
            Image.network(product.imageUrl),
            Text(product.name),
            Text(product.price.toString()),
          ],
        ),
      ),
    );
  }
}

class FeaturedProductsSection extends StatelessWidget {
  final List<Product> products;
  const FeaturedProductsSection({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionTileWidget(
          label: "Featured Products",
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductFeaturedListScreen(),
              ),
            );
          },
        ),
        SingleChildScrollView(
          scrollDirection: .horizontal,
          child: Row(
            children: List.generate(products.length, (index) {
              return ProductCard(product: products[index]);
            }),
          ),
        ),
      ],
    );
  }
}
