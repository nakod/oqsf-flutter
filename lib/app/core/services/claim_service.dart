

import 'package:dio/dio.dart';
import 'package:dio/dio.dart' as dio;
import 'package:oqsf_flutter_app/app/core/domain/claim/claim.dart';
import 'package:dartz/dartz.dart';
import 'package:oqsf_flutter_app/app/core/api/error.dart';
import 'package:oqsf_flutter_app/app/core/repositories/claim_repository.dart';
import 'dart:io';

class ClaimService {

  final ClaimRepository claimRepository;
  ClaimService(this.claimRepository);

  Future<Either<DioException, List<ClaimDetail>>> getMyClaims(String email) async{
    try {
      final claims = await claimRepository.getAllClaim(email);
      return Right(claims);
    } on DioException catch (e) {
      return Left(handleDioErrorByType((e)));
    }
  }

  Future<Either<DioException, ClaimDetail?>> getClaimById(String id) async{
    try {
      final claim = await claimRepository.getClaimById(id);
      return Right(claim);
    } on DioException catch (e) {
      return Left(handleDioErrorByType((e)));
    }
  }


  Future<Either<DioException, ClaimDetail>> storeClaim(dynamic formData,
     String deviceId) async{
    try {
      final claim = await claimRepository.storeClaim(
          formData);

      return Right(ClaimDetail.fromJson(claim));
    } on DioException catch (e) {
      return Left(handleDioErrorByType((e)));
    }
  }

  Future<Either<DioException, ClaimDetail>> getClaim(String reference, String deviceId) async{
    try {
      final claim = await claimRepository.getClaim(reference,deviceId);
      return Right(claim);
    } on DioException catch (e) {
      return Left(handleDioErrorByType((e)));
    }
  }

  Future<Either<DioException, ClaimDetail?>> getClaimByReference(String reference) async{
    try {
      final claims = await claimRepository.getAllClaimReference(reference);
      if(claims.isNotEmpty) {
        return Right(claims.first);
      }
      return Right(null);
    } on DioException catch (e) {
      return Left(handleDioErrorByType((e)));
    }
  }

  Future<Either<DioException, InitClaimForm>> getInitClaimForm() async{
    try {
      final initData = await claimRepository.getInitClaimForm();
      return Right(initData);
    } on DioException catch (e) {
      return Left(handleDioErrorByType((e)));
    }
  }
}