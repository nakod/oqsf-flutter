// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActivationModel _$ActivationModelFromJson(Map<String, dynamic> json) =>
    ActivationModel(
      userId: json['userId'] as String?,
      code: json['code'] as String?,
      action: json['action'] as String?,
    );

Map<String, dynamic> _$ActivationModelToJson(ActivationModel instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'action': instance.action,
      'code': instance.code,
    };
