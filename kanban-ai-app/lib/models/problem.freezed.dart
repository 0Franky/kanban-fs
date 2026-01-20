// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'problem.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ProblemSpec _$ProblemSpecFromJson(Map<String, dynamic> json) {
  return _ProblemSpec.fromJson(json);
}

/// @nodoc
mixin _$ProblemSpec {
  String get what => throw _privateConstructorUsedError;
  String get expected => throw _privateConstructorUsedError;
  String get actual => throw _privateConstructorUsedError;
  List<String> get acceptance => throw _privateConstructorUsedError;
  List<String> get constraints => throw _privateConstructorUsedError;

  /// Serializes this ProblemSpec to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProblemSpec
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProblemSpecCopyWith<ProblemSpec> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProblemSpecCopyWith<$Res> {
  factory $ProblemSpecCopyWith(
    ProblemSpec value,
    $Res Function(ProblemSpec) then,
  ) = _$ProblemSpecCopyWithImpl<$Res, ProblemSpec>;
  @useResult
  $Res call({
    String what,
    String expected,
    String actual,
    List<String> acceptance,
    List<String> constraints,
  });
}

/// @nodoc
class _$ProblemSpecCopyWithImpl<$Res, $Val extends ProblemSpec>
    implements $ProblemSpecCopyWith<$Res> {
  _$ProblemSpecCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProblemSpec
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? what = null,
    Object? expected = null,
    Object? actual = null,
    Object? acceptance = null,
    Object? constraints = null,
  }) {
    return _then(
      _value.copyWith(
            what: null == what
                ? _value.what
                : what // ignore: cast_nullable_to_non_nullable
                      as String,
            expected: null == expected
                ? _value.expected
                : expected // ignore: cast_nullable_to_non_nullable
                      as String,
            actual: null == actual
                ? _value.actual
                : actual // ignore: cast_nullable_to_non_nullable
                      as String,
            acceptance: null == acceptance
                ? _value.acceptance
                : acceptance // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            constraints: null == constraints
                ? _value.constraints
                : constraints // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ProblemSpecImplCopyWith<$Res>
    implements $ProblemSpecCopyWith<$Res> {
  factory _$$ProblemSpecImplCopyWith(
    _$ProblemSpecImpl value,
    $Res Function(_$ProblemSpecImpl) then,
  ) = __$$ProblemSpecImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String what,
    String expected,
    String actual,
    List<String> acceptance,
    List<String> constraints,
  });
}

/// @nodoc
class __$$ProblemSpecImplCopyWithImpl<$Res>
    extends _$ProblemSpecCopyWithImpl<$Res, _$ProblemSpecImpl>
    implements _$$ProblemSpecImplCopyWith<$Res> {
  __$$ProblemSpecImplCopyWithImpl(
    _$ProblemSpecImpl _value,
    $Res Function(_$ProblemSpecImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProblemSpec
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? what = null,
    Object? expected = null,
    Object? actual = null,
    Object? acceptance = null,
    Object? constraints = null,
  }) {
    return _then(
      _$ProblemSpecImpl(
        what: null == what
            ? _value.what
            : what // ignore: cast_nullable_to_non_nullable
                  as String,
        expected: null == expected
            ? _value.expected
            : expected // ignore: cast_nullable_to_non_nullable
                  as String,
        actual: null == actual
            ? _value.actual
            : actual // ignore: cast_nullable_to_non_nullable
                  as String,
        acceptance: null == acceptance
            ? _value._acceptance
            : acceptance // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        constraints: null == constraints
            ? _value._constraints
            : constraints // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProblemSpecImpl implements _ProblemSpec {
  const _$ProblemSpecImpl({
    required this.what,
    required this.expected,
    required this.actual,
    final List<String> acceptance = const [],
    final List<String> constraints = const [],
  }) : _acceptance = acceptance,
       _constraints = constraints;

  factory _$ProblemSpecImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProblemSpecImplFromJson(json);

  @override
  final String what;
  @override
  final String expected;
  @override
  final String actual;
  final List<String> _acceptance;
  @override
  @JsonKey()
  List<String> get acceptance {
    if (_acceptance is EqualUnmodifiableListView) return _acceptance;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_acceptance);
  }

  final List<String> _constraints;
  @override
  @JsonKey()
  List<String> get constraints {
    if (_constraints is EqualUnmodifiableListView) return _constraints;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_constraints);
  }

  @override
  String toString() {
    return 'ProblemSpec(what: $what, expected: $expected, actual: $actual, acceptance: $acceptance, constraints: $constraints)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProblemSpecImpl &&
            (identical(other.what, what) || other.what == what) &&
            (identical(other.expected, expected) ||
                other.expected == expected) &&
            (identical(other.actual, actual) || other.actual == actual) &&
            const DeepCollectionEquality().equals(
              other._acceptance,
              _acceptance,
            ) &&
            const DeepCollectionEquality().equals(
              other._constraints,
              _constraints,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    what,
    expected,
    actual,
    const DeepCollectionEquality().hash(_acceptance),
    const DeepCollectionEquality().hash(_constraints),
  );

  /// Create a copy of ProblemSpec
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProblemSpecImplCopyWith<_$ProblemSpecImpl> get copyWith =>
      __$$ProblemSpecImplCopyWithImpl<_$ProblemSpecImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProblemSpecImplToJson(this);
  }
}

abstract class _ProblemSpec implements ProblemSpec {
  const factory _ProblemSpec({
    required final String what,
    required final String expected,
    required final String actual,
    final List<String> acceptance,
    final List<String> constraints,
  }) = _$ProblemSpecImpl;

  factory _ProblemSpec.fromJson(Map<String, dynamic> json) =
      _$ProblemSpecImpl.fromJson;

  @override
  String get what;
  @override
  String get expected;
  @override
  String get actual;
  @override
  List<String> get acceptance;
  @override
  List<String> get constraints;

  /// Create a copy of ProblemSpec
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProblemSpecImplCopyWith<_$ProblemSpecImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FileReference _$FileReferenceFromJson(Map<String, dynamic> json) {
  return _FileReference.fromJson(json);
}

/// @nodoc
mixin _$FileReference {
  String get repo => throw _privateConstructorUsedError;
  String get path => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;

  /// Serializes this FileReference to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FileReference
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FileReferenceCopyWith<FileReference> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FileReferenceCopyWith<$Res> {
  factory $FileReferenceCopyWith(
    FileReference value,
    $Res Function(FileReference) then,
  ) = _$FileReferenceCopyWithImpl<$Res, FileReference>;
  @useResult
  $Res call({String repo, String path, String reason});
}

/// @nodoc
class _$FileReferenceCopyWithImpl<$Res, $Val extends FileReference>
    implements $FileReferenceCopyWith<$Res> {
  _$FileReferenceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FileReference
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? repo = null, Object? path = null, Object? reason = null}) {
    return _then(
      _value.copyWith(
            repo: null == repo
                ? _value.repo
                : repo // ignore: cast_nullable_to_non_nullable
                      as String,
            path: null == path
                ? _value.path
                : path // ignore: cast_nullable_to_non_nullable
                      as String,
            reason: null == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FileReferenceImplCopyWith<$Res>
    implements $FileReferenceCopyWith<$Res> {
  factory _$$FileReferenceImplCopyWith(
    _$FileReferenceImpl value,
    $Res Function(_$FileReferenceImpl) then,
  ) = __$$FileReferenceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String repo, String path, String reason});
}

/// @nodoc
class __$$FileReferenceImplCopyWithImpl<$Res>
    extends _$FileReferenceCopyWithImpl<$Res, _$FileReferenceImpl>
    implements _$$FileReferenceImplCopyWith<$Res> {
  __$$FileReferenceImplCopyWithImpl(
    _$FileReferenceImpl _value,
    $Res Function(_$FileReferenceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FileReference
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? repo = null, Object? path = null, Object? reason = null}) {
    return _then(
      _$FileReferenceImpl(
        repo: null == repo
            ? _value.repo
            : repo // ignore: cast_nullable_to_non_nullable
                  as String,
        path: null == path
            ? _value.path
            : path // ignore: cast_nullable_to_non_nullable
                  as String,
        reason: null == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FileReferenceImpl implements _FileReference {
  const _$FileReferenceImpl({
    required this.repo,
    required this.path,
    required this.reason,
  });

  factory _$FileReferenceImpl.fromJson(Map<String, dynamic> json) =>
      _$$FileReferenceImplFromJson(json);

  @override
  final String repo;
  @override
  final String path;
  @override
  final String reason;

  @override
  String toString() {
    return 'FileReference(repo: $repo, path: $path, reason: $reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FileReferenceImpl &&
            (identical(other.repo, repo) || other.repo == repo) &&
            (identical(other.path, path) || other.path == path) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, repo, path, reason);

  /// Create a copy of FileReference
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FileReferenceImplCopyWith<_$FileReferenceImpl> get copyWith =>
      __$$FileReferenceImplCopyWithImpl<_$FileReferenceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FileReferenceImplToJson(this);
  }
}

abstract class _FileReference implements FileReference {
  const factory _FileReference({
    required final String repo,
    required final String path,
    required final String reason,
  }) = _$FileReferenceImpl;

  factory _FileReference.fromJson(Map<String, dynamic> json) =
      _$FileReferenceImpl.fromJson;

  @override
  String get repo;
  @override
  String get path;
  @override
  String get reason;

  /// Create a copy of FileReference
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FileReferenceImplCopyWith<_$FileReferenceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProblemAnalysis _$ProblemAnalysisFromJson(Map<String, dynamic> json) {
  return _ProblemAnalysis.fromJson(json);
}

/// @nodoc
mixin _$ProblemAnalysis {
  @JsonKey(name: 'filesRelevant')
  List<FileReference> get filesRelevant => throw _privateConstructorUsedError;
  @JsonKey(name: 'rootCauses')
  List<String> get rootCauses => throw _privateConstructorUsedError;
  @JsonKey(name: 'suggestedApproach')
  String get suggestedApproach => throw _privateConstructorUsedError;

  /// Serializes this ProblemAnalysis to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProblemAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProblemAnalysisCopyWith<ProblemAnalysis> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProblemAnalysisCopyWith<$Res> {
  factory $ProblemAnalysisCopyWith(
    ProblemAnalysis value,
    $Res Function(ProblemAnalysis) then,
  ) = _$ProblemAnalysisCopyWithImpl<$Res, ProblemAnalysis>;
  @useResult
  $Res call({
    @JsonKey(name: 'filesRelevant') List<FileReference> filesRelevant,
    @JsonKey(name: 'rootCauses') List<String> rootCauses,
    @JsonKey(name: 'suggestedApproach') String suggestedApproach,
  });
}

/// @nodoc
class _$ProblemAnalysisCopyWithImpl<$Res, $Val extends ProblemAnalysis>
    implements $ProblemAnalysisCopyWith<$Res> {
  _$ProblemAnalysisCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProblemAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? filesRelevant = null,
    Object? rootCauses = null,
    Object? suggestedApproach = null,
  }) {
    return _then(
      _value.copyWith(
            filesRelevant: null == filesRelevant
                ? _value.filesRelevant
                : filesRelevant // ignore: cast_nullable_to_non_nullable
                      as List<FileReference>,
            rootCauses: null == rootCauses
                ? _value.rootCauses
                : rootCauses // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            suggestedApproach: null == suggestedApproach
                ? _value.suggestedApproach
                : suggestedApproach // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ProblemAnalysisImplCopyWith<$Res>
    implements $ProblemAnalysisCopyWith<$Res> {
  factory _$$ProblemAnalysisImplCopyWith(
    _$ProblemAnalysisImpl value,
    $Res Function(_$ProblemAnalysisImpl) then,
  ) = __$$ProblemAnalysisImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'filesRelevant') List<FileReference> filesRelevant,
    @JsonKey(name: 'rootCauses') List<String> rootCauses,
    @JsonKey(name: 'suggestedApproach') String suggestedApproach,
  });
}

/// @nodoc
class __$$ProblemAnalysisImplCopyWithImpl<$Res>
    extends _$ProblemAnalysisCopyWithImpl<$Res, _$ProblemAnalysisImpl>
    implements _$$ProblemAnalysisImplCopyWith<$Res> {
  __$$ProblemAnalysisImplCopyWithImpl(
    _$ProblemAnalysisImpl _value,
    $Res Function(_$ProblemAnalysisImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProblemAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? filesRelevant = null,
    Object? rootCauses = null,
    Object? suggestedApproach = null,
  }) {
    return _then(
      _$ProblemAnalysisImpl(
        filesRelevant: null == filesRelevant
            ? _value._filesRelevant
            : filesRelevant // ignore: cast_nullable_to_non_nullable
                  as List<FileReference>,
        rootCauses: null == rootCauses
            ? _value._rootCauses
            : rootCauses // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        suggestedApproach: null == suggestedApproach
            ? _value.suggestedApproach
            : suggestedApproach // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProblemAnalysisImpl implements _ProblemAnalysis {
  const _$ProblemAnalysisImpl({
    @JsonKey(name: 'filesRelevant')
    final List<FileReference> filesRelevant = const [],
    @JsonKey(name: 'rootCauses') final List<String> rootCauses = const [],
    @JsonKey(name: 'suggestedApproach') this.suggestedApproach = '',
  }) : _filesRelevant = filesRelevant,
       _rootCauses = rootCauses;

  factory _$ProblemAnalysisImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProblemAnalysisImplFromJson(json);

  final List<FileReference> _filesRelevant;
  @override
  @JsonKey(name: 'filesRelevant')
  List<FileReference> get filesRelevant {
    if (_filesRelevant is EqualUnmodifiableListView) return _filesRelevant;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filesRelevant);
  }

  final List<String> _rootCauses;
  @override
  @JsonKey(name: 'rootCauses')
  List<String> get rootCauses {
    if (_rootCauses is EqualUnmodifiableListView) return _rootCauses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rootCauses);
  }

  @override
  @JsonKey(name: 'suggestedApproach')
  final String suggestedApproach;

  @override
  String toString() {
    return 'ProblemAnalysis(filesRelevant: $filesRelevant, rootCauses: $rootCauses, suggestedApproach: $suggestedApproach)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProblemAnalysisImpl &&
            const DeepCollectionEquality().equals(
              other._filesRelevant,
              _filesRelevant,
            ) &&
            const DeepCollectionEquality().equals(
              other._rootCauses,
              _rootCauses,
            ) &&
            (identical(other.suggestedApproach, suggestedApproach) ||
                other.suggestedApproach == suggestedApproach));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_filesRelevant),
    const DeepCollectionEquality().hash(_rootCauses),
    suggestedApproach,
  );

  /// Create a copy of ProblemAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProblemAnalysisImplCopyWith<_$ProblemAnalysisImpl> get copyWith =>
      __$$ProblemAnalysisImplCopyWithImpl<_$ProblemAnalysisImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ProblemAnalysisImplToJson(this);
  }
}

abstract class _ProblemAnalysis implements ProblemAnalysis {
  const factory _ProblemAnalysis({
    @JsonKey(name: 'filesRelevant') final List<FileReference> filesRelevant,
    @JsonKey(name: 'rootCauses') final List<String> rootCauses,
    @JsonKey(name: 'suggestedApproach') final String suggestedApproach,
  }) = _$ProblemAnalysisImpl;

  factory _ProblemAnalysis.fromJson(Map<String, dynamic> json) =
      _$ProblemAnalysisImpl.fromJson;

  @override
  @JsonKey(name: 'filesRelevant')
  List<FileReference> get filesRelevant;
  @override
  @JsonKey(name: 'rootCauses')
  List<String> get rootCauses;
  @override
  @JsonKey(name: 'suggestedApproach')
  String get suggestedApproach;

  /// Create a copy of ProblemAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProblemAnalysisImplCopyWith<_$ProblemAnalysisImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProblemMetadata _$ProblemMetadataFromJson(Map<String, dynamic> json) {
  return _ProblemMetadata.fromJson(json);
}

/// @nodoc
mixin _$ProblemMetadata {
  @JsonKey(name: 'estimatedComplexity')
  Complexity get estimatedComplexity => throw _privateConstructorUsedError;
  @JsonKey(name: 'riskScore')
  int get riskScore => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;

  /// Serializes this ProblemMetadata to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProblemMetadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProblemMetadataCopyWith<ProblemMetadata> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProblemMetadataCopyWith<$Res> {
  factory $ProblemMetadataCopyWith(
    ProblemMetadata value,
    $Res Function(ProblemMetadata) then,
  ) = _$ProblemMetadataCopyWithImpl<$Res, ProblemMetadata>;
  @useResult
  $Res call({
    @JsonKey(name: 'estimatedComplexity') Complexity estimatedComplexity,
    @JsonKey(name: 'riskScore') int riskScore,
    List<String> tags,
  });
}

/// @nodoc
class _$ProblemMetadataCopyWithImpl<$Res, $Val extends ProblemMetadata>
    implements $ProblemMetadataCopyWith<$Res> {
  _$ProblemMetadataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProblemMetadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? estimatedComplexity = null,
    Object? riskScore = null,
    Object? tags = null,
  }) {
    return _then(
      _value.copyWith(
            estimatedComplexity: null == estimatedComplexity
                ? _value.estimatedComplexity
                : estimatedComplexity // ignore: cast_nullable_to_non_nullable
                      as Complexity,
            riskScore: null == riskScore
                ? _value.riskScore
                : riskScore // ignore: cast_nullable_to_non_nullable
                      as int,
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
abstract class _$$ProblemMetadataImplCopyWith<$Res>
    implements $ProblemMetadataCopyWith<$Res> {
  factory _$$ProblemMetadataImplCopyWith(
    _$ProblemMetadataImpl value,
    $Res Function(_$ProblemMetadataImpl) then,
  ) = __$$ProblemMetadataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'estimatedComplexity') Complexity estimatedComplexity,
    @JsonKey(name: 'riskScore') int riskScore,
    List<String> tags,
  });
}

/// @nodoc
class __$$ProblemMetadataImplCopyWithImpl<$Res>
    extends _$ProblemMetadataCopyWithImpl<$Res, _$ProblemMetadataImpl>
    implements _$$ProblemMetadataImplCopyWith<$Res> {
  __$$ProblemMetadataImplCopyWithImpl(
    _$ProblemMetadataImpl _value,
    $Res Function(_$ProblemMetadataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProblemMetadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? estimatedComplexity = null,
    Object? riskScore = null,
    Object? tags = null,
  }) {
    return _then(
      _$ProblemMetadataImpl(
        estimatedComplexity: null == estimatedComplexity
            ? _value.estimatedComplexity
            : estimatedComplexity // ignore: cast_nullable_to_non_nullable
                  as Complexity,
        riskScore: null == riskScore
            ? _value.riskScore
            : riskScore // ignore: cast_nullable_to_non_nullable
                  as int,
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
class _$ProblemMetadataImpl implements _ProblemMetadata {
  const _$ProblemMetadataImpl({
    @JsonKey(name: 'estimatedComplexity')
    this.estimatedComplexity = Complexity.m,
    @JsonKey(name: 'riskScore') this.riskScore = 5,
    final List<String> tags = const [],
  }) : _tags = tags;

  factory _$ProblemMetadataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProblemMetadataImplFromJson(json);

  @override
  @JsonKey(name: 'estimatedComplexity')
  final Complexity estimatedComplexity;
  @override
  @JsonKey(name: 'riskScore')
  final int riskScore;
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
    return 'ProblemMetadata(estimatedComplexity: $estimatedComplexity, riskScore: $riskScore, tags: $tags)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProblemMetadataImpl &&
            (identical(other.estimatedComplexity, estimatedComplexity) ||
                other.estimatedComplexity == estimatedComplexity) &&
            (identical(other.riskScore, riskScore) ||
                other.riskScore == riskScore) &&
            const DeepCollectionEquality().equals(other._tags, _tags));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    estimatedComplexity,
    riskScore,
    const DeepCollectionEquality().hash(_tags),
  );

  /// Create a copy of ProblemMetadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProblemMetadataImplCopyWith<_$ProblemMetadataImpl> get copyWith =>
      __$$ProblemMetadataImplCopyWithImpl<_$ProblemMetadataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ProblemMetadataImplToJson(this);
  }
}

abstract class _ProblemMetadata implements ProblemMetadata {
  const factory _ProblemMetadata({
    @JsonKey(name: 'estimatedComplexity') final Complexity estimatedComplexity,
    @JsonKey(name: 'riskScore') final int riskScore,
    final List<String> tags,
  }) = _$ProblemMetadataImpl;

  factory _ProblemMetadata.fromJson(Map<String, dynamic> json) =
      _$ProblemMetadataImpl.fromJson;

  @override
  @JsonKey(name: 'estimatedComplexity')
  Complexity get estimatedComplexity;
  @override
  @JsonKey(name: 'riskScore')
  int get riskScore;
  @override
  List<String> get tags;

  /// Create a copy of ProblemMetadata
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProblemMetadataImplCopyWith<_$ProblemMetadataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RiskWarning _$RiskWarningFromJson(Map<String, dynamic> json) {
  return _RiskWarning.fromJson(json);
}

/// @nodoc
mixin _$RiskWarning {
  RiskType get type => throw _privateConstructorUsedError;
  Severity get severity => throw _privateConstructorUsedError;
  String? get file => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;
  String get suggestion => throw _privateConstructorUsedError;
  @JsonKey(name: 'affectedRepos')
  List<String>? get affectedRepos => throw _privateConstructorUsedError;

  /// Serializes this RiskWarning to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiskWarning
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiskWarningCopyWith<RiskWarning> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiskWarningCopyWith<$Res> {
  factory $RiskWarningCopyWith(
    RiskWarning value,
    $Res Function(RiskWarning) then,
  ) = _$RiskWarningCopyWithImpl<$Res, RiskWarning>;
  @useResult
  $Res call({
    RiskType type,
    Severity severity,
    String? file,
    String reason,
    String suggestion,
    @JsonKey(name: 'affectedRepos') List<String>? affectedRepos,
  });
}

/// @nodoc
class _$RiskWarningCopyWithImpl<$Res, $Val extends RiskWarning>
    implements $RiskWarningCopyWith<$Res> {
  _$RiskWarningCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiskWarning
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? severity = null,
    Object? file = freezed,
    Object? reason = null,
    Object? suggestion = null,
    Object? affectedRepos = freezed,
  }) {
    return _then(
      _value.copyWith(
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as RiskType,
            severity: null == severity
                ? _value.severity
                : severity // ignore: cast_nullable_to_non_nullable
                      as Severity,
            file: freezed == file
                ? _value.file
                : file // ignore: cast_nullable_to_non_nullable
                      as String?,
            reason: null == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String,
            suggestion: null == suggestion
                ? _value.suggestion
                : suggestion // ignore: cast_nullable_to_non_nullable
                      as String,
            affectedRepos: freezed == affectedRepos
                ? _value.affectedRepos
                : affectedRepos // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RiskWarningImplCopyWith<$Res>
    implements $RiskWarningCopyWith<$Res> {
  factory _$$RiskWarningImplCopyWith(
    _$RiskWarningImpl value,
    $Res Function(_$RiskWarningImpl) then,
  ) = __$$RiskWarningImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RiskType type,
    Severity severity,
    String? file,
    String reason,
    String suggestion,
    @JsonKey(name: 'affectedRepos') List<String>? affectedRepos,
  });
}

/// @nodoc
class __$$RiskWarningImplCopyWithImpl<$Res>
    extends _$RiskWarningCopyWithImpl<$Res, _$RiskWarningImpl>
    implements _$$RiskWarningImplCopyWith<$Res> {
  __$$RiskWarningImplCopyWithImpl(
    _$RiskWarningImpl _value,
    $Res Function(_$RiskWarningImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RiskWarning
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? severity = null,
    Object? file = freezed,
    Object? reason = null,
    Object? suggestion = null,
    Object? affectedRepos = freezed,
  }) {
    return _then(
      _$RiskWarningImpl(
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as RiskType,
        severity: null == severity
            ? _value.severity
            : severity // ignore: cast_nullable_to_non_nullable
                  as Severity,
        file: freezed == file
            ? _value.file
            : file // ignore: cast_nullable_to_non_nullable
                  as String?,
        reason: null == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String,
        suggestion: null == suggestion
            ? _value.suggestion
            : suggestion // ignore: cast_nullable_to_non_nullable
                  as String,
        affectedRepos: freezed == affectedRepos
            ? _value._affectedRepos
            : affectedRepos // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RiskWarningImpl implements _RiskWarning {
  const _$RiskWarningImpl({
    required this.type,
    required this.severity,
    this.file,
    required this.reason,
    required this.suggestion,
    @JsonKey(name: 'affectedRepos') final List<String>? affectedRepos,
  }) : _affectedRepos = affectedRepos;

  factory _$RiskWarningImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiskWarningImplFromJson(json);

  @override
  final RiskType type;
  @override
  final Severity severity;
  @override
  final String? file;
  @override
  final String reason;
  @override
  final String suggestion;
  final List<String>? _affectedRepos;
  @override
  @JsonKey(name: 'affectedRepos')
  List<String>? get affectedRepos {
    final value = _affectedRepos;
    if (value == null) return null;
    if (_affectedRepos is EqualUnmodifiableListView) return _affectedRepos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'RiskWarning(type: $type, severity: $severity, file: $file, reason: $reason, suggestion: $suggestion, affectedRepos: $affectedRepos)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiskWarningImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.file, file) || other.file == file) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.suggestion, suggestion) ||
                other.suggestion == suggestion) &&
            const DeepCollectionEquality().equals(
              other._affectedRepos,
              _affectedRepos,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    type,
    severity,
    file,
    reason,
    suggestion,
    const DeepCollectionEquality().hash(_affectedRepos),
  );

  /// Create a copy of RiskWarning
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiskWarningImplCopyWith<_$RiskWarningImpl> get copyWith =>
      __$$RiskWarningImplCopyWithImpl<_$RiskWarningImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RiskWarningImplToJson(this);
  }
}

abstract class _RiskWarning implements RiskWarning {
  const factory _RiskWarning({
    required final RiskType type,
    required final Severity severity,
    final String? file,
    required final String reason,
    required final String suggestion,
    @JsonKey(name: 'affectedRepos') final List<String>? affectedRepos,
  }) = _$RiskWarningImpl;

  factory _RiskWarning.fromJson(Map<String, dynamic> json) =
      _$RiskWarningImpl.fromJson;

  @override
  RiskType get type;
  @override
  Severity get severity;
  @override
  String? get file;
  @override
  String get reason;
  @override
  String get suggestion;
  @override
  @JsonKey(name: 'affectedRepos')
  List<String>? get affectedRepos;

  /// Create a copy of RiskWarning
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiskWarningImplCopyWith<_$RiskWarningImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Problem _$ProblemFromJson(Map<String, dynamic> json) {
  return _Problem.fromJson(json);
}

/// @nodoc
mixin _$Problem {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get created => throw _privateConstructorUsedError;
  String? get updated => throw _privateConstructorUsedError;
  ProblemStatus get status => throw _privateConstructorUsedError;
  ProblemType get type => throw _privateConstructorUsedError;
  ProblemSpec get spec => throw _privateConstructorUsedError;
  List<String> get repos => throw _privateConstructorUsedError;
  List<String> get docs => throw _privateConstructorUsedError;
  List<String> get attachments => throw _privateConstructorUsedError;
  ProblemAnalysis? get analysis => throw _privateConstructorUsedError;
  List<String> get issues => throw _privateConstructorUsedError;
  ProblemMetadata get metadata => throw _privateConstructorUsedError;
  List<RiskWarning> get riskWarnings => throw _privateConstructorUsedError;

  /// Serializes this Problem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Problem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProblemCopyWith<Problem> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProblemCopyWith<$Res> {
  factory $ProblemCopyWith(Problem value, $Res Function(Problem) then) =
      _$ProblemCopyWithImpl<$Res, Problem>;
  @useResult
  $Res call({
    String id,
    String title,
    String created,
    String? updated,
    ProblemStatus status,
    ProblemType type,
    ProblemSpec spec,
    List<String> repos,
    List<String> docs,
    List<String> attachments,
    ProblemAnalysis? analysis,
    List<String> issues,
    ProblemMetadata metadata,
    List<RiskWarning> riskWarnings,
  });

  $ProblemSpecCopyWith<$Res> get spec;
  $ProblemAnalysisCopyWith<$Res>? get analysis;
  $ProblemMetadataCopyWith<$Res> get metadata;
}

/// @nodoc
class _$ProblemCopyWithImpl<$Res, $Val extends Problem>
    implements $ProblemCopyWith<$Res> {
  _$ProblemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Problem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? created = null,
    Object? updated = freezed,
    Object? status = null,
    Object? type = null,
    Object? spec = null,
    Object? repos = null,
    Object? docs = null,
    Object? attachments = null,
    Object? analysis = freezed,
    Object? issues = null,
    Object? metadata = null,
    Object? riskWarnings = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            created: null == created
                ? _value.created
                : created // ignore: cast_nullable_to_non_nullable
                      as String,
            updated: freezed == updated
                ? _value.updated
                : updated // ignore: cast_nullable_to_non_nullable
                      as String?,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as ProblemStatus,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as ProblemType,
            spec: null == spec
                ? _value.spec
                : spec // ignore: cast_nullable_to_non_nullable
                      as ProblemSpec,
            repos: null == repos
                ? _value.repos
                : repos // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            docs: null == docs
                ? _value.docs
                : docs // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            attachments: null == attachments
                ? _value.attachments
                : attachments // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            analysis: freezed == analysis
                ? _value.analysis
                : analysis // ignore: cast_nullable_to_non_nullable
                      as ProblemAnalysis?,
            issues: null == issues
                ? _value.issues
                : issues // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            metadata: null == metadata
                ? _value.metadata
                : metadata // ignore: cast_nullable_to_non_nullable
                      as ProblemMetadata,
            riskWarnings: null == riskWarnings
                ? _value.riskWarnings
                : riskWarnings // ignore: cast_nullable_to_non_nullable
                      as List<RiskWarning>,
          )
          as $Val,
    );
  }

  /// Create a copy of Problem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProblemSpecCopyWith<$Res> get spec {
    return $ProblemSpecCopyWith<$Res>(_value.spec, (value) {
      return _then(_value.copyWith(spec: value) as $Val);
    });
  }

  /// Create a copy of Problem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProblemAnalysisCopyWith<$Res>? get analysis {
    if (_value.analysis == null) {
      return null;
    }

    return $ProblemAnalysisCopyWith<$Res>(_value.analysis!, (value) {
      return _then(_value.copyWith(analysis: value) as $Val);
    });
  }

  /// Create a copy of Problem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProblemMetadataCopyWith<$Res> get metadata {
    return $ProblemMetadataCopyWith<$Res>(_value.metadata, (value) {
      return _then(_value.copyWith(metadata: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ProblemImplCopyWith<$Res> implements $ProblemCopyWith<$Res> {
  factory _$$ProblemImplCopyWith(
    _$ProblemImpl value,
    $Res Function(_$ProblemImpl) then,
  ) = __$$ProblemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String created,
    String? updated,
    ProblemStatus status,
    ProblemType type,
    ProblemSpec spec,
    List<String> repos,
    List<String> docs,
    List<String> attachments,
    ProblemAnalysis? analysis,
    List<String> issues,
    ProblemMetadata metadata,
    List<RiskWarning> riskWarnings,
  });

  @override
  $ProblemSpecCopyWith<$Res> get spec;
  @override
  $ProblemAnalysisCopyWith<$Res>? get analysis;
  @override
  $ProblemMetadataCopyWith<$Res> get metadata;
}

/// @nodoc
class __$$ProblemImplCopyWithImpl<$Res>
    extends _$ProblemCopyWithImpl<$Res, _$ProblemImpl>
    implements _$$ProblemImplCopyWith<$Res> {
  __$$ProblemImplCopyWithImpl(
    _$ProblemImpl _value,
    $Res Function(_$ProblemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Problem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? created = null,
    Object? updated = freezed,
    Object? status = null,
    Object? type = null,
    Object? spec = null,
    Object? repos = null,
    Object? docs = null,
    Object? attachments = null,
    Object? analysis = freezed,
    Object? issues = null,
    Object? metadata = null,
    Object? riskWarnings = null,
  }) {
    return _then(
      _$ProblemImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        created: null == created
            ? _value.created
            : created // ignore: cast_nullable_to_non_nullable
                  as String,
        updated: freezed == updated
            ? _value.updated
            : updated // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ProblemStatus,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as ProblemType,
        spec: null == spec
            ? _value.spec
            : spec // ignore: cast_nullable_to_non_nullable
                  as ProblemSpec,
        repos: null == repos
            ? _value._repos
            : repos // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        docs: null == docs
            ? _value._docs
            : docs // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        attachments: null == attachments
            ? _value._attachments
            : attachments // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        analysis: freezed == analysis
            ? _value.analysis
            : analysis // ignore: cast_nullable_to_non_nullable
                  as ProblemAnalysis?,
        issues: null == issues
            ? _value._issues
            : issues // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        metadata: null == metadata
            ? _value.metadata
            : metadata // ignore: cast_nullable_to_non_nullable
                  as ProblemMetadata,
        riskWarnings: null == riskWarnings
            ? _value._riskWarnings
            : riskWarnings // ignore: cast_nullable_to_non_nullable
                  as List<RiskWarning>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProblemImpl implements _Problem {
  const _$ProblemImpl({
    required this.id,
    required this.title,
    required this.created,
    this.updated,
    required this.status,
    this.type = ProblemType.bugFix,
    required this.spec,
    final List<String> repos = const [],
    final List<String> docs = const [],
    final List<String> attachments = const [],
    this.analysis,
    final List<String> issues = const [],
    required this.metadata,
    final List<RiskWarning> riskWarnings = const [],
  }) : _repos = repos,
       _docs = docs,
       _attachments = attachments,
       _issues = issues,
       _riskWarnings = riskWarnings;

  factory _$ProblemImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProblemImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String created;
  @override
  final String? updated;
  @override
  final ProblemStatus status;
  @override
  @JsonKey()
  final ProblemType type;
  @override
  final ProblemSpec spec;
  final List<String> _repos;
  @override
  @JsonKey()
  List<String> get repos {
    if (_repos is EqualUnmodifiableListView) return _repos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_repos);
  }

  final List<String> _docs;
  @override
  @JsonKey()
  List<String> get docs {
    if (_docs is EqualUnmodifiableListView) return _docs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_docs);
  }

  final List<String> _attachments;
  @override
  @JsonKey()
  List<String> get attachments {
    if (_attachments is EqualUnmodifiableListView) return _attachments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attachments);
  }

  @override
  final ProblemAnalysis? analysis;
  final List<String> _issues;
  @override
  @JsonKey()
  List<String> get issues {
    if (_issues is EqualUnmodifiableListView) return _issues;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_issues);
  }

  @override
  final ProblemMetadata metadata;
  final List<RiskWarning> _riskWarnings;
  @override
  @JsonKey()
  List<RiskWarning> get riskWarnings {
    if (_riskWarnings is EqualUnmodifiableListView) return _riskWarnings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_riskWarnings);
  }

  @override
  String toString() {
    return 'Problem(id: $id, title: $title, created: $created, updated: $updated, status: $status, type: $type, spec: $spec, repos: $repos, docs: $docs, attachments: $attachments, analysis: $analysis, issues: $issues, metadata: $metadata, riskWarnings: $riskWarnings)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProblemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.created, created) || other.created == created) &&
            (identical(other.updated, updated) || other.updated == updated) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.spec, spec) || other.spec == spec) &&
            const DeepCollectionEquality().equals(other._repos, _repos) &&
            const DeepCollectionEquality().equals(other._docs, _docs) &&
            const DeepCollectionEquality().equals(
              other._attachments,
              _attachments,
            ) &&
            (identical(other.analysis, analysis) ||
                other.analysis == analysis) &&
            const DeepCollectionEquality().equals(other._issues, _issues) &&
            (identical(other.metadata, metadata) ||
                other.metadata == metadata) &&
            const DeepCollectionEquality().equals(
              other._riskWarnings,
              _riskWarnings,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    created,
    updated,
    status,
    type,
    spec,
    const DeepCollectionEquality().hash(_repos),
    const DeepCollectionEquality().hash(_docs),
    const DeepCollectionEquality().hash(_attachments),
    analysis,
    const DeepCollectionEquality().hash(_issues),
    metadata,
    const DeepCollectionEquality().hash(_riskWarnings),
  );

  /// Create a copy of Problem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProblemImplCopyWith<_$ProblemImpl> get copyWith =>
      __$$ProblemImplCopyWithImpl<_$ProblemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProblemImplToJson(this);
  }
}

abstract class _Problem implements Problem {
  const factory _Problem({
    required final String id,
    required final String title,
    required final String created,
    final String? updated,
    required final ProblemStatus status,
    final ProblemType type,
    required final ProblemSpec spec,
    final List<String> repos,
    final List<String> docs,
    final List<String> attachments,
    final ProblemAnalysis? analysis,
    final List<String> issues,
    required final ProblemMetadata metadata,
    final List<RiskWarning> riskWarnings,
  }) = _$ProblemImpl;

  factory _Problem.fromJson(Map<String, dynamic> json) = _$ProblemImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get created;
  @override
  String? get updated;
  @override
  ProblemStatus get status;
  @override
  ProblemType get type;
  @override
  ProblemSpec get spec;
  @override
  List<String> get repos;
  @override
  List<String> get docs;
  @override
  List<String> get attachments;
  @override
  ProblemAnalysis? get analysis;
  @override
  List<String> get issues;
  @override
  ProblemMetadata get metadata;
  @override
  List<RiskWarning> get riskWarnings;

  /// Create a copy of Problem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProblemImplCopyWith<_$ProblemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
