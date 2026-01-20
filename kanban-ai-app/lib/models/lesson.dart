import 'package:freezed_annotation/freezed_annotation.dart';

part 'lesson.freezed.dart';
part 'lesson.g.dart';

/// Lesson learned from past task executions
@freezed
class Lesson with _$Lesson {
  const factory Lesson({
    required String id,
    required String date,
    required String problem,
    required String solution,
    @Default([]) List<String> repos,
    @Default([]) List<String> tags,
  }) = _Lesson;

  factory Lesson.fromJson(Map<String, dynamic> json) => _$LessonFromJson(json);
}

/// Lessons store container
@freezed
class LessonsStore with _$LessonsStore {
  const factory LessonsStore({
    @Default([]) List<Lesson> lessons,
  }) = _LessonsStore;

  factory LessonsStore.fromJson(Map<String, dynamic> json) =>
      _$LessonsStoreFromJson(json);
}
