import 'package:app2/The_movie_module/model/movie_detail_model.dart';
import 'package:app2/The_movie_module/model/person_detail_model.dart';
import 'package:app2/The_movie_module/model/person_model.dart';
import 'package:app2/The_movie_module/model/the_movie_model.dart';
import 'package:http/http.dart' as http;

const String apiKey = String.fromEnvironment(
  'TMDB_API_KEY',
  defaultValue: 'b5e9faacf684a6d328deb57827f736ef',
);

class MovieService {
  Uri _buildUri(String path) {
    if (apiKey.isEmpty) {
      throw StateError(
        'TMDB_API_KEY is not set. Run the app with --dart-define=TMDB_API_KEY=your_key',
      );
    }

    return Uri.https(
      'api.themoviedb.org',
      '/3/movie/$path',
      <String, String>{'api_key': apiKey},
    );
  }

  Uri _buildPersonUri(String path) {
    if (apiKey.isEmpty) {
      throw StateError(
        'TMDB_API_KEY is not set. Run the app with --dart-define=TMDB_API_KEY=your_key',
      );
    }

    return Uri.https(
      'api.themoviedb.org',
      '/3/person/$path',
      <String, String>{'api_key': apiKey},
    );
  }

  Future<TheMovieModel> read() async {
    try {
      final response = await http.get(_buildUri('popular'));
      if (response.statusCode == 200) {
        return theMovieModelFromJson(response.body);
      } else {
        throw Exception(
          "TMDB request failed (${response.statusCode}): ${response.body}",
        );
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<MovieDetailModel> get(String movieId) async {
    try {
      if (movieId.trim().isEmpty) {
        throw ArgumentError.value(movieId, 'movieId', 'Movie ID cannot be empty');
      }

      final response = await http.get(_buildUri(movieId));
      if (response.statusCode == 200) {
        return movieDetailModelFromJson(response.body);
      } else {
        throw Exception(
          "TMDB request failed (${response.statusCode}): ${response.body}",
        );
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<PersonPopularModel> readPeople() async {
    try {
      final response = await http.get(_buildPersonUri('popular'));
      if (response.statusCode == 200) {
        return personPopularModelFromJson(response.body);
      } else {
        throw Exception(
          "TMDB request failed (${response.statusCode}): ${response.body}",
        );
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<PersonDetailModel> getPerson(String personId) async {
    try {
      if (personId.trim().isEmpty) {
        throw ArgumentError.value(
          personId,
          'personId',
          'Person ID cannot be empty',
        );
      }

      final response = await http.get(_buildPersonUri(personId));
      if (response.statusCode == 200) {
        return personDetailModelFromJson(response.body);
      } else {
        throw Exception(
          "TMDB request failed (${response.statusCode}): ${response.body}",
        );
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
