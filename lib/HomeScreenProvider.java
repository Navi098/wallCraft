class HomeScreenProvider {
  late Dio _dio;

  Future<PageResponse<UnsplashPhotoModel?>> getPhotos({
    int page = 1,
    int perPage = 30,
  }) async {
    try {
      Response response = await _dio.get(
        ApiConstants.getPhotos,
        queryParameters: {
          "page": page,
          "per_page": perPage,
        },
        options: Options(
          headers: {
            "Authorization": "Client-ID ${Strings.unSplashKey}",
          },
        ),
      );

      return PageResponse<UnsplashPhotoModel>.fromJson(
        response.data,
        (data) => UnsplashPhotoModel.fromJson(data),
      );
    } catch (e) {
      return PageResponse(message: "error");
    }
  }
}
