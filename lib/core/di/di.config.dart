// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/auth/login/data/datasources/login_remote_ds.dart'
    as _i342;
import '../../features/auth/login/data/datasources/login_remote_ds_impl.dart'
    as _i797;
import '../../features/auth/login/data/reposiotry/login_repository_impl.dart'
    as _i918;
import '../../features/auth/login/domain/repository/login_repository.dart'
    as _i354;
import '../../features/auth/login/domain/usecases/login_usecase.dart' as _i401;
import '../../features/auth/login/presentation/bloc/login_bloc.dart' as _i885;
import '../../features/auth/sign_up/data/datasources/sign_up_remote_ds.dart'
    as _i177;
import '../../features/auth/sign_up/data/datasources/sign_up_remote_ds_impl.dart'
    as _i708;
import '../../features/auth/sign_up/data/reposiotry/sign_up_repository_impl.dart'
    as _i120;
import '../../features/auth/sign_up/domain/repository/sign_up_repository.dart'
    as _i988;
import '../../features/auth/sign_up/domain/usecases/sign_up_use_case.dart'
    as _i365;
import '../../features/auth/sign_up/presentation/bloc/sign_up_bloc.dart'
    as _i130;
import '../network/commerce_client.dart' as _i85;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioModule = _$DioModule();
    gh.factory<_i361.Dio>(() => dioModule.dio);
    gh.lazySingleton<_i85.CommerceClient>(() => dioModule.commerceClient);
    gh.factory<_i342.LoginRemoteDS>(() => _i797.LoginRemoteDSImpl());
    gh.factory<_i177.SignUpRemoteDs>(() => _i708.SignUpRemoteDsImpl());
    gh.factory<_i988.SignUpRepository>(
      () => _i120.SignUpRepositoryImpl(gh<_i177.SignUpRemoteDs>()),
    );
    gh.factory<_i354.LoginRepository>(
      () => _i918.LoginRepositoryImpl(gh<_i342.LoginRemoteDS>()),
    );
    gh.factory<_i365.SignUpUseCase>(
      () => _i365.SignUpUseCase(gh<_i988.SignUpRepository>()),
    );
    gh.factory<_i130.SignUpBloc>(
      () => _i130.SignUpBloc(gh<_i365.SignUpUseCase>()),
    );
    gh.factory<_i401.LoginUseCase>(
      () => _i401.LoginUseCase(gh<_i354.LoginRepository>()),
    );
    gh.factory<_i885.AuthBloc>(() => _i885.AuthBloc(gh<_i401.LoginUseCase>()));
    return this;
  }
}

class _$DioModule extends _i85.DioModule {}
