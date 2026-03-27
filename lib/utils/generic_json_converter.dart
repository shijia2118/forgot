import 'package:json_annotation/json_annotation.dart';

class GenericJsonConverter<T> implements JsonConverter<T?, Object?> {
  const GenericJsonConverter();

  static Type typeOf<T>() => T;

  @override
  T fromJson(Object? json) {
    if (json is List<dynamic>) {
      if (T == typeOf<List<String>?>()) {
        return json.map((e) => e as String).toList() as T;
      }
    }

    if (json is Map<String, dynamic>) {
      // if (T == typeOf<ProjectViewsSummary?>()) {
      //   return ProjectViewsSummary.fromJson(json) as T;
      // }
    }
    return json as T;
  }

  @override
  Object? toJson(T? object) {
    return object;
  }
}
