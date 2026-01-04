import 'package:e_commerce/Features/Home/data/product_model.dart';

abstract class ProductsState {}

class ProductsInitial extends ProductsState {
  final String selectedCategorySlug;
  ProductsInitial({this.selectedCategorySlug = 'all'});
}

class ProductsLoading extends ProductsState {
  final bool isSearch;
  ProductsLoading({this.isSearch = false});
}

class ProductsSuccess extends ProductsState {
  final List<ProductModel> products;
  final String? selectedCategorySlug;
  final bool isSearch;
  
  ProductsSuccess(this.products, {this.selectedCategorySlug, this.isSearch = false});
}

class ProductsFailure extends ProductsState {
  final String errorMessage;
  final bool isSearch;
  ProductsFailure(this.errorMessage, {this.isSearch = false});
}