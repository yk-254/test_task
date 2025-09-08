import 'package:equatable/equatable.dart';
import '../../domain/entities/cart_item.dart';

class CartState extends Equatable {
  final List<CartItem> items;
  const CartState({this.items = const []});

  double get total => items.fold(0.0, (s, i) => s + i.price * i.quantity);

  @override
  List<Object?> get props => [items];
}
