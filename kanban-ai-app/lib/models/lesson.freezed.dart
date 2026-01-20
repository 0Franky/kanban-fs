// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Lesson _$LessonFromJson(Map<String, dynamic> json) {
  return _Lesson.fromJson(json);
}

/// @nodoc
mixin _$Lesson {
  String get id => throw _privateConstructorUsedError;
  String get date => throw _privateConstructorUsedError;
  String get problem => throw _privateConstructorUsedError;
  String get solution => throw _privateConstructorUsedError;
  List<String> get repos => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;

  /// Serializes this Lesson to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Lesson
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LessonCopyWith<Lesson> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LessonCopyWith<$Res> {
  factory $LessonCopyWith(Lesson value, $Res Function(Lesson) then) =
      _$LessonCopyWithImpl<$Res, Lesson>;
  @useResult
  $Res call({
    String id,
    String date,
    String problem,
    String solution,
    List<String> repos,
    List<String> tags,
  });
}

/// @nodoc
class _$LessonCopyWithImpl<$Res, $Val extends Lesson>
    implements $LessonCopyWith<$Res> {
  _$LessonCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Lesson
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? problem = null,
    Object? solution = null,
    Object? repos = null,
    Object? tags = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as String,
            problem: null == problem
                ? _value.problem
                : problem // ignore: cast_nullable_to_non_nullable
                      as String,
            solution: null == solution
                ? _value.solution
                : solution // ignore: cast_nullable_to_non_nullable
                      as String,
            repos: null == repos
                ? _value.repos
                : repos // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LessonImplCopyWith<$Res> implements $LessonCopyWith<$Res> {
  factory _$$LessonImplCopyWith(
    _$LessonImpl value,
    $Res Function(_$LessonImpl) then,
  ) = __$$LessonImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String date,
    String problem,
    String solution,
    List<String> repos,
    List<String> tags,
  });
}

/// @nodoc
class __$$LessonImplCopyWithImpl<$Res>
    extends _$LessonCopyWithImpl<$Res, _$LessonImpl>
    implements _$$LessonImplCopyWith<$Res> {
  __$$LessonImplCopyWithImpl(
    _$LessonImpl _value,
    $Res Function(_$LessonImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Lesson
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? problem = null,
    Object? solution = null,
    Object? repos = null,
    Object? tags = null,
  }) {
    return _then(
      _$LessonImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String,
        problem: null == problem
            ? _value.problem
            : problem // ignore: cast_nullable_to_non_nullable
                  as String,
        solution: null == solution
            ? _value.solution
            : solution // ignore: cast_nullable_to_non_nullable
                  as String,
        repos: null == repos
            ? _value._repos
            : repos // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LessonImpl implements _Lesson {
  const _$LessonImpl({
    required this.id,
    required this.date,
    required this.problem,
    required this.solution,
    final List<String> repos = const [],
    final List<String> tags = const [],
  }) : _repos = repos,
       _tags = tags;

  factory _$LessonImpl.fromJson(Map<String, dynamic> json) =>
      _$$LessonImplFromJson(json);

  @override
  final String id;
  @override
  final String date;
  @override
  final String problem;
  @override
  final String solution;
  final List<String> _repos;
  @override
  @JsonKey()
  List<String> get repos {
    if (_repos is EqualUnmodifiableListView) return _repos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_repos);
  }

  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  String toString() {
    return 'Lesson(id: $id, date: $date, problem: $problem, solution: $solution, repos: $repos, tags: $tags)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LessonImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.problem, problem) || other.problem == problem) &&
            (identical(other.solution, solution) ||
                other.solution == solution) &&
            const DeepCollectionEquality().equals(other._repos, _repos) &&
            const DeepCollectionEquality().equals(other._tags, _tags));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    date,
    problem,
    solution,
    const DeepCollectionEquality().hash(_repos),
    const DeepCollectionEquality().hash(_tags),
  );

  /// Create a copy of Lesson
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LessonImplCopyWith<_$LessonImpl> get copyWith =>
      __$$LessonImplCopyWithImpl<_$LessonImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LessonImplToJson(this);
  }
}

