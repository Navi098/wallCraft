
import 'package:dio/dio.dart' show Dio, Response, Options;
import 'package:wallaper_app/data/api_provider/api_constant.dart';
import 'package:wallaper_app/data/model/unsplash_photo_model.dart';
import '../../utils/string.dart' show Strings;
import '../shared/page_response.dart' show PageResponse;

class HomeScreenProvider {
  late Dio _dio;

  HomeScreenProvider() {
    _dio = Dio(); // Initialize Dio
  }

  Future<PageResponse<UnsplashPhotoModel?>> getPhotos({
    int page = 1,
    int perPage = 30, // ✅ MAX allowed
  }) async {
    try {
      final response = await _dio.get(
        ApiConstants.getPhotos,
        queryParameters: {
          "page": page,
          "per_page": perPage,
        },
        options: Options(
          headers: {
            "Authorization":
            "Client-ID ${Strings.unSplashKey}",
          },
        ),
      );

      return PageResponse<UnsplashPhotoModel>.fromJson(
        response.data,
            (data) =>
            UnsplashPhotoModel.fromJson(data),
      );
    } catch (e) {
      return PageResponse(message: "error");
    }
  }

}
