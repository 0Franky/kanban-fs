// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'issue.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

IssueContext _$IssueContextFromJson(Map<String, dynamic> json) {
  return _IssueContext.fromJson(json);
}

/// @nodoc
mixin _$IssueContext {
  @JsonKey(name: 'filesToRead')
  List<String> get filesToRead => throw _privateConstructorUsedError;
  @JsonKey(name: 'lessonsRelevant')
  List<String> get lessonsRelevant => throw _privateConstructorUsedError;

  /// Serializes this IssueContext to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of IssueContext
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IssueContextCopyWith<IssueContext> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IssueContextCopyWith<$Res> {
  factory $IssueContextCopyWith(
    IssueContext value,
    $Res Function(IssueContext) then,
  ) = _$IssueContextCopyWithImpl<$Res, IssueContext>;
  @useResult
  $Res call({
    @JsonKey(name: 'filesToRead') List<String> filesToRead,
    @JsonKey(name: 'lessonsRelevant') List<String> lessonsRelevant,
  });
}

/// @nodoc
class _$IssueContextCopyWithImpl<$Res, $Val extends IssueContext>
    implements $IssueContextCopyWith<$Res> {
  _$IssueContextCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of IssueContext
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? filesToRead = null, Object? lessonsRelevant = null}) {
    return _then(
      _value.copyWith(
            filesToRead: null == filesToRead
                ? _value.filesToRead
                : filesToRead // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            lessonsRelevant: null == lessonsRelevant
                ? _value.lessonsRelevant
                : lessonsRelevant // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$IssueContextImplCopyWith<$Res>
    implements $IssueContextCopyWith<$Res> {
  factory _$$IssueContextImplCopyWith(
    _$IssueContextImpl value,
    $Res Function(_$IssueContextImpl) then,
  ) = __$$IssueContextImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'filesToRead') List<String> filesToRead,
    @JsonKey(name: 'lessonsRelevant') List<String> lessonsRelevant,
  });
}

/// @nodoc
class __$$IssueContextImplCopyWithImpl<$Res>
    extends _$IssueContextCopyWithImpl<$Res, _$IssueContextImpl>
    implements _$$IssueContextImplCopyWith<$Res> {
  __$$IssueContextImplCopyWithImpl(
    _$IssueContextImpl _value,
    $Res Function(_$IssueContextImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of IssueContext
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? filesToRead = null, Object? lessonsRelevant = null}) {
    return _then(
      _$IssueContextImpl(
        filesToRead: null == filesToRead
            ? _value._filesToRead
            : filesToRead // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        lessonsRelevant: null == lessonsRelevant
            ? _value._lessonsRelevant
            : lessonsRelevant // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$IssueContextImpl implements _IssueContext {
  const _$IssueContextImpl({
    @JsonKey(name: 'filesToRead') final List<String> filesToRead = const [],
    @JsonKey(name: 'lessonsRelevant')
    final List<String> lessonsRelevant = const [],
  }) : _filesToRead = filesToRead,
       _lessonsRelevant = lessonsRelevant;

  factory _$IssueContextImpl.fromJson(Map<String, dynamic> json) =>
      _$$IssueContextImplFromJson(json);

  final List<String> _filesToRead;
  @override
  @JsonKey(name: 'filesToRead')
  List<String> get filesToRead {
    if (_filesToRead is EqualUnmodifiableListView) return _filesToRead;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filesToRead);
  }

  final List<String> _lessonsRelevant;
  @override
  @JsonKey(name: 'lessonsRelevant')
  List<String> get lessonsRelevant {
    if (_lessonsRelevant is EqualUnmodifiableListView) return _lessonsRelevant;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lessonsRelevant);
  }

  @override
  String toString() {
    return 'IssueContext(filesToRead: $filesToRead, lessonsRelevant: $lessonsRelevant)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IssueContextImpl &&
            const DeepCollectionEquality().equals(
              other._filesToRead,
              _filesToRead,
            ) &&
            const DeepCollectionEquality().equals(
              other._lessonsRelevant,
              _lessonsRelevant,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_filesToRead),
    const DeepCollectionEquality().hash(_lessonsRelevant),
  );

  /// Create a copy of IssueContext
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IssueContextImplCopyWith<_$IssueContextImpl> get copyWith =>
      __$$IssueContextImplCopyWithImpl<_$IssueContextImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IssueContextImplToJson(this);
  }
}

