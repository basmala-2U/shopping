class Product {
  final int id;
  final String name;
  final double price;
  final String imagePath;
  final String size;
  
  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imagePath,
    this.size = 'XL',
  });
}

List<Product> products = [
  Product(
    id: 1,
    name: 'Jacket Boucle',
    price: 72.59,
    imagePath: 'assets/images/photo1.png',
  ),
  Product(
    id: 2,
    name: 'Jacket Boucle',
    price: 72.59,
    imagePath: 'assets/images/photo2.png',
  ),
  Product(
    id: 3,
    name: 'Jacket Boucle',
    price: 72.59,
    imagePath: 'assets/images/photo3.png',
  ),
  Product(
    id: 4,
    name: 'Jacket Boucle',
    price: 72.59,
    imagePath: 'assets/images/photo4.png',
  ),
  Product(
    id: 5,
    name: 'Jacket Boucle',
    price: 72.59,
    imagePath: 'assets/images/photo5.png',
  ),
  Product(
    id: 6,
    name: 'Jacket Boucle',
    price: 72.59,
    imagePath: 'assets/images/photo6.png',
  ),
];
