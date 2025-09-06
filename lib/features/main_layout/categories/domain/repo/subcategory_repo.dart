import 'package:dartz/dartz.dart';
import 'package:ecommerce_c15_str/core/error/failures.dart';
import 'package:ecommerce_c15_str/features/main_layout/categories/data/models/sub_category_model.dart';
import 'package:ecommerce_c15_str/features/main_layout/categories/data/models/sub_category_response.dart';
import 'package:ecommerce_c15_str/features/main_layout/home/data/model/category_model.dart';

abstract class SubCategoryRepo {
  Future<Either<CommerceFailure, SubCategoryResponse>> getSubCategories(String id);
}
