import '../../../../main.dart';
import '../entities/product.dart';

class ProductRepository {
  // Mock data
  final List<Product> _products = [
    Product(
      id: 'p1',
      name: 'Espresso',
      description: 'Rich and bold espresso shot.',
      price: 2.5,
      imageUrl: 'https://picsum.photos/seed/espresso/600/400',
      category: 'Espresso',
    ),
    Product(
      id: 'p2',
      name: 'Cold Brew',
      description: 'Smooth cold brew coffee.',
      price: 3.5,
      imageUrl: 'https://picsum.photos/seed/coldbrew/600/400',
      category: 'Cold Drinks',
    ),
    Product(
      id: 'p3',
      name: 'Pour Over',
      description: 'Handcrafted pour-over coffee.',
      price: 4.0,
      imageUrl: 'https://picsum.photos/seed/pourover/600/400',
      category: 'Brewed Coffee',
    ),
    Product(
      id: 'p4',
      name: 'Iced Latte',
      description: 'Iced latte with milk.',
      price: 4.5,
      imageUrl: 'https://picsum.photos/seed/icedlatte/600/400',
      category: 'Cold Drinks',
    ),
  ];

  Future<List<Product>> fetchProducts() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _products;
  }
}