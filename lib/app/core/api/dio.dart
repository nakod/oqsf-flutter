import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:oqsf_flutter_app/app/utils/utils.dart';
import 'package:oqsf_flutter_app/app/core/api/interceptors/logger_interceptor.dart';
import 'package:oqsf_flutter_app/app/core/api/interceptors/token_interceptor.dart';

class DioNetwork {
  static late Dio appAPI;

  static void initDio() {
    appAPI = Dio(baseOptions(AppConfigConstants.getApiUrl()));
    //appAPI.httpClientAdapter = BrowserHttpClientAdapter(withCredentials: true);
    //appAPI.httpClientAdapter = WebC();
    appAPI.interceptors.add(loggerInterceptor());
    appAPI.interceptors.add(TokenInterceptor());
  }

  static LoggerInterceptor loggerInterceptor() {
    return LoggerInterceptor(
      Logger(),
      request: true,
      requestBody: true,
      error: true,
      responseBody: true,
      responseHeader: false,
      requestHeader: true,
    );
  }

  static BaseOptions baseOptions(String url) {
    Map<String, dynamic> headers = {};
    return BaseOptions(
        baseUrl: url,
        receiveTimeout: const Duration(milliseconds: 60000),
        connectTimeout: const Duration(milliseconds: 60000),
        sendTimeout: const Duration(milliseconds: 60000),
        validateStatus: (s) {
          return s! < 300;
        },
        headers: headers..removeWhere((key, value) => value == null),
        responseType: ResponseType.json,
        contentType: "application/json"
    );
  }
}
