import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:test_task/main.dart';
import 'package:test_task/features/carts/data/data_source/cart_local_data_source.dart';
import 'package:test_task/features/carts/data/repositories/cart_repository_impl.dart';
import 'package:test_task/features/products/domain/entities/product.dart';
import 'package:test_task/features/products/domain/repositories/product_repository.dart';

class MockProductRepository extends ProductRepository {
  @override
  Future<List<Product>> fetchProducts() async {
    return [
      Product(
        id: '1',
        name: 'Espresso',
        description: 'Strong coffee shot',
        price: 3.5,
        category: 'Espresso',
        imageUrl: '',   
      ),
      Product(
        id: '2',
        name: 'Cold Brew',
        description: 'Smooth cold brew',
        price: 3.5,
        category: 'Cold Drinks',
        imageUrl: '', 
      ),
    ];
  }
}

class FakeNetworkImage extends StatelessWidget {
  final double? width;
  final double? height;
  const FakeNetworkImage({this.width, this.height, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 100,
      height: height ?? 100,
      color: Colors.grey,
    );
  }
}

void main() {
  testWidgets('Cafe App loads menu page and shows products', (WidgetTester tester) async {
    final cartRepository = CartRepository(CartLocalDataSourceImpl());
    final productRepository = MockProductRepository();

    await tester.pumpWidget(
      MyApp(
        productRepository: productRepository,
        cartRepository: cartRepository,
      ),
    );

    await tester.pump(); 

    expect(find.text('Cafe Menu'), findsOneWidget);

    expect(find.byType(FloatingActionButton), findsOneWidget);

    expect(find.byType(ListView), findsWidgets);

    expect(find.text('Espresso'), findsWidgets);
    expect(find.text('Cold Brew'), findsWidgets);
  });
}
