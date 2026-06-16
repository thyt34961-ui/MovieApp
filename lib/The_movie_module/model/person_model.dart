import 'dart:convert';

PersonPopularModel personPopularModelFromJson(String str) =>
    PersonPopularModel.fromJson(json.decode(str) as Map<String, dynamic>);

String personPopularModelToJson(PersonPopularModel data) =>
    json.encode(data.toJson());

class PersonPopularModel {
  final int page;
  final List<PersonResult> results;
  final int totalPages;
  final int totalResults;

  const PersonPopularModel({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory PersonPopularModel.fromJson(Map<String, dynamic> json) {
    return PersonPopularModel(
      page: (json['page'] as num?)?.toInt() ?? 1,
      results: (json['results'] as List<dynamic>? ?? const [])
          .map((item) => PersonResult.fromJson(item as Map<String, dynamic>))
          .toList(),
      totalPages: (json['total_pages'] as num?)?.toInt() ?? 1,
      totalResults: (json['total_results'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'page': page,
        'results': results.map((x) => x.toJson()).toList(),
        'total_pages': totalPages,
        'total_results': totalResults,
      };
}

class PersonResult {
  final bool adult;
  final int id;
  final String name;
  final double popularity;
  final String? profilePath;
  final String? knownForDepartment;
  final List<KnownForTitle> knownFor;

  const PersonResult({
    required this.adult,
    required this.id,
    required this.name,
    required this.popularity,
    required this.profilePath,
    required this.knownForDepartment,
    required this.knownFor,
  });

  factory PersonResult.fromJson(Map<String, dynamic> json) {
    return PersonResult(
      adult: json['adult'] as bool? ?? false,
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      popularity: (json['popularity'] as num?)?.toDouble() ?? 0,
      profilePath: json['profile_path'] as String?,
      knownForDepartment: json['known_for_department'] as String?,
      knownFor: (json['known_for'] as List<dynamic>? ?? const [])
          .map((item) => KnownForTitle.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'adult': adult,
        'id': id,
        'name': name,
        'popularity': popularity,
        'profile_path': profilePath,
        'known_for_department': knownForDepartment,
        'known_for': knownFor.map((x) => x.toJson()).toList(),
      };
}

class KnownForTitle {
  final String mediaType;
  final String title;

  const KnownForTitle({
    required this.mediaType,
    required this.title,
  });

  factory KnownForTitle.fromJson(Map<String, dynamic> json) {
    final title = (json['title'] as String?) ??
        (json['name'] as String?) ??
        'Untitled';

    return KnownForTitle(
      mediaType: json['media_type'] as String? ?? '',
      title: title,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'media_type': mediaType,
        'title': title,
      };
}
