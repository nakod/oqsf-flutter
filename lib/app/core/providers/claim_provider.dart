import 'dart:collection';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:animator/animator.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:oqsf_flutter_app/app/core/domain/claim/claim.dart';
import 'package:oqsf_flutter_app/app/core/get_it.dart';
import 'package:oqsf_flutter_app/app/core/services/claim_service.dart';
import 'package:oqsf_flutter_app/app/modules/claim/views/claim_view.dart';
import 'package:oqsf_flutter_app/app/utils/constants/colors.dart';
import 'dart:convert';
import 'package:file_picker/file_picker.dart';
import 'package:oqsf_flutter_app/app/utils/constants/constants.dart';
import 'package:oqsf_flutter_app/app/utils/constants/strings.dart';
import 'dart:io';
import 'package:oqsf_flutter_app/app/utils/device/device.dart';
import 'package:dio/dio.dart' as dio;

import '../../../gen/assets.gen.dart';

class ClaimProvider extends ChangeNotifier {
  bool _isLoad = false;
  String? institutionCategory;
  // Initialization
  List<InstitutionCategory> _institutionCategories = [];
  List<Institution> _institutions = [];
  List<Institution> _institutionsFilter = [];
  List<ClaimCategory> _claimCategories = [];
  List<ClaimObject> _claimObjets = [];
  List<ClaimObject> _claimObjetsList = [];
  List<Channel> _channels = [];
  ClaimDetail? _claimDetail;
  List<Currency> _currencies = [];
  List<CustomerRelationship> _customerRelationships = [];
  List<String> _educations = [];
  List<String> _cardIdTypes = [];
  List<ClaimDetail> _claims = [];
  List<ClaimDetail> _filterclaims = [];
  Claim claim = Claim();
  bool remove = false;
  int _currentStep = 0;
  Institution? _selectedInstitution;

  List<File> _filePickedList = [];
  List<File> _files = [];
  File? versoFile;
  File? rectoFile;
  List<File> fileList = [];
  List<String> fileBlobs = [];
  String _selectedStatus = 'Tout';

  final List<String> _status = [
    'Tout',
    'En attente',
    'Traitées',
  ];

  final Map<String, Map<String, Color>> _statusColors = {
    'Tout': {
      'color': AppColors.blackOpaqueColor,
      'backgroundColor': AppColors.white,
    },
    'En attente': {
      'color': AppColors.secondaryColor,
      'backgroundColor': AppColors.white,
    },
    'Traitées': {'color': AppColors.primaryColor, 'backgroundColor': AppColors.white},
  };

  String smallSentence(String bigSentence) {
    if (bigSentence.length > 40) {
      return '${bigSentence.substring(0, 40)}...';
    } else {
      return bigSentence;
    }
  }

  UnmodifiableListView<InstitutionCategory> get institutionCategoryList =>
      UnmodifiableListView(_institutionCategories.toList());

  bool get isLoad => _isLoad;
  ClaimDetail? get claimDetail => _claimDetail;
  int get currentStep => _currentStep;
  Institution? get selectedInstitution => _selectedInstitution;
  List<dynamic> get filePickedList => _filePickedList;
  List<File> get files => _files;
  String get selectedStatus => _selectedStatus;

  ClaimAdd claimAdd = ClaimAdd();

  final List<GlobalKey<FormState>> formKeys = [
    GlobalKey<FormState>(),
    GlobalKey<FormState>(),
    GlobalKey<FormState>(),
  ];

  UnmodifiableListView<String> get status =>
      UnmodifiableListView(_status.toList());

  Map<String, Map<String, Color>> get statusColors => _statusColors;

  UnmodifiableListView<ClaimCategory> get claimCategories =>
      UnmodifiableListView(_claimCategories.toList());

  UnmodifiableListView<Institution> get institutionsFilter =>
      UnmodifiableListView(_institutionsFilter.toList());

  UnmodifiableListView<Institution> get institutions =>
      UnmodifiableListView(_institutions.toList());

  UnmodifiableListView<ClaimObject> get claimObjects =>
      UnmodifiableListView(_claimObjets.toList());

  UnmodifiableListView<String> get cardIdTypes =>
      UnmodifiableListView(_cardIdTypes.toList());

  UnmodifiableListView<Currency> get currencies =>
      UnmodifiableListView(_currencies.toList());

  UnmodifiableListView<ClaimObject> get claimObjetsList =>
      UnmodifiableListView(_claimObjetsList.toList());

  UnmodifiableListView<ClaimDetail> get myClaims =>
      UnmodifiableListView(_claims.toList());

