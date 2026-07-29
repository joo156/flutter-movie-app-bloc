import 'package:flutter_bloc/flutter_bloc.dart';

import '../api/movies_api_service.dart';
import '../api/result.dart';
import '../model/response/movie_response.dart';

import 'movie_state.dart';

class MovieCubit extends Cubit<MovieState> {
  MovieCubit() : super(MovieInitial());

  Future<void> getNowPlayingMovies() async {
    emit(MovieLoading());

    Result<MovieResponse> result = await MoviesApiService.instance
        .fetchNowPlayingMovies();

    if (result is Success<MovieResponse>) {
      print("Cubit: Success");
      emit(MovieSuccess(result.data!));
    } else {
      print("Cubit: Failure");
      emit(MovieFailure((result as Failure).exception.message));
    }
  }
}