abstract class _IssueContext implements IssueContext {
  const factory _IssueContext({
    @JsonKey(name: 'filesToRead') final List<String> filesToRead,
    @JsonKey(name: 'lessonsRelevant') final List<String> lessonsRelevant,
  }) = _$IssueContextImpl;

  factory _IssueContext.fromJson(Map<String, dynamic> json) =
      _$IssueContextImpl.fromJson;

  @override
  @JsonKey(name: 'filesToRead')
  List<String> get filesToRead;
  @override
  @JsonKey(name: 'lessonsRelevant')
  List<String> get lessonsRelevant;

  /// Create a copy of IssueContext
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IssueContextImplCopyWith<_$IssueContextImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

IssueMetadata _$IssueMetadataFromJson(Map<String, dynamic> json) {
  return _IssueMetadata.fromJson(json);
}

/// @nodoc
mixin _$IssueMetadata {
  Complexity get complexity => throw _privateConstructorUsedError;
  int get risk => throw _privateConstructorUsedError;
  @JsonKey(name: 'estimatedFilesChanged')
  int get estimatedFilesChanged => throw _privateConstructorUsedError;

  /// Serializes this IssueMetadata to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of IssueMetadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IssueMetadataCopyWith<IssueMetadata> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IssueMetadataCopyWith<$Res> {
  factory $IssueMetadataCopyWith(
    IssueMetadata value,
    $Res Function(IssueMetadata) then,
  ) = _$IssueMetadataCopyWithImpl<$Res, IssueMetadata>;
  @useResult
  $Res call({
    Complexity complexity,
    int risk,
    @JsonKey(name: 'estimatedFilesChanged') int estimatedFilesChanged,
  });
}

/// @nodoc
class _$IssueMetadataCopyWithImpl<$Res, $Val extends IssueMetadata>
    implements $IssueMetadataCopyWith<$Res> {
  _$IssueMetadataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of IssueMetadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? complexity = null,
    Object? risk = null,
    Object? estimatedFilesChanged = null,
  }) {
    return _then(
      _value.copyWith(
            complexity: null == complexity
                ? _value.complexity
                : complexity // ignore: cast_nullable_to_non_nullable
                      as Complexity,
            risk: null == risk
                ? _value.risk
                : risk // ignore: cast_nullable_to_non_nullable
                      as int,
            estimatedFilesChanged: null == estimatedFilesChanged
                ? _value.estimatedFilesChanged
                : estimatedFilesChanged // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$IssueMetadataImplCopyWith<$Res>
    implements $IssueMetadataCopyWith<$Res> {
  factory _$$IssueMetadataImplCopyWith(
    _$IssueMetadataImpl value,
    $Res Function(_$IssueMetadataImpl) then,
  ) = __$$IssueMetadataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    Complexity complexity,
    int risk,
    @JsonKey(name: 'estimatedFilesChanged') int estimatedFilesChanged,
  });
}

/// @nodoc
class __$$IssueMetadataImplCopyWithImpl<$Res>
    extends _$IssueMetadataCopyWithImpl<$Res, _$IssueMetadataImpl>
    implements _$$IssueMetadataImplCopyWith<$Res> {
  __$$IssueMetadataImplCopyWithImpl(
    _$IssueMetadataImpl _value,
    $Res Function(_$IssueMetadataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of IssueMetadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? complexity = null,
    Object? risk = null,
    Object? estimatedFilesChanged = null,
  }) {
    return _then(
      _$IssueMetadataImpl(
        complexity: null == complexity
            ? _value.complexity
            : complexity // ignore: cast_nullable_to_non_nullable
                  as Complexity,
        risk: null == risk
            ? _value.risk
            : risk // ignore: cast_nullable_to_non_nullable
                  as int,
        estimatedFilesChanged: null == estimatedFilesChanged
            ? _value.estimatedFilesChanged
            : estimatedFilesChanged // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$IssueMetadataImpl implements _IssueMetadata {
  const _$IssueMetadataImpl({
    this.complexity = Complexity.m,
    this.risk = 5,
    @JsonKey(name: 'estimatedFilesChanged') this.estimatedFilesChanged = 1,
  });

  factory _$IssueMetadataImpl.fromJson(Map<String, dynamic> json) =>
      _$$IssueMetadataImplFromJson(json);

  @override
  @JsonKey()
  final Complexity complexity;
  @override
  @JsonKey()
  final int risk;
  @override
  @JsonKey(name: 'estimatedFilesChanged')
  final int estimatedFilesChanged;

  @override
  String toString() {
    return 'IssueMetadata(complexity: $complexity, risk: $risk, estimatedFilesChanged: $estimatedFilesChanged)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IssueMetadataImpl &&
            (identical(other.complexity, complexity) ||
                other.complexity == complexity) &&
            (identical(other.risk, risk) || other.risk == risk) &&
            (identical(other.estimatedFilesChanged, estimatedFilesChanged) ||
                other.estimatedFilesChanged == estimatedFilesChanged));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, complexity, risk, estimatedFilesChanged);

  /// Create a copy of IssueMetadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IssueMetadataImplCopyWith<_$IssueMetadataImpl> get copyWith =>
      __$$IssueMetadataImplCopyWithImpl<_$IssueMetadataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IssueMetadataImplToJson(this);
  }
}

abstract class _IssueMetadata implements IssueMetadata {
  const factory _IssueMetadata({
    final Complexity complexity,
    final int risk,
    @JsonKey(name: 'estimatedFilesChanged') final int estimatedFilesChanged,
  }) = _$IssueMetadataImpl;

  factory _IssueMetadata.fromJson(Map<String, dynamic> json) =
      _$IssueMetadataImpl.fromJson;

  @override
  Complexity get complexity;
  @override
  int get risk;
  @override
  @JsonKey(name: 'estimatedFilesChanged')
  int get estimatedFilesChanged;

  /// Create a copy of IssueMetadata
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IssueMetadataImplCopyWith<_$IssueMetadataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Issue _$IssueFromJson(Map<String, dynamic> json) {
  return _Issue.fromJson(json);
}

/// @nodoc
mixin _$Issue {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'problemId')
  String get problemId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  IssueStatus get status => throw _privateConstructorUsedError;
  String get repo => throw _privateConstructorUsedError;
  @JsonKey(name: 'targetFiles')
  List<String> get targetFiles => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'acceptanceCriteria')
  List<String> get acceptanceCriteria => throw _privateConstructorUsedError;
  List<String> get dependencies => throw _privateConstructorUsedError;
  List<String> get dependents => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;
  IssueContext get context => throw _privateConstructorUsedError;
  List<String> get tasks => throw _privateConstructorUsedError;
  IssueMetadata get metadata => throw _privateConstructorUsedError;
  @JsonKey(name: 'riskWarnings')
  List<RiskWarning> get riskWarnings => throw _privateConstructorUsedError;
  String get created => throw _privateConstructorUsedError;
  String? get updated => throw _privateConstructorUsedError;

  /// Serializes this Issue to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Issue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IssueCopyWith<Issue> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IssueCopyWith<$Res> {
  factory $IssueCopyWith(Issue value, $Res Function(Issue) then) =
      _$IssueCopyWithImpl<$Res, Issue>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'problemId') String problemId,
    String title,
    IssueStatus status,
    String repo,
    @JsonKey(name: 'targetFiles') List<String> targetFiles,
    String description,
    @JsonKey(name: 'acceptanceCriteria') List<String> acceptanceCriteria,
    List<String> dependencies,
    List<String> dependents,
    int order,
    IssueContext context,
    List<String> tasks,
    IssueMetadata metadata,
    @JsonKey(name: 'riskWarnings') List<RiskWarning> riskWarnings,
    String created,
    String? updated,
  });

  $IssueContextCopyWith<$Res> get context;
  $IssueMetadataCopyWith<$Res> get metadata;
}

