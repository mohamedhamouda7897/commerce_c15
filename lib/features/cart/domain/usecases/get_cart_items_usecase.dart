import 'package:dartz/dartz.dart';
import 'package:ecommerce_c15_str/core/error/failures.dart';
import 'package:ecommerce_c15_str/features/cart/data/models/add_to_cart_request.dart';
import 'package:ecommerce_c15_str/features/cart/data/models/cart_count_response.dart';
import 'package:ecommerce_c15_str/features/cart/domain/entity/cart_entity.dart';
import 'package:ecommerce_c15_str/features/cart/domain/repo/cart_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetCartItemsUseCase {
  CartRepo repo;

  GetCartItemsUseCase(this.repo);

  Future<Either<CommerceFailure, CartCountResponse>> call() =>
      repo.getCartItems();
}