  UnmodifiableListView<Channel> get channelResponse => UnmodifiableListView(
    _channels.where((channel) => channel.isOutput == true).toList(),
  );

  UnmodifiableListView<String> get educations =>
      UnmodifiableListView(_educations.toList());

  UnmodifiableListView<CustomerRelationship> get customerRelationships =>
      UnmodifiableListView(_customerRelationships.toList());

  Future<void> loadClaimObjectByCategory(String? categoryId) async {
    var objets = _claimObjets
        .where((object) => object.claimCategory!.id == categoryId)
        .toList();
    _claimObjetsList = objets ?? [];
    notifyListeners();
  }

  Future<void> setSelectedStatus(String status) async {
    _selectedStatus = status;
    notifyListeners();
  }

  Future<void> notifier() async {
    notifyListeners();
  }

  Future<void> institutionCategoryChange(categoryId) async {
    var objets = _institutions
        .where((object) => object.institutionCategory!.id == categoryId)
        .toList();
    _institutionsFilter = objets ?? [];
    _selectedInstitution = null;
    claimAdd.institution_id = null;
    notifier();
  }

  void setSelectedInstitution(Institution? institution) async {
    _selectedInstitution = institution;
    claimAdd.institution_id = institution!.id;
    notifyListeners();
  }

  void setSelectedClaimDetail(ClaimDetail? claimDetail) async {
    _claimDetail = claimDetail;
    notifyListeners();
  }

  void go(context) async {
    switch (_currentStep) {
      case 0:
        if (_selectedInstitution == null) {
          DeviceUtils.showSnackBar(AppStrings.chooseInstitutionRequired, context);
          return;
        } else {
          _currentStep = _currentStep + 1;
          notifyListeners();
        }
        break;
      case 1:
        if (!((formKeys[_currentStep]).currentState!.validate())
        || (rectoFile == null && versoFile == null)
        ) {
          if((rectoFile == null && versoFile == null)){
            DeviceUtils.showSnackBar(AppStrings.updateFile, context);
          }
          return;
        } else {
          (formKeys[_currentStep]).currentState!.save();
          _currentStep = _currentStep + 1;
          notifyListeners();
        }
        break;
      case 2:
        if (kDebugMode) {
          print(jsonEncode(claimAdd));
        }
        (formKeys[_currentStep]).currentState!.save();
        await sendClaim(context);
        break;
    }

  }

  void removeInstitution() {
    remove = true;
    notifyListeners();
  }

  void setCurrentStep(int currentStep) {
    _currentStep = currentStep;
    notifyListeners();
  }

  Future<ClaimDetail?> searchClaimByReference(String reference) async {
    var claimService = getIt.get<ClaimService>();
    var secureStorage = getIt.get<FlutterSecureStorage>();
    var token = await secureStorage.read(key: StorageConstants.token);
    var response = await claimService.getClaimByReference(reference);
    ClaimDetail? res;
    response.fold(
          (l) {
      },
          (r) {
          res = r;
          _claimDetail = r;
          notifyListeners();
      },
    );
    return res;
  }

  Future<void> searchClaimBySentence(String value) async {
    List<ClaimDetail> searchClaimList = [];
    for (var claim in _filterclaims) {
      if(claim.claimObject!.claimCategory!.label!.contains(value)
      || claim.claimObject!.claimCategory!.description!.contains(value)
      || claim.claimObject!.label!.contains(value) ||
      claim.claimObject!.description!.contains(value) ||
      claim.reference!.contains(value)){
        searchClaimList.add(claim);
      }
    }
    if((value.trim() ).isEmpty){
      _claims = _filterclaims;
    }else{ _claims = searchClaimList;}
    notifyListeners();
    return;
  }

  Future<void> fetUserClaims() async {
    _isLoad = true;
    notifyListeners();
    var claimService = getIt.get<ClaimService>();
    var secureStorage = getIt.get<FlutterSecureStorage>();
    var token = await secureStorage.read(key: StorageConstants.token);
    var response = await claimService.getMyClaims(token!);
    response.fold(
      (l) {
        _isLoad = false;
      },
      (r) {
        _isLoad = false;
        _filterclaims = r;
        _claims = r;
      },
    );
    notifyListeners();
  }

