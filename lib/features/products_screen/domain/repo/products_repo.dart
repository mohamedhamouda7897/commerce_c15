import 'package:dartz/dartz.dart';
import 'package:ecommerce_c15_str/core/error/failures.dart';
import 'package:ecommerce_c15_str/features/products_screen/data/models/product_model.dart';
import 'package:ecommerce_c15_str/features/products_screen/data/models/products_response.dart';

abstract class ProductsRepo{


 Future<Either<CommerceFailure,ProductsResponse>> getProducts(id);
}