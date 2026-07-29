import 'package:dio/dio.dart';

import 'api_constants.dart';
import 'api_service.dart';
import 'dio_client.dart';
import 'api_exception.dart';
import 'result.dart';

import '../model/response/movie_response.dart';

class MoviesApiService {
  MoviesApiService._();

  static final MoviesApiService instance = MoviesApiService._();

  Future<Result<MovieResponse>> fetchNowPlayingMovies() async {
    ApiService apiService = ApiService(DioClient.getClient());

    return apiService.request(() async {
      Response response = await apiService.dio.get(
        ApiConstants.nowPlayingEndPoint,
      );

      if (response.statusCode == 200) {
        return Success(MovieResponse.fromJson(response.data));
      } else {
        return Failure(
          ApiException(response.statusMessage ?? 'An error occurred'),
        );
      }
    });
  }
}
