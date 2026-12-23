import 'package:flutter/foundation.dart';

class AppConstants{
  static const String ACTIVATION = 'ACTIVATION';
}

class StorageConstants{
  static const String lang = 'lang';
  static const String token = 'token';
  static const String account = 'account';
  static const String onboarding = 'onboarding';
}

class  AppConfigConstants{

  static const apiUrlProduction = 'https://api.oqsf-preprod.online';
  static const apiUrlDevelopment = 'https://api.oqsf-preprod.online';

  static String getApiUrl(){
    if(kDebugMode){
      return Uri.parse(apiUrlDevelopment).toString();
    }
    return Uri.parse(apiUrlDevelopment).toString();
  }
}