import 'package:dartz/dartz.dart';
import 'package:ecommerce_c15_str/core/error/failures.dart';
import 'package:ecommerce_c15_str/features/main_layout/home/data/datasources/ds.dart';
import 'package:ecommerce_c15_str/features/main_layout/home/data/models/category_model.dart';
import 'package:ecommerce_c15_str/features/main_layout/home/domain/repo/home_repo.dart';

class HomeRepoImpl implements HomeRepo {
  HomeDs homeDs;

  HomeRepoImpl(this.homeDs);

  @override
  Future<Either<CommerceFailure, CategoryModel>> getCategories() async {
    try {
      var res = await homeDs.getCategories();
      return Right(res);
    } catch (e) {
      return Left(GeneralFailure(message: e.toString()));
    }
  }
}
