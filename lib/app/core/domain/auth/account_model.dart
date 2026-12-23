import 'package:json_annotation/json_annotation.dart';
part 'account_model.g.dart';

@JsonSerializable()
class AccountModel{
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
  DateTime? lastConnectedAt;
  String? cardIdType;
  String? cardIdNumber;
  List<String>? feedbackPreferredChannels;

  AccountModel({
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
    this.feedbackPreferredChannels,
    this.lastConnectedAt
 });

  Map<String,dynamic> toJson() => _$AccountModelToJson(this);
  factory AccountModel.fromJson(Map<String,dynamic> json) =>
      _$AccountModelFromJson(json);

  factory AccountModel.defaultFrom(AccountModel? account){
    return AccountModel(
      id: null,
      email:  account?.email,
      firstname: account?.firstname,
      lastname: account?.lastname,
      phone: account?.phone,
      gender: account?.gender,
      address: account?.address,
      education: account?.education,
      lastConnectedAt: account?.lastConnectedAt,
      cardIdType: account?.cardIdType,
      cardIdNumber: account?.cardIdNumber,
      feedbackPreferredChannels: account?.feedbackPreferredChannels,
      rectoFileName: account?.versoFileName,
      versoFileName: account?.versoFileName
    );
  }
}