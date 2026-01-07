import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:my_product/core/network/network_info.dart';
import 'package:my_product/data/core/fake_api_service.dart';
import 'package:my_product/injection/injection.config.dart';

final GetIt getIt = GetIt.instance;

@InjectableInit()
void configureDependencies() => getIt.init();

/// Manual registration for non-injectable dependencies
void _registerManualDependencies() {
  // Register FlutterSecureStorage
  getIt
    ..registerLazySingleton<FlutterSecureStorage>(
      FlutterSecureStorage.new,
    )
    // Register FakeApiService
    ..registerLazySingleton<FakeApiService>(FakeApiService.new)
    // Register NetworkInfo
    ..registerLazySingleton<NetworkInfo>(NetworkInfoImpl.new);
}

/// Initialize all dependencies
void initDependencies() {
  _registerManualDependencies();
  configureDependencies();
}