  Future<void> init() async {
    _isLoad = true;
    clearForm();
    notifyListeners();
    var claimService = getIt.get<ClaimService>();
    var response = await claimService.getInitClaimForm();
    response.fold(
      (l) {
        _isLoad = false;
        notifyListeners();
      },
      (r) {
        _channels = r.channels!.toList();
        _claimCategories = r.claimCategories!.toList();
        _claimObjets = r.claimObjects!.toList();
        _customerRelationships = r.relationships!.toList();
        _educations = r.educations!.toList();
        _institutions = r.institutions!.toList();
        _currencies = r.currencies!.toList();
        _cardIdTypes = r.cardIdTypes!.toList();
        _institutionCategories = r.categoryInstitutions!.toList();
        _isLoad = false;
      },
    );
    notifyListeners();
  }

  Future blob() async {
    for (int i = 0; i < files.length; i++) {
      var imgBlob = await base64Convert(files[i]);
      fileBlobs.add(imgBlob);
    }
    for (int i = 0; i < filePickedList.length; i++) {
      var imgBlob = await base64Convert(filePickedList[i]);
      fileBlobs.add(imgBlob);
    }
    notifyListeners();
  }

  Future<void> pickMultipleFiles(context) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: [
        'pdf',
        'jpg',
        'png',
        'jpeg',
        'doc',
        'docx',
        'xls',
        'xlsx',
      ],
      allowMultiple: true,
    );
    if (result != null) {
      final int totalSize = result.files.fold(
        0,
        (prev, element) => prev + element.size,
      );
      if (totalSize > 3145728) {
        // 3MB
        DeviceUtils.showSnackBar(AppStringsException.fileType, context);
        return;
      }
      _files = result.paths.map((path) => File(path!)).toList();
      notifyListeners();
    }
  }

  Future<void> pickRectoOrVerso(context, [recto = false]) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'png', 'jpeg'],
      allowMultiple: false,
    );
    if (result != null) {
      final int totalSize = result.files.fold(
        0,
        (prev, element) => prev + element.size,
      );
      if (totalSize > 3145728) {
        // 3MB
        DeviceUtils.showSnackBar(AppStringsException.fileType, context);
        return;
      }
      var file = result.paths.map((path) => File(path!)).toList()[0];
      recto ? rectoFile = file : versoFile = file;
      notifyListeners();
    } else {
      DeviceUtils.showSnackBar(AppStrings.unknownFile, context, true);
      return;
    }
  }

  void showFile(BuildContext context, File file) {
    final bool isImage = checkFileIsImage(file);

    showModalBottomSheet(
      useSafeArea: false,
      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height/2, minHeight: MediaQuery.of(context).size.height/2,
      minWidth: MediaQuery.of(context).size.width),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      context: context,
      builder: (__) {
        return Animator<double>(
          tween: Tween<double>(begin: 0.0, end: 1.0),
          cycles: null,
          repeats: null,
          curve: Curves.easeIn,
          duration: const Duration(seconds: 1),
          builder: (context, state, child) => Opacity(
            opacity: state.value,
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    height: 7,
                  ),
                  showFileItem(file,250,250),
                  const SizedBox(
                    height: 10,
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void showFiles(BuildContext context, List<File> files){
    showModalBottomSheet(
      useSafeArea: false,
      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height/2, minHeight: MediaQuery.of(context).size.height/2,
          minWidth: MediaQuery.of(context).size.width),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      context: context,
      builder: (__) {
        return Animator<double>(
          tween: Tween<double>(begin: 0.0, end: 1.0),
          cycles: null,
          repeats: null,
          curve: Curves.easeIn,
          duration: const Duration(seconds: 1),
          builder: (context, state, child) => Opacity(
            opacity: state.value,
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    height: 7,
                  ),
                  SizedBox(
                    height: 250,
                    child: GridView.builder(
                      gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisExtent: 150
                      ),
                      itemCount: files.length,
                      itemBuilder: (context,index){
                        return showFileItem(files[index]);
                      },
                    )
                  ),
                  const SizedBox(
                    height: 10,
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget showFileItem(File file, [double? ctWidth,double? ctHeight]){
    bool isImage = checkFileIsImage(file);
    return Container(
      width: ctWidth,
      height: ctHeight,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey.shade400,
          width: 0.5,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: isImage ? Image.file(file,fit: BoxFit.cover,)
          : Assets.images.png.defaultPdf.image(),
    );
  }

  bool checkFileIsImage(File file) {
    return file.path.toLowerCase().endsWith('.jpg') ||
        file.path.toLowerCase().endsWith('.jpeg') ||
        file.path.toLowerCase().endsWith('.png');
  }

  void clear(){
    _selectedInstitution = null;
    claimAdd = ClaimAdd();
    _claimObjetsList = [];
    _channels = [];
    _claimCategories = [];
    _claimObjets = [];
    _filterclaims = [];
    _claimDetail = null;
    _currencies = [];
    _isLoad = false;
    _filePickedList = [];
    _files = [];
    _cardIdTypes = [];
    _educations = [];
    _currentStep = 0;
    _institutions = [];
    _institutionCategories = [];
    _customerRelationships = [];
  }

  void clearForm(){
    _selectedInstitution = null;
    institutionCategory = null;
    _institutionsFilter.clear();
    claimAdd = ClaimAdd();
    versoFile = null;
    rectoFile = null;
    _currentStep = 0;
    _files.clear();
    _isLoad = false;
    _filePickedList.clear();

  }

  Future<String> base64Convert(File image) async {
    List<int> bytes = await image.readAsBytes();
    String blob = base64Encode(bytes);
    return blob;
  }

  Future<void> sendClaim(BuildContext context) async {
    claimAdd.request_channel = 'mobile';
    claimAdd.institution_id = _selectedInstitution?.id ?? '';
    claimAdd.short_description = claimAdd.description ?? '';
    await DeviceUtils.showLoadingDialog(context);
    try {
      final secureStorage = getIt.get<FlutterSecureStorage>();
      final token = await secureStorage.read(key: StorageConstants.token);
      claimAdd.email = token;
      final formData = dio.FormData();
      if (rectoFile != null) {
        formData.files.add(MapEntry(
          'recto',
          await dio.MultipartFile.fromFile(
            rectoFile!.path,
            filename: rectoFile!.path.split('/').last,
          ),
        ));
      }
      if (versoFile != null) {
        formData.files.add(MapEntry(
          'verso',
          await dio.MultipartFile.fromFile(
            versoFile!.path,
            filename: versoFile!.path.split('/').last,
          ),
        ));
      }

      final allFiles = [...filePickedList, ...files];
      for (final file in allFiles) {
        formData.files.add(MapEntry(
          'files[]',
          await dio.MultipartFile.fromFile(
            file.path,
            filename: file.path.split('/').last,
          ),
        ));
      }

      formData.fields.addAll([
        MapEntry('firstname', claimAdd.firstname ?? ''),
        MapEntry('lastname', claimAdd.lastname ?? ''),
        MapEntry('email', claimAdd.email ?? ''),
        MapEntry('gender', claimAdd.gender ?? ''),
        MapEntry('dateOfBirth', claimAdd.dateOfBirth ?? ''),
        MapEntry('event_occured_At', claimAdd.event_occured_At ?? ''),
        MapEntry('education', claimAdd.education ?? ''),
        MapEntry('typeOfId', claimAdd.typeOfId ?? ''),
        MapEntry('idNumber', claimAdd.idNumber ?? ''),
        MapEntry('address', claimAdd.address ?? ''),
        MapEntry('phone', claimAdd.phone ?? ''),
        MapEntry('region', claimAdd.region ?? ''),
        MapEntry('institution_id', claimAdd.institution_id.toString()),
        MapEntry('branch', claimAdd.branch ?? ''),
        MapEntry('account_number', claimAdd.account_number ?? ''),
        MapEntry('customer_relationship_id', claimAdd.customer_relationship_id ?? ''),
        MapEntry('request_channel', claimAdd.request_channel ?? ''),
        MapEntry('response_channel', claimAdd.response_channel ?? ''),
        MapEntry('claim_object_id', claimAdd.claim_object_id ?? ''),
        MapEntry('amountInvolded', claimAdd.amountInvolded ?? ''),
        MapEntry('amountCurrency', claimAdd.amountCurrency ?? ''),
        MapEntry('short_description', claimAdd.short_description ?? ''),
        MapEntry('description', claimAdd.description ?? ''),
        MapEntry('exceptation', claimAdd.exceptation ?? '')
      ]);
      final claimService = getIt.get<ClaimService>();
      final response = await claimService.storeClaim(formData,token!);
      response.fold(
            (l) {
              DeviceUtils.hideLoadingDialog(context);
              DeviceUtils.showSnackBar(AppStrings.claimIsNotAdded, context);
            },
            (r) {
              DeviceUtils.hideLoadingDialog(context);
              DeviceUtils.showSnackBar(AppStrings.claimIsAdded, context, false);
              context.go(ClaimView.pathName);
              fetUserClaims();
              clearForm();
        },
      );
    } catch (e) {
      DeviceUtils.hideLoadingDialog(context);
      DeviceUtils.showSnackBar(AppStrings.claimIsNotAdded, context);
      /*fetUserClaims();
      clearForm();
      context.go(ClaimView.pathName);*/
    }
  }
}
