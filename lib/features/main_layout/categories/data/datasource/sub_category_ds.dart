import 'package:ecommerce_c15_str/core/network/commerce_client.dart';
import 'package:ecommerce_c15_str/di.dart';
import 'package:ecommerce_c15_str/features/main_layout/categories/data/models/sub_category_model.dart';
import 'package:ecommerce_c15_str/features/main_layout/categories/data/models/sub_category_response.dart';
import 'package:ecommerce_c15_str/features/main_layout/home/data/model/category_model.dart';
import 'package:injectable/injectable.dart';

abstract class SubCategoryDS {
  Future<SubCategoryResponse> getSubCategory(String id);
}

@Injectable(as: SubCategoryDS)
class SubCategoryDSImpl implements SubCategoryDS {
  @override
  Future<SubCategoryResponse> getSubCategory(String id) {
    return getIt<CommerceClient>().getSubCategories(id);
  }
}
