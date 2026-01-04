import 'package:e_commerce/Features/Cart/data/cart_model.dart';
import 'package:e_commerce/Features/Cart/data/cart_summary_model.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartSuccess extends CartState {
  final List<CartModel> cartItems;
  final CartSummaryModel summary;

   CartSuccess({required this.cartItems,required this.summary});
  
}

class CartFailure extends CartState {
  final String errorMessage;

  CartFailure({required this.errorMessage});
}
