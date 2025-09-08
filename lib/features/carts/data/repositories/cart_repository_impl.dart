import '../../domain/entities/cart_item.dart';
import '../data_source/cart_local_data_source.dart';

class CartRepository {
  final CartLocalDataSource localDataSource;

  CartRepository(this.localDataSource);

  CartRepository.test() : localDataSource = _FakeCartLocalDataSource();

  Future<void> saveCart(List<CartItem> items) => localDataSource.saveCart(items);

  Future<List<CartItem>> loadCart() => localDataSource.loadCart();
}

class _FakeCartLocalDataSource implements CartLocalDataSource {
  List<CartItem> storage = [];

  @override
  Future<List<CartItem>> loadCart() async => storage;

  @override
  Future<void> saveCart(List<CartItem> items) async {
    storage = items;
  }
}
