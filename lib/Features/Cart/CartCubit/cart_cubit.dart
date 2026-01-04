import 'package:bloc/bloc.dart';
import 'package:e_commerce/Features/Cart/CartCubit/cart_state.dart';
import 'package:e_commerce/Features/Cart/data/cart_repo.dart';
import 'package:e_commerce/Features/Cart/data/cart_model.dart';
import 'package:e_commerce/Features/Cart/data/cart_summary_model.dart';
import 'package:e_commerce/Core/network/api_error.dart'; 


class CartCubit extends Cubit<CartState> {
  // 1. Rename the field to start with a lowercase letter (cartRepo)
  final CartRepo cartRepo; 
  
  // 2. Rename the constructor parameter (cartRepo)
  CartCubit(this.cartRepo) : super(CartInitial());

  Future<void> getCarts() async {
    emit(CartLoading());
    try {
      // 3. Use the corrected field name (cartRepo) to call the method
      final res = await cartRepo.getCartDetails(); 

      final List<CartModel> cartItems = res['items'] as List<CartModel>;
      final CartSummaryModel summary = res['summary'] as CartSummaryModel;

      // Assuming CartSuccess is the correct state name
      emit(CartSuccess(cartItems: cartItems, summary: summary));

    } catch (e) {
      String errorMessage = 'Failed to load cart.';
      if (e is ApiError) {
        errorMessage = e.message;
      }
      // Assuming CartFailure or CartError is the correct state name
      emit(CartFailure(errorMessage: errorMessage)); 
    }
  }
}