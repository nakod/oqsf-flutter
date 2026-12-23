import 'package:json_annotation/json_annotation.dart';
part 'sign_model.g.dart';

@JsonSerializable()
class SignModel {
  String? deviceId;
  String? model;
  String? email;

  SignModel({
    this.deviceId,
    this.model,
    this.email
  });

  Map<String,dynamic> toJson() => _$SignModelToJson(this);
  factory SignModel.fromJson(Map<String,dynamic> json) =>
      _$SignModelFromJson(json);
}