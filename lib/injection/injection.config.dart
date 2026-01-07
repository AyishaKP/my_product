// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:my_product/core/network/network_info.dart' as _i414;
import 'package:my_product/data/auth/datasources/auth_local_data_source.dart'
    as _i998;
import 'package:my_product/data/auth/datasources/auth_remote_data_source.dart'
    as _i356;
import 'package:my_product/data/auth/repositories/auth_repository_impl.dart'
    as _i704;
import 'package:my_product/data/core/api_client.dart' as _i937;
import 'package:my_product/data/core/fake_api_service.dart' as _i697;
import 'package:my_product/domain/auth/repositories/auth_repository.dart'
    as _i652;
import 'package:my_product/domain/auth/usecases/login_usecase.dart' as _i678;
import 'package:my_product/presentation/auth/cubit/login_cubit.dart' as _i619;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i998.AuthLocalDataSource>(
      () => _i998.AuthLocalDataSourceImpl(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i937.ApiClient>(
      () => _i937.ApiClient(gh<_i697.FakeApiService>()),
    );
    gh.lazySingleton<_i356.AuthRemoteDataSource>(
      () => _i356.AuthRemoteDataSourceImpl(gh<_i937.ApiClient>()),
    );
    gh.lazySingleton<_i652.AuthRepository>(
      () => _i704.AuthRepositoryImpl(
        gh<_i356.AuthRemoteDataSource>(),
        gh<_i998.AuthLocalDataSource>(),
        gh<_i414.NetworkInfo>(),
      ),
    );
    gh.factory<_i678.LoginUseCase>(
      () => _i678.LoginUseCase(gh<_i652.AuthRepository>()),
    );
    gh.factory<_i619.LoginCubit>(
      () => _i619.LoginCubit(gh<_i678.LoginUseCase>()),
    );
    return this;
  }
}
