import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../carts/presentation/bloc/cart_bloc.dart';
import '../../../carts/presentation/bloc/cart_state.dart';
import '../../../carts/presentation/pages/cart_page.dart';
import '../../domain/usecases/filter_products.dart';
import '../../domain/usecases/search_products.dart';
import '../bloc/product_bloc.dart';
import '../bloc/product_state.dart';
import '../widgets/product_item.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});
  @override
  State<MenuPage> createState() => _MenuPageState();
}
class _MenuPageState extends State<MenuPage> {
  String? selectedCategory;
  final searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cafe Menu'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartPage())),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: searchController,
              decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search...'),
              onChanged: (v) => context.read<ProductBloc>().add(SearchProducts(v)),
            ),
          ),
          SizedBox(
            height: 48,
            child: BlocBuilder<ProductBloc, ProductState>(builder: (context, state) {
              final cats = <String>{'All'};
              cats.addAll(state.products.map((e) => e.category));
              return ListView(
                scrollDirection: Axis.horizontal,
                children: cats.map((c) {
                  final isAll = c == 'All';
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6.0),
                    child: ChoiceChip(
                      label: Text(c),
                      selected: (isAll && (selectedCategory == null)) || (!isAll && selectedCategory == c),
                      onSelected: (_) {
                        setState(() {
                          selectedCategory = isAll ? null : c;
                        });
                        context.read<ProductBloc>().add(FilterByCategory(selectedCategory));
                      },
                    ),
                  );
                }).toList(),
              );
            }),
          ),
          Expanded(
            child: BlocBuilder<ProductBloc, ProductState>(builder: (context, state) {
              if (state.loading) return const Center(child: CircularProgressIndicator());
              if (state.filtered.isEmpty) return const Center(child: Text('No products'));
              return ListView.builder(
                itemCount: state.filtered.length,
                itemBuilder: (context, i) {
                  final p = state.filtered[i];
                  return ProductItem(product: p);
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: BlocBuilder<CartBloc, CartState>(builder: (context, cartState) {
        final totalItems = cartState.items.fold<int>(0, (s, i) => s + i.quantity);
        return FloatingActionButton.extended(
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartPage())),
          label: Text('Cart ($totalItems)'),
          icon: const Icon(Icons.shopping_cart),
        );
      }),
    );
  }
}
