import 'package:json_annotation/json_annotation.dart';

part 'data_response.g.dart';
@JsonSerializable(genericArgumentFactories: true,includeIfNull: false,explicitToJson: true)
class DataResponse<TModel>{
  bool? isSuccess;
  bool? is_favourite;
  String? error;
  String? message;
  TModel? data;
  TModel? main_data;


  int? code;
  bool? apiStatus;
  String? token;

  bool? hasBusiness;


  DataResponse({this.isSuccess, this.error, this.message,  this.code, this.apiStatus,this.main_data, this.token, this.hasBusiness,this.is_favourite});

  factory DataResponse.fromJson(Map<String, dynamic> json, TModel Function(Object? json) fromJsonT,) => _$DataResponseFromJson(json, fromJsonT);
  Map<String, dynamic> toJson(Object Function(TModel value) toJsonT) => _$DataResponseToJson(this, toJsonT);

}