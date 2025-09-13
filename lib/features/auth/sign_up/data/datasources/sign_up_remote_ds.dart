import 'package:ecommerce_c15_str/features/auth/sign_up/data/models/sign_up_request.dart';
import 'package:ecommerce_c15_str/features/auth/sign_up/data/models/sign_up_response.dart';

abstract class SignUpRemoteDs {
  Future<SignUpResponse> signUp(SignUpRequest request);
}
