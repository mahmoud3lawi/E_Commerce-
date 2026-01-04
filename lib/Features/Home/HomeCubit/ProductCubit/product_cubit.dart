import 'dart:async';
import 'package:e_commerce/Features/Home/HomeCubit/ProductCubit/product_state.dart';
import 'package:e_commerce/Features/Home/data/product_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ProductRepo productRepo;
  Timer? _debounce;
  
  ProductsCubit(this.productRepo) : super(ProductsInitial());

  // دالة لجلب كل المنتجات
  Future<void> getAllProducts() async {
    emit(ProductsLoading());
    try {
      final res = await productRepo.getAllProduct();
      emit(ProductsSuccess(res, selectedCategorySlug: 'all'));
    } catch (e) {
      emit(ProductsFailure(e.toString()));
    }
  }

  // دالة لجلب المنتجات حسب التصنيف
  Future<void> getProductsByCategory(String slug) async {
    _cancelDebounce();
    
    // إعادة التحميل لجميع المنتجات إذا كان التصنيف هو 'all'
    if (slug == 'all') {
      return getAllProducts();
    }
    
    emit(ProductsLoading()); // إظهار مؤشر التحميل
    try {
      final res = await productRepo.getProductByCategory(slug);
      emit(ProductsSuccess(res, selectedCategorySlug: slug));
    } catch (e) {
      emit(ProductsFailure(e.toString()));
    }
  }

  // دالة البحث مع Debouncing
  void searchProductsWithDebounce(String query) {
    _cancelDebounce();

    if (query.isEmpty) {
      // إذا كان حقل البحث فارغاً، نعود لعرض كل المنتجات
      getAllProducts();
      return;
    }

    emit(ProductsLoading(isSearch: true)); // إظهار مؤشر التحميل في وضع البحث
    
    _debounce = Timer(const Duration(milliseconds: 300), () {
      _executeSearch(query);
    });
  }

  Future<void> _executeSearch(String query) async {
    try {
      final res = await productRepo.search(query);
      emit(ProductsSuccess(res, isSearch: true));
    } catch (e) {
      emit(ProductsFailure(e.toString(), isSearch: true));
    }
  }
  
  void _cancelDebounce() {
    if (_debounce?.isActive ?? false) {
      _debounce!.cancel();
    }
  }

  @override
  Future<void> close() {
    _cancelDebounce();
    return super.close();
  }
}