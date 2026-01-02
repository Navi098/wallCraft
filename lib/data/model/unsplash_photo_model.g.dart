// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unsplash_photo_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UnsplashPhotoModel _$UnsplashPhotoModelFromJson(Map<String, dynamic> json) =>
    UnsplashPhotoModel(
      id: json['id'] as String?,
      slug: json['slug'] as String?,
      urls: json['urls'] == null
          ? null
          : Urls.fromJson(json['urls'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UnsplashPhotoModelToJson(UnsplashPhotoModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'slug': ?instance.slug,
      'urls': ?instance.urls?.toJson(),
    };

Urls _$UrlsFromJson(Map<String, dynamic> json) => Urls(
  raw: json['raw'] as String?,
  regular: json['regular'] as String?,
  full: json['full'] as String?,
  small: json['small'] as String?,
  small_s3: json['small_s3'] as String?,
  thumb: json['thumb'] as String?,
);

Map<String, dynamic> _$UrlsToJson(Urls instance) => <String, dynamic>{
  'raw': ?instance.raw,
  'full': ?instance.full,
  'regular': ?instance.regular,
  'small': ?instance.small,
  'thumb': ?instance.thumb,
  'small_s3': ?instance.small_s3,
};
