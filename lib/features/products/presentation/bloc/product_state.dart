import 'package:equatable/equatable.dart';

import '../../../../main.dart';
import '../../domain/entities/product.dart';

class ProductState extends Equatable {
  final List<Product> products;
  final List<Product> filtered;
  final bool loading;

  const ProductState({
    this.products = const [],
    this.filtered = const [],
    this.loading = false,
  });

  ProductState copyWith({
    List<Product>? products,
    List<Product>? filtered,
    bool? loading,
  }) {
    return ProductState(
      products: products ?? this.products,
      filtered: filtered ?? this.filtered,
      loading: loading ?? this.loading,
    );
  }

  @override
  List<Object?> get props => [products, filtered, loading];
}