/// @nodoc
class _$IssueCopyWithImpl<$Res, $Val extends Issue>
    implements $IssueCopyWith<$Res> {
  _$IssueCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Issue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? problemId = null,
    Object? title = null,
    Object? status = null,
    Object? repo = null,
    Object? targetFiles = null,
    Object? description = null,
    Object? acceptanceCriteria = null,
    Object? dependencies = null,
    Object? dependents = null,
    Object? order = null,
    Object? context = null,
    Object? tasks = null,
    Object? metadata = null,
    Object? riskWarnings = null,
    Object? created = null,
    Object? updated = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            problemId: null == problemId
                ? _value.problemId
                : problemId // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as IssueStatus,
            repo: null == repo
                ? _value.repo
                : repo // ignore: cast_nullable_to_non_nullable
                      as String,
            targetFiles: null == targetFiles
                ? _value.targetFiles
                : targetFiles // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            acceptanceCriteria: null == acceptanceCriteria
                ? _value.acceptanceCriteria
                : acceptanceCriteria // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            dependencies: null == dependencies
                ? _value.dependencies
                : dependencies // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            dependents: null == dependents
                ? _value.dependents
                : dependents // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            order: null == order
                ? _value.order
                : order // ignore: cast_nullable_to_non_nullable
                      as int,
            context: null == context
                ? _value.context
                : context // ignore: cast_nullable_to_non_nullable
                      as IssueContext,
            tasks: null == tasks
                ? _value.tasks
                : tasks // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            metadata: null == metadata
                ? _value.metadata
                : metadata // ignore: cast_nullable_to_non_nullable
                      as IssueMetadata,
            riskWarnings: null == riskWarnings
                ? _value.riskWarnings
                : riskWarnings // ignore: cast_nullable_to_non_nullable
                      as List<RiskWarning>,
            created: null == created
                ? _value.created
                : created // ignore: cast_nullable_to_non_nullable
                      as String,
            updated: freezed == updated
                ? _value.updated
                : updated // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of Issue
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $IssueContextCopyWith<$Res> get context {
    return $IssueContextCopyWith<$Res>(_value.context, (value) {
      return _then(_value.copyWith(context: value) as $Val);
    });
  }

  /// Create a copy of Issue
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $IssueMetadataCopyWith<$Res> get metadata {
    return $IssueMetadataCopyWith<$Res>(_value.metadata, (value) {
      return _then(_value.copyWith(metadata: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$IssueImplCopyWith<$Res> implements $IssueCopyWith<$Res> {
  factory _$$IssueImplCopyWith(
    _$IssueImpl value,
    $Res Function(_$IssueImpl) then,
  ) = __$$IssueImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'problemId') String problemId,
    String title,
    IssueStatus status,
    String repo,
    @JsonKey(name: 'targetFiles') List<String> targetFiles,
    String description,
    @JsonKey(name: 'acceptanceCriteria') List<String> acceptanceCriteria,
    List<String> dependencies,
    List<String> dependents,
    int order,
    IssueContext context,
    List<String> tasks,
    IssueMetadata metadata,
    @JsonKey(name: 'riskWarnings') List<RiskWarning> riskWarnings,
    String created,
    String? updated,
  });

  @override
  $IssueContextCopyWith<$Res> get context;
  @override
  $IssueMetadataCopyWith<$Res> get metadata;
}

/// @nodoc
class __$$IssueImplCopyWithImpl<$Res>
    extends _$IssueCopyWithImpl<$Res, _$IssueImpl>
    implements _$$IssueImplCopyWith<$Res> {
  __$$IssueImplCopyWithImpl(
    _$IssueImpl _value,
    $Res Function(_$IssueImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Issue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? problemId = null,
    Object? title = null,
    Object? status = null,
    Object? repo = null,
    Object? targetFiles = null,
    Object? description = null,
    Object? acceptanceCriteria = null,
    Object? dependencies = null,
    Object? dependents = null,
    Object? order = null,
    Object? context = null,
    Object? tasks = null,
    Object? metadata = null,
    Object? riskWarnings = null,
    Object? created = null,
    Object? updated = freezed,
  }) {
    return _then(
      _$IssueImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        problemId: null == problemId
            ? _value.problemId
            : problemId // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as IssueStatus,
        repo: null == repo
            ? _value.repo
            : repo // ignore: cast_nullable_to_non_nullable
                  as String,
        targetFiles: null == targetFiles
            ? _value._targetFiles
            : targetFiles // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        acceptanceCriteria: null == acceptanceCriteria
            ? _value._acceptanceCriteria
            : acceptanceCriteria // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        dependencies: null == dependencies
            ? _value._dependencies
            : dependencies // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        dependents: null == dependents
            ? _value._dependents
            : dependents // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        order: null == order
            ? _value.order
            : order // ignore: cast_nullable_to_non_nullable
                  as int,
        context: null == context
            ? _value.context
            : context // ignore: cast_nullable_to_non_nullable
                  as IssueContext,
        tasks: null == tasks
            ? _value._tasks
            : tasks // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        metadata: null == metadata
            ? _value.metadata
            : metadata // ignore: cast_nullable_to_non_nullable
                  as IssueMetadata,
        riskWarnings: null == riskWarnings
            ? _value._riskWarnings
            : riskWarnings // ignore: cast_nullable_to_non_nullable
                  as List<RiskWarning>,
        created: null == created
            ? _value.created
            : created // ignore: cast_nullable_to_non_nullable
                  as String,
        updated: freezed == updated
            ? _value.updated
            : updated // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$IssueImpl implements _Issue {
  const _$IssueImpl({
    required this.id,
    @JsonKey(name: 'problemId') required this.problemId,
    required this.title,
    required this.status,
    required this.repo,
    @JsonKey(name: 'targetFiles') final List<String> targetFiles = const [],
    required this.description,
    @JsonKey(name: 'acceptanceCriteria')
    final List<String> acceptanceCriteria = const [],
    final List<String> dependencies = const [],
    final List<String> dependents = const [],
    this.order = 0,
    required this.context,
    final List<String> tasks = const [],
    required this.metadata,
    @JsonKey(name: 'riskWarnings')
    final List<RiskWarning> riskWarnings = const [],
    required this.created,
    this.updated,
  }) : _targetFiles = targetFiles,
       _acceptanceCriteria = acceptanceCriteria,
       _dependencies = dependencies,
       _dependents = dependents,
       _tasks = tasks,
       _riskWarnings = riskWarnings;

  factory _$IssueImpl.fromJson(Map<String, dynamic> json) =>
      _$$IssueImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'problemId')
  final String problemId;
  @override
  final String title;
  @override
  final IssueStatus status;
  @override
  final String repo;
  final List<String> _targetFiles;
  @override
  @JsonKey(name: 'targetFiles')
  List<String> get targetFiles {
    if (_targetFiles is EqualUnmodifiableListView) return _targetFiles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_targetFiles);
  }

  @override
  final String description;
  final List<String> _acceptanceCriteria;
  @override
  @JsonKey(name: 'acceptanceCriteria')
  List<String> get acceptanceCriteria {
    if (_acceptanceCriteria is EqualUnmodifiableListView)
      return _acceptanceCriteria;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_acceptanceCriteria);
  }

  final List<String> _dependencies;
  @override
  @JsonKey()
  List<String> get dependencies {
    if (_dependencies is EqualUnmodifiableListView) return _dependencies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dependencies);
  }

  final List<String> _dependents;
  @override
  @JsonKey()
  List<String> get dependents {
    if (_dependents is EqualUnmodifiableListView) return _dependents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dependents);
  }

  @override
  @JsonKey()
  final int order;
  @override
  final IssueContext context;
  final List<String> _tasks;
  @override
  @JsonKey()
  List<String> get tasks {
    if (_tasks is EqualUnmodifiableListView) return _tasks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tasks);
  }

  @override
  final IssueMetadata metadata;
  final List<RiskWarning> _riskWarnings;
  @override
  @JsonKey(name: 'riskWarnings')
  List<RiskWarning> get riskWarnings {
    if (_riskWarnings is EqualUnmodifiableListView) return _riskWarnings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_riskWarnings);
  }

  @override
  final String created;
  @override
  final String? updated;

  @override
  String toString() {
    return 'Issue(id: $id, problemId: $problemId, title: $title, status: $status, repo: $repo, targetFiles: $targetFiles, description: $description, acceptanceCriteria: $acceptanceCriteria, dependencies: $dependencies, dependents: $dependents, order: $order, context: $context, tasks: $tasks, metadata: $metadata, riskWarnings: $riskWarnings, created: $created, updated: $updated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IssueImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.problemId, problemId) ||
                other.problemId == problemId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.repo, repo) || other.repo == repo) &&
            const DeepCollectionEquality().equals(
              other._targetFiles,
              _targetFiles,
            ) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(
              other._acceptanceCriteria,
              _acceptanceCriteria,
            ) &&
            const DeepCollectionEquality().equals(
              other._dependencies,
              _dependencies,
            ) &&
            const DeepCollectionEquality().equals(
              other._dependents,
              _dependents,
            ) &&
            (identical(other.order, order) || other.order == order) &&
            (identical(other.context, context) || other.context == context) &&
            const DeepCollectionEquality().equals(other._tasks, _tasks) &&
            (identical(other.metadata, metadata) ||
                other.metadata == metadata) &&
            const DeepCollectionEquality().equals(
              other._riskWarnings,
              _riskWarnings,
            ) &&
            (identical(other.created, created) || other.created == created) &&
            (identical(other.updated, updated) || other.updated == updated));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    problemId,
    title,
    status,
    repo,
    const DeepCollectionEquality().hash(_targetFiles),
    description,
    const DeepCollectionEquality().hash(_acceptanceCriteria),
    const DeepCollectionEquality().hash(_dependencies),
    const DeepCollectionEquality().hash(_dependents),
    order,
    context,
    const DeepCollectionEquality().hash(_tasks),
    metadata,
    const DeepCollectionEquality().hash(_riskWarnings),
    created,
    updated,
  );

  /// Create a copy of Issue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IssueImplCopyWith<_$IssueImpl> get copyWith =>
      __$$IssueImplCopyWithImpl<_$IssueImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IssueImplToJson(this);
  }
}

