import 'package:json_annotation/json_annotation.dart';
part 'unsplash_photo_model.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class UnsplashPhotoModel {

  String? id;
  String? slug;
  Urls? urls;


  UnsplashPhotoModel({
    this.id,
    this.slug,
    this.urls,
});
  factory UnsplashPhotoModel.fromJson(Map<String, dynamic> json) =>
      _$UnsplashPhotoModelFromJson(json);

  Map<String, dynamic> toJson() => _$UnsplashPhotoModelToJson(this);

}

@JsonSerializable(includeIfNull: false)
class Urls{
  String? raw;
  String? full;
  String? regular;
  String? small;
  String? thumb;
  String? small_s3;

  Urls({
    this.raw,
    this.regular,
    this.full,
    this.small,
    this.small_s3,
    this.thumb,
});

  factory Urls.fromJson(Map<String, dynamic> json) =>
      _$UrlsFromJson(json);

  Map<String, dynamic> toJson() => _$UrlsToJson(this);
}