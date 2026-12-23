import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:oqsf_flutter_app/app/utils/utils.dart';
import 'dart:async';
import 'package:oqsf_flutter_app/gen/fonts.gen.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'dart:io';
import 'dart:math';

enum DeviceTypeEnum{
  tablet,
  desktop,
}

class NavBarItem {
  String label;
  dynamic icon;

  NavBarItem(
      {required this.label,
        required this.icon,});
}

class ModelDevice{
  String? id;
  String? model;
  String? brand;
  String? device;
  String? version;
}

class DialogActionItem {
  String name;
  Function callback;
  Color? bgColor = Colors.transparent;

  DialogActionItem({
    required this.name,
    required this.callback,
    this.bgColor = Colors.transparent,
  });
}

class DeviceUtils {
  static void hideKeyboard(BuildContext context) {
    FocusScope.of(context).requestFocus(FocusNode());
  }

  static double getScreenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  static double getScreenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double getPixelRatio(BuildContext context) {
    return MediaQuery.of(context).devicePixelRatio;
  }

  static double getKeyboardHeight(BuildContext context) {
    final viewInsets = MediaQuery.of(context).viewInsets;
    return viewInsets.bottom;
  }

  static Future<dynamic> getDeviceInfo() async {
    DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
    ModelDevice device = ModelDevice();
    if (Platform.isAndroid) {
      final androidInfo = await deviceInfoPlugin.androidInfo;
      device.model = androidInfo.model ?? '';
      device.id = androidInfo.id ?? '';
      device.brand = androidInfo.brand ?? '';
      device.device = androidInfo.device ?? '';
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfoPlugin.iosInfo;
      device.model = iosInfo.model ?? '';
      device.id = iosInfo.identifierForVendor ?? '';
      device.device = iosInfo.systemName ?? '';
    }
    return device;
  }

  static Future<bool> isKeyboardVisible(BuildContext context) async {
    final viewInsets = View.of(context).viewInsets;
    return viewInsets.bottom > 0;
  }

  static void vibrate(Duration duration) {
    HapticFeedback.vibrate();
    Future.delayed(duration, () => HapticFeedback.vibrate());
  }

  static Future<bool> hasInternetConnection() async {
    try {
      final result = await InternetAddress.lookup('https://www.google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }

  static DeviceTypeEnum? detectDeviceType(BuildContext context) {
    DeviceTypeEnum? device;
    if (Platform.isAndroid || Platform.isIOS) {
      if (isTablet(context)) {
        device = DeviceTypeEnum.tablet;
      }
    } else if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
      if (isDesktop(context)) {
        device = DeviceTypeEnum.desktop;
      }
    }
    return device;
  }

  static bool isTablet(BuildContext context) {
    final data = MediaQuery.of(context);
    final size = data.size;
    final diagonal = sqrt((size.width * size.width) + (size.height * size.height));
    final isTablet = diagonal > 1100.0;
    return isTablet;
  }

  static bool isDesktop(BuildContext context) {
    final data = MediaQuery.of(context);
    return data.size.width > 800; // Customize this value based on your requirements
  }

  static bool isIOS() {
    return Platform.isIOS;
  }

  static bool isAndroid() {
    return Platform.isAndroid;
  }

  static showSnackBar(
    String message,
    BuildContext context, [
    bool isError = true,
  ]) {
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message,style: TextStyle(fontSize: 12,
        color: Colors.white),),
        backgroundColor: isError ? Colors.redAccent : AppColors.primaryColor,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  static Future<dynamic> showSimpleDialog(
    BuildContext context,
    String title,
    String message,
    List<DialogActionItem> actions,
  ) async {
    await showDialog(
      context: context,
      builder: (__) {
        return SimpleDialog(
          title: Text(title),
          contentPadding: const EdgeInsets.all(AppFontSize.xLarge),
          children: [
            Row(
              children: [
                ...actions.map(
                  (item) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: item.bgColor,
                      ),
                      onPressed: () {
                        item.callback();
                      },
                      child: Text(item.name),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  static Future<void> showLoadingDialog(BuildContext context) async{
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Center(
            child: CircularProgressIndicator(
              color: Colors.white,
              strokeWidth: 10,
            ),
          ),
        );
      },
    );
  }

  static hideLoadingDialog(BuildContext context){
    context.pop();
  }

  static Future<dynamic> showAlertDialog(
    BuildContext context,
    String title,
    String message,
    List<DialogActionItem> actions,
  ) async {
    return await showDialog(
      context: context,
      builder: (__) {
        return AlertDialog(
          title: Text(title, textAlign: TextAlign.center),
          content: Text(message, textAlign: TextAlign.center),
          contentPadding: const EdgeInsets.all(AppFontSize.xLarge),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ...actions.map(
                  (item) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    child: TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: item.bgColor,
                      ),
                      onPressed: () {
                        item.callback();
                      },
                      child: Text(
                        item.name,
                        style: const TextStyle(
                          fontFamily: FontFamily.montserrat,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
