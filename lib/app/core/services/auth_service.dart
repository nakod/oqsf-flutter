import 'package:dio/dio.dart';
import 'package:oqsf_flutter_app/app/core/domain/auth/account_model.dart';
import 'package:oqsf_flutter_app/app/core/domain/auth/activation_model.dart';
import 'package:oqsf_flutter_app/app/core/domain/auth/sign_model.dart';
import 'package:dartz/dartz.dart';
import 'package:oqsf_flutter_app/app/core/api/error.dart';
import 'package:oqsf_flutter_app/app/core/domain/claimer/claimer.dart';
import 'package:oqsf_flutter_app/app/core/repositories/auth_repository.dart';

class AuthService {
  final AuthRepository authRepository;
  AuthService(this.authRepository);

  Future<Either<DioException, AccountModel>> signin(SignModel model) async{
    try {
      final account = await authRepository.signIn(model);
      return Right(account);
    } on DioException catch (e) {
      return Left(handleDioErrorByType((e)));
    }
  }

  Future<Either<DioException, AccountModel>> verify(ActivationModel model) async{
    try {
      final account = await authRepository.check(model);
      return Right(account);
    } on DioException catch (e) {
      return Left(handleDioErrorByType((e)));
    }
  }

  Future<Either<DioException, AccountModel>> update(ClaimerEditModel model,String email) async{
    try {
      final account = await authRepository.edit(model,email);
      return Right(account);
    } on DioException catch (e) {
      return Left(handleDioErrorByType((e)));
    }
  }

  Future<Either<DioException, int>> logout(SignModel model) async{
    try {
      await authRepository.logout(model);
      return Right(1);
    } on DioException catch (e) {
      return Left(handleDioErrorByType((e)));
    }
  }
}