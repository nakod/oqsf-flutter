// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountModel _$AccountModelFromJson(Map<String, dynamic> json) => AccountModel(
  id: json['id'] as String?,
  firstname: json['firstname'] as String?,
  lastname: json['lastname'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  rectoFileName: json['rectoFileName'] as String?,
  versoFileName: json['versoFileName'] as String?,
  gender: json['gender'] as String?,
  address: json['address'] as String?,
  deviceId: (json['deviceId'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  modelName: json['modelName'] as String?,
  education: json['education'] as String?,
  cardIdType: json['cardIdType'] as String?,
  cardIdNumber: json['cardIdNumber'] as String?,
  feedbackPreferredChannels:
      (json['feedbackPreferredChannels'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
  lastConnectedAt: json['lastConnectedAt'] == null
      ? null
      : DateTime.parse(json['lastConnectedAt'] as String),
);

Map<String, dynamic> _$AccountModelToJson(AccountModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstname': instance.firstname,
      'lastname': instance.lastname,
      'email': instance.email,
      'phone': instance.phone,
      'rectoFileName': instance.rectoFileName,
      'versoFileName': instance.versoFileName,
      'gender': instance.gender,
      'address': instance.address,
      'education': instance.education,
      'modelName': instance.modelName,
      'deviceId': instance.deviceId,
      'lastConnectedAt': instance.lastConnectedAt?.toIso8601String(),
      'cardIdType': instance.cardIdType,
      'cardIdNumber': instance.cardIdNumber,
      'feedbackPreferredChannels': instance.feedbackPreferredChannels,
    };
