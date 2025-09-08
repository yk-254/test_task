import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/cart_item.dart';
import 'cart_event.dart';
import 'cart_state.dart';
import '../../../products/domain/entities/product.dart';
import '../../data/repositories/cart_repository_impl.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartRepository repository;

  CartBloc(this.repository) : super(const CartState()) {
    on<LoadCart>(_onLoad);
    on<AddToCart>(_onAdd);
    on<RemoveFromCart>(_onRemove);
    on<ChangeQuantity>(_onChange);
  }

  Future<void> _onLoad(LoadCart event, Emitter<CartState> emit) async {
    final loaded = await repository.loadCart();
    emit(CartState(items: loaded));
  }

  Future<void> _onAdd(AddToCart event, Emitter<CartState> emit) async {
    final existing = state.items.where((i) => i.productId == event.product.id).toList();
    List<CartItem> items = List.from(state.items);
    if (existing.isEmpty) {
      items.add(CartItem(
        productId: event.product.id,
        name: event.product.name,
        price: event.product.price,
        quantity: 1,
      ));
    } else {
      items = items
          .map((i) => i.productId == event.product.id
              ? i.copyWith(quantity: i.quantity + 1)
              : i)
          .toList();
    }
    await repository.saveCart(items);
    emit(CartState(items: items));
  }

  Future<void> _onRemove(RemoveFromCart event, Emitter<CartState> emit) async {
    final items = state.items.where((i) => i.productId != event.productId).toList();
    await repository.saveCart(items);
    emit(CartState(items: items));
  }

  Future<void> _onChange(ChangeQuantity event, Emitter<CartState> emit) async {
    final items = state.items.map((i) {
      if (i.productId == event.productId) {
        final newQ = i.quantity + event.delta;
        return newQ > 0 ? i.copyWith(quantity: newQ) : null;
      }
      return i;
    }).whereType<CartItem>().toList();
    await repository.saveCart(items);
    emit(CartState(items: items));
  }
}
