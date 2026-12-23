import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class LoggerInterceptor extends Interceptor {
  LoggerInterceptor(this.logger, {
    this.request = true,
    this.requestHeader = true,
    this.requestBody = false,
    this.responseHeader = true,
    this.responseBody = false,
    this.error = true,
  });

  final Logger logger;
  /// Print request [Options]
  bool request;
  /// Print request header [Options.headers]
  bool requestHeader;
  /// Print request data [Options.balanceInfoModel]
  bool requestBody;
  /// Print [Response.data]
  bool responseBody;
  /// Print [Response.headers]
  bool responseHeader;
  /// Print error message
  bool error;

  @override
  Future onRequest(RequestOptions options, handler) async {
    _printKV('*** Request ***');
    _printKV('uri', options.uri);

    if (request) {
      _printKV('method', options.method);
      _printKV('responseType', options.responseType.toString());
      _printKV('followRedirects', options.followRedirects);
      _printKV('connectTimeout', options.connectTimeout?.inSeconds ?? 0);
      _printKV('receiveTimeout', options.receiveTimeout?.inSeconds ?? 0);
      _printKV('extra', options.extra);
    }
    if (requestHeader) {
      _printKV('headers:');
      options.headers.forEach((key, v) => _printKV(' $key', v));
    }
    if (requestBody) {
      _printKV('data:');
      _printKV(options.data.toString().split('\n'));
    }
    return super.onRequest(options, handler);
  }

  @override
  Future onError(DioError err, handler) async {
    if (error) {
      _printKVError("", '*** DioError ***:');
      _printKVError("", 'uri: ${err.requestOptions.uri}');
      _printKVError("", '$err');
      if (err.response != null) {
        _printResponse(err.response!);
      }
    }
    return super.onError(err, handler);
  }

  @override
  Future onResponse(Response response, handler) async {
    _printKV('*** Response ***');
    _printResponse(response);
    return super.onResponse(response, handler);
  }

  void _printResponse(Response response) {
    _printKV('uri', response.requestOptions.uri);
    if (responseHeader) {
      _printKV('statusCode', response.statusCode ?? 0);
      if (response.isRedirect == true) {
        _printKV('redirect', response.realUri);
      }
      _printKV('headers:');
      response.headers.forEach((key, v) => _printKV(' $key', v.join(',')));
    }
    if (responseBody) {
      _printKV(response.toString());
    }
  }
  void _printKV(dynamic key, [dynamic v = '']) {
    logger.i('${key.toString()}: ${v.toString()}');
  }
  void _printKVError(dynamic key, [dynamic v = '']) {
    logger.e('$key: $v');
  }
}