import 'package:ecommerce_c15_str/features/auth/data/models/auth_response_model.dart';
import 'package:ecommerce_c15_str/features/auth/data/models/login_request.dart';
import 'package:ecommerce_c15_str/features/auth/data/models/signup_request.dart';

abstract class AuthRemoteDS {
  Future<AuthResponseModel> login(LoginRequest request);
  Future<AuthResponseModel> signUp(SignupRequest request);
}
