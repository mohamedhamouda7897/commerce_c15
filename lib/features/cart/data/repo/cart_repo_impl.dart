import 'package:dartz/dartz.dart';
import 'package:ecommerce_c15_str/core/cache/cache_helper.dart';
import 'package:ecommerce_c15_str/core/error/failures.dart';
import 'package:ecommerce_c15_str/features/cart/data/datasource/ds.dart';
import 'package:ecommerce_c15_str/features/cart/data/models/add_to_cart_request.dart';
import 'package:ecommerce_c15_str/features/cart/data/models/cart_count_response.dart';
import 'package:ecommerce_c15_str/features/cart/domain/entity/cart_entity.dart';
import 'package:ecommerce_c15_str/features/cart/domain/repo/cart_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: CartRepo)
class CartRepoIMpl implements CartRepo {
  CartDS ds;

  CartRepoIMpl(this.ds);

  @override
  Future<Either<CommerceFailure, CartEntity>> addToCart(
    AddToCartRequest request,
  ) async {
    try {
      String token = CacheHelper.getString('token') ?? "";
      var result = await ds.addToCart(request, token);
      return Right(result);
    } catch (e) {
      return Left(GeneralFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<CommerceFailure, CartCountResponse>> getCartItems() async{
    try {
      String token = CacheHelper.getString('token') ?? "";
      var result = await ds.getCartItems( token);
      return Right(result);
    } catch (e) {
      return Left(GeneralFailure(message: e.toString()));
    }
  }


}
