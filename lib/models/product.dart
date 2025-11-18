class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final String image;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.image,
  });
}

// Sample products
final sampleProducts = [
  Product(
    id: 1,
    title: 'Voxchime Clean',
    description: 'Clean ambient preset for worship leads.',
    price: 99.99,
    image: 'assets/images/product1.png',
  ),
  Product(
    id: 2,
    title: 'Vixchewy Lead',
    description: 'Crunchy lead tone for solos.',
    price: 129.99,
    image: 'assets/images/product2.png',
  ),
];
