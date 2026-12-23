import 'package:json_annotation/json_annotation.dart';
part 'activation_model.g.dart';

@JsonSerializable()
class ActivationModel {
  String? userId;
  String? action;
  String? code;

  ActivationModel({
    this.userId,
    this.code,
    this.action
  });

  Map<String,dynamic> toJson() => _$ActivationModelToJson(this);
  factory ActivationModel.fromJson(Map<String,dynamic> json) =>
      _$ActivationModelFromJson(json);
}