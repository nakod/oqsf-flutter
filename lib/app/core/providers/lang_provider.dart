
import 'package:oqsf_flutter_app/app/core/get_it.dart';
import 'package:oqsf_flutter_app/l10n/app_localizations.dart';
import 'package:oqsf_flutter_app/app/utils/utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:oqsf_flutter_app/gen/assets.gen.dart';

class LangProvider extends ChangeNotifier{
  Locale _currentLocal = const Locale('en');

  final Map<String,dynamic> _all = {'en': {
    'label':'english',
    'lang' : 'en',
    'icon': Assets.images.png.gb.path
  },'fr':{
    'label':'french',
    'lang' : 'fr',
    'icon': Assets.images.png.fr.path
  }};

  Locale  get getLocal => _currentLocal;
  Map<String,dynamic>  get all => _all;
  String  get localIcon => _all[_currentLocal.languageCode]['icon'];

  Future<void> init() async{
    var secureStorage = getIt.get<FlutterSecureStorage>();
    var lang = await secureStorage.read(key: StorageConstants.lang);
    if(lang != null){
      _currentLocal = Locale(lang);
      notifyListeners();
    }
  }

  String getLocalLabelLang(BuildContext context, String lang){
    switch(lang){
      case 'fr':
        return AppLocalizations.of(context)!.french;
      case 'en':
      default:
        return AppLocalizations.of(context)!.english;
    }
  }

  String getLocalLabel(BuildContext context){
    switch(_currentLocal.languageCode){
      case 'fr':
        return AppLocalizations.of(context)!.french;
      case 'en':
      default:
        return AppLocalizations.of(context)!.french;
    }
  }

  Future<void> setLocal(Locale locale) async{
    var secureStorage = getIt.get<FlutterSecureStorage>();
    await secureStorage.write(key: StorageConstants.lang, value: locale.languageCode);
    _currentLocal = locale;
    notifyListeners();
  }
}