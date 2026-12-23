import 'package:json_annotation/json_annotation.dart';
import 'package:oqsf_flutter_app/app/core/domain/auth/account_model.dart';
part 'claimer.g.dart';

@JsonSerializable()
class Claimer {
  String? id;
  String? firstname;
  String? lastname;
  String? email;
  String? phone;
  String? rectoFileName;
  String? versoFileName;
  String? gender;
  String? address;
  String? education;
  String? modelName;
  List<String>? deviceId;
  String? cardIdType;
  String? cardIdNumber;
  List<String>? feedbackPreferredChannels;

  Claimer({
    this.id,
    this.firstname,
    this.lastname,
    this.email,
    this.phone,
    this.rectoFileName,
    this.versoFileName,
    this.gender,
    this.address,
    this.deviceId,
    this.modelName,
    this.education,
    this.cardIdType,
    this.cardIdNumber,
    this.feedbackPreferredChannels
  });

  Map<String,dynamic> toJson() => _$ClaimerToJson(this);
  factory Claimer.fromJson(Map<String,dynamic> json) =>
      _$ClaimerFromJson(json);
}

@JsonSerializable()
class ClaimerEditModel{
   String? firstname;
   String? lastname;
   String? email;
   String? phone;
   String? address;
   String? gender;

   ClaimerEditModel({
     this.firstname,
     this.lastname,
     this.email,
     this.phone,
     this.address,
     this.gender
   });

   Map<String,dynamic> toJson() => _$ClaimerEditModelToJson(this);
   factory ClaimerEditModel.fromJson(Map<String,dynamic> json) =>
       _$ClaimerEditModelFromJson(json);

   factory ClaimerEditModel.defaultFrom(AccountModel? model){
     return ClaimerEditModel(
        firstname: model?.firstname,
         lastname: model?.lastname,
         phone: model?.phone,
         email: model?.email,
         address: model?.address,
         gender: model?.gender
     );
   }
}