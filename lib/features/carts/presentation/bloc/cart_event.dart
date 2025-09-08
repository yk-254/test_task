import 'package:equatable/equatable.dart';

import '../../../products/domain/entities/product.dart';

abstract class CartEvent extends Equatable {
  @override
  List<Object?> get props => [];
}
class AddToCart extends CartEvent {
  final Product product;
  AddToCart(this.product);
  @override
  List<Object?> get props => [product];
}

class RemoveFromCart extends CartEvent {
  final String productId;
  RemoveFromCart(this.productId);
  @override
  List<Object?> get props => [productId];
}

class ChangeQuantity extends CartEvent {
  final String productId;
  final int delta; // +1 or -1
  ChangeQuantity(this.productId, this.delta);
  @override
  List<Object?> get props => [productId, delta];
}
class LoadCart extends CartEvent {}
