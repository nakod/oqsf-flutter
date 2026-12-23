import 'package:get_it/get_it.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:oqsf_flutter_app/app/core/api/dio.dart';
import 'package:oqsf_flutter_app/app/core/providers/claim_provider.dart';
import 'package:oqsf_flutter_app/app/core/repositories/auth_repository.dart';
import 'package:oqsf_flutter_app/app/core/repositories/claim_repository.dart';
import 'package:oqsf_flutter_app/app/core/repositories/client_repository.dart';
import 'package:oqsf_flutter_app/app/core/services/auth_service.dart';
import 'package:oqsf_flutter_app/app/core/services/claim_service.dart';


final getIt = GetIt.instance;

Future<void> initializeApp() async {
    DioNetwork.initDio();
}

Future<void> setupDependencies() async {

    // *** Storages ***
    getIt.registerSingleton<FlutterSecureStorage>(FlutterSecureStorage());

    // *** Repositories ***
    getIt.registerLazySingleton<ClaimRepository>(() => ClaimRepository(DioNetwork.appAPI));
    getIt.registerLazySingleton<AuthRepository>(() => AuthRepository(DioNetwork.appAPI));
    getIt.registerLazySingleton<ClientRepository>(() => ClientRepository(DioNetwork.appAPI));

    // *** Services ***
    getIt.registerLazySingleton<ClaimService>(() => ClaimService(getIt()));
    getIt.registerLazySingleton<ClaimProvider>(() => ClaimProvider());
    getIt.registerLazySingleton<AuthService>(() => AuthService(getIt()));
}

