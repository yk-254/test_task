import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../carts/presentation/bloc/cart_bloc.dart';
import '../../../carts/presentation/bloc/cart_event.dart';
import '../../domain/entities/product.dart';
import '../pages/product_detail_page.dart';

class ProductItem extends StatelessWidget {
  final Product product;
  const ProductItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: CachedNetworkImage(
            imageUrl: product.imageUrl,
            width: 72,
            height: 72,
            fit: BoxFit.cover,
            placeholder: (_, __) => const SizedBox(width: 72, height: 72, child: Center(child: CircularProgressIndicator())),
          ),
        ),
        title: Text(product.name),
        subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
        trailing: ElevatedButton(
          child: const Text('Add'),
          onPressed: () {
            context.read<CartBloc>().add(AddToCart(product));
            final snack = SnackBar(content: Text('${product.name} added to cart'));
            ScaffoldMessenger.of(context).showSnackBar(snack);
          },
        ),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailPage(product: product))),
      ),
    );
  }
}
