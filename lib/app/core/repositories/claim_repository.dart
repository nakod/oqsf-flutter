import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:retrofit/retrofit.dart';
import 'package:oqsf_flutter_app/app/utils/constants/constants.dart';
import 'package:oqsf_flutter_app/app/core/domain/claim/claim.dart';

part 'claim_repository.g.dart';

@RestApi(baseUrl:AppConfigConstants.apiUrlDevelopment)
abstract class ClaimRepository{

  factory ClaimRepository(Dio dio, {String baseUrl}) = _ClaimRepository;

  @POST('/api/claim')
  @MultiPart()
  Future<dynamic> storeClaim(
      @Body() FormData formData
  );

  @GET('/api/claim')
  Future<InitClaimForm> getInitClaimForm();

  @FormUrlEncoded()
  @GET('/api/claims')
  Future<List<ClaimDetail>> getAllClaim(@Query('claimer') String claimer);

  @FormUrlEncoded()
  @GET('/api/claims')
  Future<List<ClaimDetail>> getAllClaimReference(@Query('reference') String reference);

  @FormUrlEncoded()
  @GET('/api/claims/{id}')
  Future<ClaimDetail?> getClaimById(@Path('id') String id);

  @FormUrlEncoded()
  @GET('/api/mobile/claim/{reference}/detail/{deviceId}')
  Future<ClaimDetail> getClaim(@Path('reference') String reference, @Path('deviceId') String deviceId);
}