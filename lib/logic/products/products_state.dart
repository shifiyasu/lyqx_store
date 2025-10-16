part of 'products_cubit.dart';

abstract class ProductsState {}

class ProductInitial extends ProductsState {}

class ProductLoading extends ProductsState {}

class ProductsLoaded extends ProductsState {
  final List<Product> products;
  ProductsLoaded(this.products);
}

class ProductError extends ProductsState {
  final String message;
  ProductError(this.message);
}
