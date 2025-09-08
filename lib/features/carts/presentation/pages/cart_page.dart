import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../main.dart';
import '../bloc/cart_bloc.dart';
import '../bloc/cart_event.dart';
import '../bloc/cart_state.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: BlocBuilder<CartBloc, CartState>(builder: (context, state) {
        if (state.items.isEmpty) return const Center(child: Text('Cart is empty'));
        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: state.items.length,
                itemBuilder: (context, i) {
                  final item = state.items[i];
                  return ListTile(
                    title: Text(item.name),
                    subtitle: Text('\$${item.price.toStringAsFixed(2)} x ${item.quantity}'),
                    leading: IconButton(onPressed: () => context.read<CartBloc>().add(ChangeQuantity(item.productId, -1)), icon: const Icon(Icons.remove)),
                    trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                      IconButton(onPressed: () => context.read<CartBloc>().add(ChangeQuantity(item.productId, 1)), icon: const Icon(Icons.add)),
                      IconButton(onPressed: () => context.read<CartBloc>().add(RemoveFromCart(item.productId)), icon: const Icon(Icons.delete)),
                    ]),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total', style: Theme.of(context).textTheme.titleLarge),
                  Text('\$${state.total.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleLarge),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: () => _showCheckout(context, state.total), child: const Text('Checkout')),
              ),
            )
          ],
        );
      }),
    );
  }

  void _showCheckout(BuildContext context, double total) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Checkout'),
        content: Text('Total: \$${total.toStringAsFixed(2)}\n\nThis is a demo — implement real checkout logic in your backend.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
        ],
      ),
    );
  }
}
