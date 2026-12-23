import 'package:dio/dio.dart';
import 'package:oqsf_flutter_app/app/core/api/exception.dart';
import 'package:oqsf_flutter_app/app/utils/constants/strings.dart';

DioException handleDioErrorByType(DioException err) {
  DioException failure = UnknownException(err.requestOptions);
  switch (err.type) {
    case DioExceptionType.badResponse:
         switch (err.response?.statusCode) {
          case 400:
            failure = BadRequestException(err.requestOptions, err.response?.statusCode.toString());
            break;
          case 401:
            failure = UnauthorizedException(err.requestOptions);
            break;
          case 404:
            failure = NotFoundException(err.requestOptions);
            break;
          case 409:
            failure = ConflictException(err.requestOptions);
          case 500:
            failure = InternalServerErrorException(err.requestOptions);
            break;
          default:
            break;
        }
      break;
    case DioExceptionType.sendTimeout:
      failure = BadRequestException(err.requestOptions, err.response?.statusCode.toString(), AppStringsException.sendTimeout);
      break;

    case DioExceptionType.badCertificate:
      failure = BadRequestException(err.requestOptions, err.response?.statusCode.toString(), AppStringsException.badCertificate);
      break;

    case DioExceptionType.receiveTimeout:
      failure = BadRequestException(err.requestOptions, err.response?.statusCode.toString(), AppStringsException.receiveTimeout);
      break;

    case DioExceptionType.connectionTimeout:
      failure = BadRequestException(err.requestOptions, err.response?.statusCode.toString(), AppStringsException.connectionTimeout);
      break;

    case DioExceptionType.cancel:
      failure = CancelTokenException(err.requestOptions);
      break;

    default:
      break;
  }
  return failure;
}