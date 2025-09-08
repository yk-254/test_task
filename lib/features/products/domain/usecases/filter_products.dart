import '../../presentation/bloc/product_event.dart';

class FilterByCategory extends ProductEvent {
  final String? category; // null means all
  FilterByCategory(this.category);
  @override
  List<Object?> get props => [category];
}