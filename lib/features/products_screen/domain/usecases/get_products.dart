import 'package:dartz/dartz.dart';
import 'package:ecommerce_c15_str/core/error/failures.dart';
import 'package:ecommerce_c15_str/features/products_screen/data/models/products_response.dart';
import 'package:ecommerce_c15_str/features/products_screen/domain/repo/products_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProductsUseCase {
  ProductsRepo repo;

  GetProductsUseCase(this.repo);

  Future<Either<CommerceFailure, ProductsResponse>> call(String id) =>
      repo.getProducts(id);
}
