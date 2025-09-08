import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/carts/data/data_source/cart_local_data_source.dart';
import 'features/carts/data/repositories/cart_repository_impl.dart';
import 'features/carts/presentation/bloc/cart_bloc.dart';
import 'features/carts/presentation/bloc/cart_event.dart';
import 'features/products/domain/repositories/product_repository.dart';
import 'features/products/presentation/bloc/product_bloc.dart';
import 'features/products/presentation/bloc/product_event.dart';
import 'features/products/presentation/pages/menu_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final cartRepository = CartRepository(CartLocalDataSourceImpl());
  final productRepository = ProductRepository();

  runApp(MyApp(
    productRepository: productRepository,
    cartRepository: cartRepository,
  ));
}

class MyApp extends StatelessWidget {
  final ProductRepository productRepository;
  final CartRepository cartRepository;

  const MyApp({
    super.key,
    required this.productRepository,
    required this.cartRepository,
  });

  factory MyApp.simple() {
    return MyApp(
      productRepository: ProductRepository(),
      cartRepository: CartRepository(CartLocalDataSourceImpl()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ProductBloc(productRepository)..add(LoadProducts()),
        ),
        BlocProvider(
          create: (_) => CartBloc(cartRepository)..add(LoadCart()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Cafe App',
        theme: ThemeData(primarySwatch: Colors.brown),
        home: const MenuPage(),
      ),
    );
  }
}
