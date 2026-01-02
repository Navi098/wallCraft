import 'package:json_annotation/json_annotation.dart';

part 'page_response.g.dart';
@JsonSerializable(genericArgumentFactories: true,includeIfNull: false, explicitToJson: true)
class PageResponse<T> {
  List<T>? items;
  String? message;

  PageResponse({this.items, this.message});

  factory PageResponse.fromJson(
      dynamic json,
      T Function(dynamic json) fromJsonT,
      ) {
    return PageResponse<T>(
      items: (json as List).map((e) => fromJsonT(e)).toList(),
      message: "success",
    );
  }
}
