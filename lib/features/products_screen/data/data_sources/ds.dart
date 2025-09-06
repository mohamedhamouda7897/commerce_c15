import 'package:ecommerce_c15_str/core/network/commerce_client.dart';
import 'package:ecommerce_c15_str/di.dart';
import 'package:ecommerce_c15_str/features/products_screen/data/models/products_response.dart';
import 'package:injectable/injectable.dart';

abstract class ProdDs {
  Future<ProductsResponse> getProducts(String id);
}

@Injectable(as: ProdDs)
class ProdDSImpl implements ProdDs {
  @override
  Future<ProductsResponse> getProducts(String id) {
    try {
      return getIt<CommerceClient>().getProducts().catchError((obj) {
        print(obj.toString());
      });
    } catch (e) {
      print(e.toString());
      rethrow;
    }
  }
}
