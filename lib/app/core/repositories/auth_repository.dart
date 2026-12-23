import 'package:dio/dio.dart';
import 'package:oqsf_flutter_app/app/core/domain/auth/account_model.dart';
import 'package:oqsf_flutter_app/app/core/domain/auth/activation_model.dart';
import 'package:oqsf_flutter_app/app/core/domain/auth/sign_model.dart';
import 'package:oqsf_flutter_app/app/core/domain/claimer/claimer.dart';
import 'package:retrofit/retrofit.dart';
import 'package:oqsf_flutter_app/app/utils/constants/constants.dart';

part 'auth_repository.g.dart';

@RestApi(baseUrl:AppConfigConstants.apiUrlDevelopment)
abstract class AuthRepository{

  factory AuthRepository(Dio dio, {String baseUrl}) = _AuthRepository;

  @POST('/api/mobile/auth')
  Future<AccountModel> signIn(@Body() SignModel request);

  @POST('/api/mobile/activation')
  Future<AccountModel> check(@Body() ActivationModel model);

  @PUT('/api/edit/{email}/claimer')
  Future<AccountModel> edit(@Body() ClaimerEditModel model,
      @Path('email') String email);

  @POST('/api/mobile/logout')
  Future<dynamic> logout(@Body() SignModel request);
}