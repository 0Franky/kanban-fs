// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LessonImpl _$$LessonImplFromJson(Map<String, dynamic> json) => _$LessonImpl(
  id: json['id'] as String,
  date: json['date'] as String,
  problem: json['problem'] as String,
  solution: json['solution'] as String,
  repos:
      (json['repos'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$$LessonImplToJson(_$LessonImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date,
      'problem': instance.problem,
      'solution': instance.solution,
      'repos': instance.repos,
      'tags': instance.tags,
    };

_$LessonsStoreImpl _$$LessonsStoreImplFromJson(Map<String, dynamic> json) =>
    _$LessonsStoreImpl(
      lessons:
          (json['lessons'] as List<dynamic>?)
              ?.map((e) => Lesson.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$LessonsStoreImplToJson(_$LessonsStoreImpl instance) =>
    <String, dynamic>{'lessons': instance.lessons};