abstract class _Lesson implements Lesson {
  const factory _Lesson({
    required final String id,
    required final String date,
    required final String problem,
    required final String solution,
    final List<String> repos,
    final List<String> tags,
  }) = _$LessonImpl;

  factory _Lesson.fromJson(Map<String, dynamic> json) = _$LessonImpl.fromJson;

  @override
  String get id;
  @override
  String get date;
  @override
  String get problem;
  @override
  String get solution;
  @override
  List<String> get repos;
  @override
  List<String> get tags;

  /// Create a copy of Lesson
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LessonImplCopyWith<_$LessonImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LessonsStore _$LessonsStoreFromJson(Map<String, dynamic> json) {
  return _LessonsStore.fromJson(json);
}

/// @nodoc
mixin _$LessonsStore {
  List<Lesson> get lessons => throw _privateConstructorUsedError;

  /// Serializes this LessonsStore to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LessonsStore
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LessonsStoreCopyWith<LessonsStore> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LessonsStoreCopyWith<$Res> {
  factory $LessonsStoreCopyWith(
    LessonsStore value,
    $Res Function(LessonsStore) then,
  ) = _$LessonsStoreCopyWithImpl<$Res, LessonsStore>;
  @useResult
  $Res call({List<Lesson> lessons});
}

/// @nodoc
class _$LessonsStoreCopyWithImpl<$Res, $Val extends LessonsStore>
    implements $LessonsStoreCopyWith<$Res> {
  _$LessonsStoreCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LessonsStore
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? lessons = null}) {
    return _then(
      _value.copyWith(
            lessons: null == lessons
                ? _value.lessons
                : lessons // ignore: cast_nullable_to_non_nullable
                      as List<Lesson>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LessonsStoreImplCopyWith<$Res>
    implements $LessonsStoreCopyWith<$Res> {
  factory _$$LessonsStoreImplCopyWith(
    _$LessonsStoreImpl value,
    $Res Function(_$LessonsStoreImpl) then,
  ) = __$$LessonsStoreImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Lesson> lessons});
}

/// @nodoc
class __$$LessonsStoreImplCopyWithImpl<$Res>
    extends _$LessonsStoreCopyWithImpl<$Res, _$LessonsStoreImpl>
    implements _$$LessonsStoreImplCopyWith<$Res> {
  __$$LessonsStoreImplCopyWithImpl(
    _$LessonsStoreImpl _value,
    $Res Function(_$LessonsStoreImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LessonsStore
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? lessons = null}) {
    return _then(
      _$LessonsStoreImpl(
        lessons: null == lessons
            ? _value._lessons
            : lessons // ignore: cast_nullable_to_non_nullable
                  as List<Lesson>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LessonsStoreImpl implements _LessonsStore {
  const _$LessonsStoreImpl({final List<Lesson> lessons = const []})
    : _lessons = lessons;

  factory _$LessonsStoreImpl.fromJson(Map<String, dynamic> json) =>
      _$$LessonsStoreImplFromJson(json);

  final List<Lesson> _lessons;
  @override
  @JsonKey()
  List<Lesson> get lessons {
    if (_lessons is EqualUnmodifiableListView) return _lessons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lessons);
  }

  @override
  String toString() {
    return 'LessonsStore(lessons: $lessons)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LessonsStoreImpl &&
            const DeepCollectionEquality().equals(other._lessons, _lessons));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_lessons));

  /// Create a copy of LessonsStore
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LessonsStoreImplCopyWith<_$LessonsStoreImpl> get copyWith =>
      __$$LessonsStoreImplCopyWithImpl<_$LessonsStoreImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LessonsStoreImplToJson(this);
  }
}

abstract class _LessonsStore implements LessonsStore {
  const factory _LessonsStore({final List<Lesson> lessons}) =
      _$LessonsStoreImpl;

  factory _LessonsStore.fromJson(Map<String, dynamic> json) =
      _$LessonsStoreImpl.fromJson;

  @override
  List<Lesson> get lessons;

  /// Create a copy of LessonsStore
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LessonsStoreImplCopyWith<_$LessonsStoreImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
