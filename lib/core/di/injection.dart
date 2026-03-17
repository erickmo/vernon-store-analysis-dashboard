import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/cctv/data/datasources/cctv_local_datasource.dart';
import '../../features/cctv/data/repositories/cctv_repository_impl.dart';
import '../../features/cctv/domain/repositories/cctv_repository.dart';
import '../../features/cctv/domain/usecases/get_cctv_alerts_usecase.dart';
import '../../features/cctv/domain/usecases/get_cctv_by_id_usecase.dart';
import '../../features/cctv/domain/usecases/get_cctv_list_usecase.dart';
import '../../features/cctv/presentation/cubit/cctv_list_cubit.dart';
import '../../features/cctv/presentation/cubit/streaming_cubit.dart';
import '../network/api_client.dart';
import '../network/network_info.dart';

final getIt = GetIt.instance;

/// Inisialisasi dependency injection secara manual (tanpa injectable_generator untuk simplicity).
Future<void> setupDependencies() async {
  // External dependencies
  final prefs = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(prefs);

  const secureStorage = FlutterSecureStorage();
  getIt.registerSingleton<FlutterSecureStorage>(secureStorage);

  getIt.registerSingleton<Connectivity>(Connectivity());
  getIt.registerSingleton<NetworkInfo>(
    NetworkInfoImpl(getIt<Connectivity>()),
  );

  // Dio & API Client
  final apiClient = ApiClient(getIt<FlutterSecureStorage>());
  getIt.registerSingleton<Dio>(apiClient.dio);
  getIt.registerSingleton<ApiClient>(apiClient);

  // Auth DataSources (Singleton)
  getIt.registerSingleton<AuthLocalDataSource>(
    AuthLocalDataSourceImpl(
      getIt<FlutterSecureStorage>(),
      getIt<SharedPreferences>(),
    ),
  );

  // Auth Repository (Singleton)
  getIt.registerSingleton<AuthRepository>(
    AuthRepositoryImpl(
      getIt<AuthLocalDataSource>(),
      getIt<NetworkInfo>(),
    ),
  );

  // Auth UseCases (Singleton)
  getIt.registerSingleton<LoginUseCase>(
    LoginUseCase(getIt<AuthRepository>()),
  );
  getIt.registerSingleton<LogoutUseCase>(
    LogoutUseCase(getIt<AuthRepository>()),
  );

  // Auth Cubits (Factory - new instance per use)
  getIt.registerFactory<AuthCubit>(
    () => AuthCubit(
      getIt<LoginUseCase>(),
      getIt<LogoutUseCase>(),
    ),
  );

  // CCTV DataSources (Singleton)
  getIt.registerSingleton<CCTVLocalDataSource>(
    CCTVLocalDataSourceImpl(),
  );

  // CCTV Repository (Singleton)
  getIt.registerSingleton<CCTVRepository>(
    CCTVRepositoryImpl(localDataSource: getIt<CCTVLocalDataSource>()),
  );

  // CCTV UseCases (Singleton)
  getIt.registerSingleton<GetCCTVListUseCase>(
    GetCCTVListUseCase(getIt<CCTVRepository>()),
  );
  getIt.registerSingleton<GetCCTVByIdUseCase>(
    GetCCTVByIdUseCase(getIt<CCTVRepository>()),
  );
  getIt.registerSingleton<GetCCTVAlertsUseCase>(
    GetCCTVAlertsUseCase(getIt<CCTVRepository>()),
  );

  // CCTV Cubits (Factory - new instance per use)
  getIt.registerFactory<StreamingCubit>(
    () => StreamingCubit(
      getCCTVByIdUseCase: getIt<GetCCTVByIdUseCase>(),
      getCCTVAlertsUseCase: getIt<GetCCTVAlertsUseCase>(),
    ),
  );
  getIt.registerFactory<CCTVListCubit>(
    () => CCTVListCubit(getCCTVListUseCase: getIt<GetCCTVListUseCase>()),
  );
}
