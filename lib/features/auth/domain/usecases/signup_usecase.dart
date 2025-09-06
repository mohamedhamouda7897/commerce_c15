import 'package:dartz/dartz.dart';
import 'package:ecommerce_c15_str/core/error/failures.dart';
import 'package:ecommerce_c15_str/features/auth/data/models/auth_response_model.dart';
import 'package:ecommerce_c15_str/features/auth/data/models/login_request.dart';
import 'package:ecommerce_c15_str/features/auth/data/models/signup_request.dart';
import 'package:ecommerce_c15_str/features/auth/domain/repository/auth_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class SignUpUseCase {
  AuthRepo repo;

  SignUpUseCase(this.repo);

  Future<Either<CommerceFailure, AuthResponseModel>> call(
    SignupRequest request,
  ) {
    return repo.signUp(request);
  }
}
