import 'package:e_commerce/Features/Home/HomeCubit/CategoryCubit/category_state.dart';
import 'package:e_commerce/Features/Home/data/category_model.dart';
import 'package:e_commerce/Features/Home/data/product_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  final ProductRepo productRepo;

  CategoriesCubit(this.productRepo) : super(CategoriesInitial());

  Future<void> getCategories() async {
    emit(CategoriesLoading());
    try {
      final res = await productRepo.getCategory();
      
      final List<CategoryModel> categoriesWithAll = [
        CategoryModel(slug: 'all', name: 'All', image: ''),
        ...res,
      ];
      
      emit(CategoriesSuccess(categoriesWithAll));
    } catch (e) {
      emit(CategoriesFailure(e.toString()));
    }
  }
}