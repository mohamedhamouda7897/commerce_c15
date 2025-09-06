import 'package:dartz/dartz.dart';
import 'package:ecommerce_c15_str/core/error/failures.dart';
import 'package:ecommerce_c15_str/features/main_layout/home/data/models/category_model.dart';

abstract class HomeRepo {
  Future<Either<CommerceFailure, CategoryModel>> getCategories();
}
