import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:oqsf_flutter_app/app/core/get_it.dart';
import 'package:oqsf_flutter_app/app/utils/constants/constants.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenInterceptor extends Interceptor {

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    var token = await getIt.get<FlutterSecureStorage>().read(key: StorageConstants.token);
    if (token != null) {
      options.headers['authorization'] = token;
    }
    super.onRequest(options, handler);
  }

  @override
  Future<void> onError(DioException e,
      ErrorInterceptorHandler handler,) async {
      if (e.response?.statusCode == 401 && e.response?.statusMessage == '') {
      /* // If a 401 response is received, refresh the access token
      String newAccessToken = await refreshToken();

      // Update the request header with the new access token
      e.requestOptions.headers['Authorization'] = 'Bearer $newAccessToken';

      // Repeat the request with the updated header
      return handler.resolve(await dio.fetch(e.requestOptions));*/
    }
    return handler.next(e);
  }
}