abstract class _Issue implements Issue {
  const factory _Issue({
    required final String id,
    @JsonKey(name: 'problemId') required final String problemId,
    required final String title,
    required final IssueStatus status,
    required final String repo,
    @JsonKey(name: 'targetFiles') final List<String> targetFiles,
    required final String description,
    @JsonKey(name: 'acceptanceCriteria') final List<String> acceptanceCriteria,
    final List<String> dependencies,
    final List<String> dependents,
    final int order,
    required final IssueContext context,
    final List<String> tasks,
    required final IssueMetadata metadata,
    @JsonKey(name: 'riskWarnings') final List<RiskWarning> riskWarnings,
    required final String created,
    final String? updated,
  }) = _$IssueImpl;

  factory _Issue.fromJson(Map<String, dynamic> json) = _$IssueImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'problemId')
  String get problemId;
  @override
  String get title;
  @override
  IssueStatus get status;
  @override
  String get repo;
  @override
  @JsonKey(name: 'targetFiles')
  List<String> get targetFiles;
  @override
  String get description;
  @override
  @JsonKey(name: 'acceptanceCriteria')
  List<String> get acceptanceCriteria;
  @override
  List<String> get dependencies;
  @override
  List<String> get dependents;
  @override
  int get order;
  @override
  IssueContext get context;
  @override
  List<String> get tasks;
  @override
  IssueMetadata get metadata;
  @override
  @JsonKey(name: 'riskWarnings')
  List<RiskWarning> get riskWarnings;
  @override
  String get created;
  @override
  String? get updated;

  /// Create a copy of Issue
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IssueImplCopyWith<_$IssueImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
