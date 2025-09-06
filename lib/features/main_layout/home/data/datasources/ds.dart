import 'package:ecommerce_c15_str/core/network/commerce_client.dart';
import 'package:ecommerce_c15_str/di.dart';
import 'package:ecommerce_c15_str/features/main_layout/home/data/models/category_model.dart';
import 'package:injectable/injectable.dart';

abstract class HomeDs {
  Future<CategoryModel> getCategories();
}

@Injectable(as: HomeDs)
class HomeDsImpl implements HomeDs {
  @override
  Future<CategoryModel> getCategories() {
    try {
      return getIt<CommerceClient>().getCategories();
    } catch (e) {
      rethrow;
    }
  }
}
