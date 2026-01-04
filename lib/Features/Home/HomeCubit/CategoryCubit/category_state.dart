import 'package:e_commerce/Features/Home/data/category_model.dart';

abstract class CategoriesState {}

class CategoriesInitial extends CategoriesState {}

class CategoriesLoading extends CategoriesState {}

class CategoriesSuccess extends CategoriesState {
  final List<CategoryModel> categories;
  CategoriesSuccess(this.categories);
}

class CategoriesFailure extends CategoriesState {
  final String errorMessage;
  CategoriesFailure(this.errorMessage);
}