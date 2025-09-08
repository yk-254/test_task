import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/usecases/filter_products.dart';
import '../../domain/usecases/search_products.dart';
import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository repository;

  ProductBloc(this.repository) : super(const ProductState()) {
    on<LoadProducts>(_onLoad);
    on<FilterByCategory>(_onFilter);
    on<SearchProducts>(_onSearch);
  }

  Future<void> _onLoad(LoadProducts event, Emitter<ProductState> emit) async {
    emit(state.copyWith(loading: true));
    final products = await repository.fetchProducts();
    emit(state.copyWith(products: products, filtered: products, loading: false));
  }

  void _onFilter(FilterByCategory event, Emitter<ProductState> emit) {
    final cat = event.category;
    if (cat == null || cat.isEmpty) {
      emit(state.copyWith(filtered: state.products));
    } else {
      final list = state.products.where((p) => p.category == cat).toList();
      emit(state.copyWith(filtered: list));
    }
  }

  void _onSearch(SearchProducts event, Emitter<ProductState> emit) {
    final q = event.query.toLowerCase();
    final list = state.products.where((p) => p.name.toLowerCase().contains(q) || p.description.toLowerCase().contains(q)).toList();
    emit(state.copyWith(filtered: list));
  }
}
