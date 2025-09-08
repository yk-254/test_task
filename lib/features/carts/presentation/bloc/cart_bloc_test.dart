import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import '../../../products/domain/entities/product.dart';
import '../../data/repositories/cart_repository_impl.dart';
import '../../domain/entities/cart_item.dart';
import 'cart_bloc.dart';
import 'cart_event.dart';
import 'cart_state.dart';

void main() {
  group('CartBloc', () {
    late CartBloc cartBloc;
    late CartRepository repository;

    final testProduct = Product(
      id: '1',
      name: 'Espresso',
      price: 3.5,
      imageUrl: 'espresso.png',
      description: 'Strong coffee shot',
      category: 'Espresso',
    );

    setUp(() {
      repository = CartRepository.test(); 
      cartBloc = CartBloc(repository);
    });

    tearDown(() {
      cartBloc.close();
    });

    blocTest<CartBloc, CartState>(
      'افزودن محصول جدید به سبد خرید',
      build: () => cartBloc,
      act: (bloc) => bloc.add(AddToCart(testProduct)),
      expect: () => [
        CartState(
          items: [
            CartItem(
              productId: '1',
              name: 'Espresso',
              price: 3.5,
              quantity: 1,
            )
          ],
        )
      ],
    );

    blocTest<CartBloc, CartState>(
      'افزودن دوباره همان محصول، باید تعداد افزایش یابد',
      build: () => cartBloc,
      act: (bloc) {
        bloc.add(AddToCart(testProduct));
        bloc.add(AddToCart(testProduct));
      },
      expect: () => [
        CartState(
          items: [
            CartItem(
              productId: '1',
              name: 'Espresso',
              price: 3.5,
              quantity: 1,
            )
          ],
        ),
        CartState(
          items: [
            CartItem(
              productId: '1',
              name: 'Espresso',
              price: 3.5,
              quantity: 2,
            )
          ],
        ),
      ],
    );

    blocTest<CartBloc, CartState>(
      'حذف محصول از سبد خرید',
      build: () => cartBloc,
      seed: () => CartState(
        items: [
          CartItem(
            productId: '1',
            name: 'Espresso',
            price: 3.5,
            quantity: 2,
          )
        ],
      ),
      act: (bloc) => bloc.add(RemoveFromCart('1')),
      expect: () => [
        const CartState(items: []),
      ],
    );

    blocTest<CartBloc, CartState>(
      'کاهش تعداد محصول (ChangeQuantity -1)',
      build: () => cartBloc,
      seed: () => CartState(
        items: [
          CartItem(
            productId: '1',
            name: 'Espresso',
            price: 3.5,
            quantity: 2,
          )
        ],
      ),
      act: (bloc) => bloc.add(ChangeQuantity('1', -1)),
      expect: () => [
        CartState(
          items: [
            CartItem(
              productId: '1',
              name: 'Espresso',
              price: 3.5,
              quantity: 1,
            )
          ],
        ),
      ],
    );

    blocTest<CartBloc, CartState>(
      'کاهش تعداد محصول تا صفر باید حذف شود',
      build: () => cartBloc,
      seed: () => CartState(
        items: [
          CartItem(
            productId: '1',
            name: 'Espresso',
            price: 3.5,
            quantity: 1,
          )
        ],
      ),
      act: (bloc) => bloc.add(ChangeQuantity('1', -1)),
      expect: () => [
        const CartState(items: []),
      ],
    );
  });
}
