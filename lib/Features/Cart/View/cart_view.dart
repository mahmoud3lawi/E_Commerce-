import 'package:e_commerce/Features/Cart/CartCubit/cart_cubit.dart';
import 'package:e_commerce/Features/Cart/CartCubit/cart_state.dart';
import 'package:e_commerce/Features/Cart/widgets/cart_item.dart';
import 'package:e_commerce/Features/Cart/widgets/cart_summary.dart';
import 'package:e_commerce/Features/Payment/View/payment_view.dart';
import 'package:e_commerce/shared/custom_button.dart';
import 'package:e_commerce/shared/custom_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return 
     
       Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: theme.appBarTheme.foregroundColor,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Center(
            child: CustomText(
              text: 'cartTitle'.tr(),
              textColor: theme.appBarTheme.foregroundColor,
              size: 20,
              weight: FontWeight.bold,
            ),
          ),
        ),
        body: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            if (state is CartLoading) {
              return Center(
                child: CircularProgressIndicator(
                  color: theme.colorScheme.primary,
                ),
              );
            }

            else if (state is CartFailure) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: CustomText(
                    text: state.errorMessage,
                    size: 16,
                  ),
                ),
              );
            }

            else if (state is CartSuccess) {
              if (state.cartItems.isEmpty) {
                return Center(
                  child: CustomText(
                    text: 'cartEmpty'.tr(),
                    size: 18,
                  ),
                );
              }

              return Padding(
                padding: const EdgeInsets.all(16),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: state.cartItems.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 1,
                          childAspectRatio: 2.9,
                          mainAxisSpacing: 10,
                        ),
                        itemBuilder: (context, index) {
                          final item = state.cartItems[index];
                          return CartItem(
                            thumbnail: item.thumbnail,
                            title: item.title,
                            price: item.price,
                            quantity: item.quantity,
                            total: item.totalPrice,
                          );
                        },
                      ),

                      const Gap(20),

                      CartSummary(
                        label: 'quant'.tr(),
                        value: state.summary.totalQuantity.toString(),
                      ),
                      CartSummary(
                        label: 'subTotal'.tr(),
                        value:
                            '${state.summary.discountedTotal.toStringAsFixed(2)} \$',
                      ),
                      CartSummary(
                        label: 'total'.tr(),
                        value:
                            '${state.summary.total.toStringAsFixed(2)} \$',
                      ),

                      const Gap(30),

                      CustomButton(
                        text: 'cartButton'.tr(),
                        ontap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const PaymentView(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      
    );
  }
}
