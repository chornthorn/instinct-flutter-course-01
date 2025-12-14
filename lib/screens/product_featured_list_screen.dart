import 'package:flutter/material.dart';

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

class ProductFeaturedListScreen extends StatefulWidget {
  const ProductFeaturedListScreen({super.key});

  @override
  State<ProductFeaturedListScreen> createState() =>
      _ProductFeaturedListScreenState();
}

class _ProductFeaturedListScreenState extends State<ProductFeaturedListScreen> {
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

  final scrollController = ScrollController();

  bool hideAppBar = false;

  void _onScroll() {
    print(scrollController.offset);
    if (scrollController.offset > 200) {
      setState(() {
        hideAppBar = true;
      });
    } else {
      setState(() {
        hideAppBar = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: hideAppBar ? null : AppBar(title: Text('Product List')),
      // body: SingleChildScrollView(
      //   padding: EdgeInsets.all(16),
      //   child: Column(
      //     children: List.generate(products.length, (index) {
      //       return ProductCard(product: products[index]);
      //     }),
      //   ),
      // ),
      // body: SingleChildScrollView(
      //   scrollDirection: .horizontal,
      //   child: Row(
      //     children: List.generate(products.length, (index) {
      //       return ProductCard(product: products[index]);
      //     }),
      //   ),
      // ),
      body: ListView.builder(
        controller: scrollController,
        physics: BouncingScrollPhysics(),
        itemCount: products.length,
        itemBuilder: (context, index) {
          return ProductCard(product: products[index]);
        },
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
