import 'dart:async';
import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:oqsf_flutter_app/app/core/domain/auth/account_model.dart';
import 'package:oqsf_flutter_app/app/core/domain/auth/activation_model.dart';
import 'package:oqsf_flutter_app/app/core/domain/auth/sign_model.dart';
import 'package:oqsf_flutter_app/app/core/domain/claimer/claimer.dart';
import 'package:oqsf_flutter_app/app/core/get_it.dart';
import 'package:oqsf_flutter_app/app/core/providers/claim_provider.dart';
import 'package:oqsf_flutter_app/app/core/services/auth_service.dart';
import 'package:oqsf_flutter_app/app/modules/auth/views/activation_view.dart';
import 'package:oqsf_flutter_app/app/modules/auth/views/signin_view.dart';
import 'package:oqsf_flutter_app/app/utils/constants/constants.dart';
import 'package:oqsf_flutter_app/app/utils/constants/strings.dart';
import 'package:oqsf_flutter_app/app/utils/device/device.dart';
import 'package:go_router/go_router.dart';


class AuthProvider extends ChangeNotifier{

  String? token;
  bool? isLoading = false;
  bool? isLoggedIn;
  AccountModel? accountModel;
  SignModel model = SignModel(email: null, deviceId: null, model: '');
  ClaimerEditModel editModel = ClaimerEditModel();
  ActivationModel activationModel = ActivationModel(
    code: '',
    action: '',
    userId:''
  );

  Future<void> notifier() async{
    notifyListeners();
  }

  Future<void> initializeAuth(context) async{
    try{
      isLoggedIn = true;
      var secureStorage = getIt.get<FlutterSecureStorage>();
      String? tokenStorage = await secureStorage.read(key: StorageConstants.token);
      if(tokenStorage == null){
        isLoggedIn = false;
        return;
      }
      var modelEncode = await secureStorage.read(key: StorageConstants.account);
      if(modelEncode != null){
        accountModel = AccountModel.fromJson(jsonDecode(modelEncode.toString()));
      }else {
        isLoggedIn = false;
        isLoading = false;
        logout(context);
      }
      notifyListeners();
    }catch(e){
      rethrow;
    }
  }

  void setIsLoading(bool loading){
    isLoading = true;
  }

  Future<bool> isOnboarding() async {
    var secureStorage = getIt.get<FlutterSecureStorage>();
    await secureStorage.delete(key: StorageConstants.onboarding);
    var onboardingRead = await secureStorage.read(key: StorageConstants.onboarding);
    bool isOnboarding = false;
    if(onboardingRead != null && bool.parse(onboardingRead) == true) {
      isOnboarding = true;
    }else {
      await secureStorage.write(key: StorageConstants.onboarding, value: true.toString());
    }
    return isOnboarding;
  }

  Future<dynamic> signIn() async{
    try{
      isLoading = true;
      notifyListeners();
      late dynamic loginData;
      var secureStorage = getIt.get<FlutterSecureStorage>();
      var authRepository = getIt.get<AuthService>();
      ModelDevice deviceInfo = await DeviceUtils.getDeviceInfo();
      model.deviceId = deviceInfo.id;
      var signResponse  = await authRepository.signin(model);
      signResponse.fold((l){
        isLoggedIn = false;
        isLoading = false;
        loginData = l.message;
       }, (r){
        token = model.email;
        secureStorage.write(key: StorageConstants.token, value: token);
        secureStorage.write(key: StorageConstants.account, value: jsonEncode(r));
        isLoggedIn = true;
        isLoading = false;
        loginData = accountModel = r;
      });
      notifyListeners();
      reInit();
      return loginData;
    }catch(e){
      isLoggedIn = false;
      rethrow;
    }
  }

  Future<void> reInit() async{
    model = SignModel(email: null, deviceId: null, model: '');
    activationModel = ActivationModel(
        code: '',
        action: '',
        userId:''
    );
  }

  Future<void> logout(context) async{
    var secureStorage = getIt.get<FlutterSecureStorage>();
    var authService = getIt.get<AuthService>();
    var claimProvider = getIt.get<ClaimProvider>();
    ModelDevice deviceInfo = await DeviceUtils.getDeviceInfo();
    model = SignModel(email: accountModel!.email, deviceId: deviceInfo.id, model: deviceInfo.device);
    var result = await authService.logout(model);
    String? error;
    result.fold((l){
      isLoading = false;
      error = l.message;
      GoRouter.of(context).go(SigninView.pathName);
    }, (r){
      secureStorage.delete(key: StorageConstants.token);
      secureStorage.delete(key: StorageConstants.account);
      model = SignModel(email: null, deviceId: null, model: '');
      activationModel = ActivationModel(
          code: '',
          action: '',
          userId:''
      );
      token = null;
      claimProvider.clear();
      isLoading = false;
      GoRouter.of(context).go(SigninView.pathName);
    });
  }

  Future<dynamic> update(BuildContext context, GlobalKey<FormState> key, [bool public = false]) async{
     isLoading = false;
     notifyListeners();
     if(!key.currentState!.validate()){
       return;
     }
     key.currentState!.save();
     bool isError = false;
     var authService = getIt.get<AuthService>();
     editModel.email = accountModel!.email;
     var secureStorage = getIt.get<FlutterSecureStorage>();
     var submit = await authService.update(editModel, editModel.email!);
     submit.fold((l){
       isError = true;
     }, (r){
       accountModel = r;
       isError = false;
       secureStorage.write(key: StorageConstants.account, value: jsonEncode(r));
       DeviceUtils.showSnackBar(AppStrings.updateSuccess, context,false);
       if(public){
         context.go(ActivationView.pathName);
       }
     });
     return isError;
  }

  Future<dynamic> check(BuildContext context) async{
    try{
      isLoading = true;
      notifyListeners();
      var authService = getIt.get<AuthService>();
      bool isError = false;
      var secureStorage = getIt.get<FlutterSecureStorage>();
      var token = await secureStorage.read(key: StorageConstants.token);
      if(token == null){
        await logout(context);
        if(context.mounted){
          context.go(SigninView.pathName);
        }
        return;
      }
      activationModel.userId = token;
      activationModel.action = '1';
      var verification  = await authService.verify(activationModel);
      verification.fold((l){
        isError = true;
      }, (r){
        accountModel = r;
        isError = false;
        secureStorage.write(key: StorageConstants.account, value: jsonEncode(r));
      });
      notifyListeners();
      isLoading = false;
      return isError;
    }catch(e){
      rethrow;
    }
  }
}