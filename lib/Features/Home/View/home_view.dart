// ignore_for_file: avoid_print

import 'package:e_commerce/Features/Cart/View/cart_view.dart';
import 'package:e_commerce/Features/Home/HomeCubit/CategoryCubit/category_cubit.dart';
import 'package:e_commerce/Features/Home/HomeCubit/CategoryCubit/category_state.dart';
import 'package:e_commerce/Features/Home/HomeCubit/ProductCubit/product_cubit.dart';
import 'package:e_commerce/Features/Home/HomeCubit/ProductCubit/product_state.dart';

import 'package:e_commerce/Features/Home/widgets/card_item.dart';
import 'package:e_commerce/Features/Home/widgets/search_field.dart';
import 'package:e_commerce/shared/custom_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final productsCubit = context.read<ProductsCubit>();
    context.read<CategoriesCubit>();
    final searchController = TextEditingController();

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          title: Center(
            child: CustomText(
              text: 'homeTitle'.tr(),
              size: 20,
              weight: FontWeight.bold,
              textColor: theme.appBarTheme.foregroundColor,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CartView()),
                );
              },
              icon: Icon(
                CupertinoIcons.cart,
                color: theme.appBarTheme.foregroundColor,
              ),
            ),
          ],
        ),

        body: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // 🔍 حقل البحث
                  SearchField(
                    controller: searchController,
                    onChanged: (q) =>
                        productsCubit.searchProductsWithDebounce(q),
                    onSearch: (q) =>
                        productsCubit.searchProductsWithDebounce(q),
                    isClearVisible: searchController.text.isNotEmpty,
                    onClear: () {
                      searchController.clear();
                      productsCubit.getAllProducts();
                    },
                  ),

                  const Gap(20),

                  // 📌 التصنيفات
                  BlocBuilder<ProductsCubit, ProductsState>(
                    builder: (context, productState) {
                      if (productState is ProductsSuccess &&
                          productState.isSearch == true) {
                        return const SizedBox.shrink();
                      }
                      if (productState is ProductsLoading &&
                          productState.isSearch == true) {
                        return const SizedBox.shrink();
                      }

                      // الكاتيجوريز تظهر فقط لو مفيش بحث
                      return BlocBuilder<CategoriesCubit, CategoriesState>(
                        builder: (context, state) {
                          if (state is CategoriesLoading) {
                            return const Center(
                              child: CupertinoActivityIndicator(),
                            );
                          } else if (state is CategoriesFailure) {
                            return CustomText(text: "catFail".tr(), size: 25);
                          } else if (state is CategoriesSuccess) {
                            final categories = state.categories;

                            // نجيب ال selected category لو مش في وضع البحث
                            String? selectedSlug;
                            if (productState is ProductsSuccess) {
                              selectedSlug = productState.selectedCategorySlug;
                            }

                            return SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: List.generate(categories.length, (i) {
                                  final c = categories[i];
                                  final isSelected = c.slug == selectedSlug;

                                  return GestureDetector(
                                    onTap: () {
                                      context
                                          .read<ProductsCubit>()
                                          .getProductsByCategory(c.slug);
                                    },
                                    child: AnimatedContainer(
                                      duration: const Duration(
                                        milliseconds: 300,
                                      ),
                                      margin: const EdgeInsets.only(right: 8),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? theme.colorScheme.primary
                                            : theme.colorScheme.surface,
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(
                                          color: theme.colorScheme.outline,
                                        ),
                                      ),
                                      child: CustomText(
                                        text: c.name,
                                        size: 15,
                                        weight: FontWeight.w600,
                                        textColor: isSelected
                                            ? theme.colorScheme.onPrimary
                                            : theme.colorScheme.onSurface,
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            );
                          }

                          return const SizedBox();
                        },
                      );
                    },
                  ),

                  const Gap(20),
                ]),
              ),
            ),

            // 📦 المنتجات
            BlocBuilder<ProductsCubit, ProductsState>(
              builder: (context, state) {
                if (state is ProductsLoading) {
                  return SliverFillRemaining(
                    child: Center(
                      child: CircularProgressIndicator(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  );
                } else if (state is ProductsFailure) {
                  return SliverFillRemaining(
                    child: Center(
                      child: CustomText(
                        text: 'proFail'.tr(),
                        size: 18,
                        textColor: theme.colorScheme.onSurface,
                      ),
                    ),
                  );
                } else if (state is ProductsSuccess) {
                  final products = state.products;

                  if (products.isEmpty) {
                    return SliverFillRemaining(
                      child: Center(
                        child: CustomText(
                          text: state.isSearch
                              ? 'searchF1'.tr()
                              : 'searchF2'.tr(),
                          size: 18,
                        ),
                      ),
                    );
                  }

                  return SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    sliver: SliverGrid.builder(
                      itemCount: products.length,
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 200,
                            mainAxisExtent: 280,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                          ),
                      itemBuilder: (context, i) {
                        final p = products[i];
                        return CardItem(
                          image: p.image,
                          title: p.title,
                          price: p.price,
                          rate: p.rate,
                        );
                      },
                    ),
                  );
                }

                return const SliverFillRemaining(child: SizedBox()); // fallback
              },
            ),

            const SliverToBoxAdapter(child: Gap(20)),
          ],
        ),
      ),
    );
  }
}
