import 'package:dio/dio.dart';
import 'package:oqsf_flutter_app/app/utils/constants/strings.dart';

class BadRequestException extends DioException{
    final String? code;
    final String? defaultMessage;

    BadRequestException(RequestOptions r, this.code, [this.defaultMessage]) : super(requestOptions: r);
    @override
    String toString() {
      return  defaultMessage ?? AppStringsException.badRequest;
    }
}

class UnknownException extends DioException{
  UnknownException(RequestOptions r) : super(requestOptions: r);
  @override
  String toString() {
    return AppStringsException.unknown;
  }
}

class InternalServerErrorException extends DioException{
   InternalServerErrorException(RequestOptions r) : super(requestOptions: r);
   @override
   String toString() {
     return  AppStringsException.internalServerError;
   }
}

class UnauthorizedException extends DioException{
   UnauthorizedException(RequestOptions r) : super(requestOptions: r);
   @override
   String toString() {
     return AppStringsException.unauthorized;
   }
}

class NotFoundException extends DioException {
  NotFoundException(RequestOptions r) : super(requestOptions: r);
  @override
  String toString() {
    return AppStringsException.notFound;
  }
}

class NoInternetConnectionException extends DioException {
  NoInternetConnectionException(RequestOptions r) : super(requestOptions: r);
  @override
  String toString() {
    return AppStringsException.noNetworkDetected;
  }
}

class DeadlineExceededException extends DioException {
  DeadlineExceededException(RequestOptions r) : super(requestOptions: r);
  @override
  String toString() {
    return AppStringsException.connectionTimeout;
  }
}

class ConflictException extends DioException {
  ConflictException(RequestOptions r) : super(requestOptions: r);
  @override
  String toString() {
    return AppStringsException.connectionTimeout;
  }
}

class CancelTokenException extends DioException {
  CancelTokenException(RequestOptions r) : super(requestOptions: r);
  @override
  String toString() {
    return AppStringsException.connectionTimeout;
  }
}