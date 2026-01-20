// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rag.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ChunkMetadata _$ChunkMetadataFromJson(Map<String, dynamic> json) {
  return _ChunkMetadata.fromJson(json);
}

/// @nodoc
mixin _$ChunkMetadata {
  String get repo => throw _privateConstructorUsedError;
  @JsonKey(name: 'filePath')
  String get filePath => throw _privateConstructorUsedError;
  @JsonKey(name: 'sourceType')
  SourceType get sourceType => throw _privateConstructorUsedError;
  String? get language => throw _privateConstructorUsedError;
  @JsonKey(name: 'functionName')
  String? get functionName => throw _privateConstructorUsedError;
  @JsonKey(name: 'className')
  String? get className => throw _privateConstructorUsedError;
  @JsonKey(name: 'lineStart')
  int? get lineStart => throw _privateConstructorUsedError;
  @JsonKey(name: 'lineEnd')
  int? get lineEnd => throw _privateConstructorUsedError;
  @JsonKey(name: 'lastModified')
  String? get lastModified => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;

  /// Serializes this ChunkMetadata to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChunkMetadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChunkMetadataCopyWith<ChunkMetadata> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChunkMetadataCopyWith<$Res> {
  factory $ChunkMetadataCopyWith(
    ChunkMetadata value,
    $Res Function(ChunkMetadata) then,
  ) = _$ChunkMetadataCopyWithImpl<$Res, ChunkMetadata>;
  @useResult
  $Res call({
    String repo,
    @JsonKey(name: 'filePath') String filePath,
    @JsonKey(name: 'sourceType') SourceType sourceType,
    String? language,
    @JsonKey(name: 'functionName') String? functionName,
    @JsonKey(name: 'className') String? className,
    @JsonKey(name: 'lineStart') int? lineStart,
    @JsonKey(name: 'lineEnd') int? lineEnd,
    @JsonKey(name: 'lastModified') String? lastModified,
    List<String> tags,
  });
}

/// @nodoc
class _$ChunkMetadataCopyWithImpl<$Res, $Val extends ChunkMetadata>
    implements $ChunkMetadataCopyWith<$Res> {
  _$ChunkMetadataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChunkMetadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? repo = null,
    Object? filePath = null,
    Object? sourceType = null,
    Object? language = freezed,
    Object? functionName = freezed,
    Object? className = freezed,
    Object? lineStart = freezed,
    Object? lineEnd = freezed,
    Object? lastModified = freezed,
    Object? tags = null,
  }) {
    return _then(
      _value.copyWith(
            repo: null == repo
                ? _value.repo
                : repo // ignore: cast_nullable_to_non_nullable
                      as String,
            filePath: null == filePath
                ? _value.filePath
                : filePath // ignore: cast_nullable_to_non_nullable
                      as String,
            sourceType: null == sourceType
                ? _value.sourceType
                : sourceType // ignore: cast_nullable_to_non_nullable
                      as SourceType,
            language: freezed == language
                ? _value.language
                : language // ignore: cast_nullable_to_non_nullable
                      as String?,
            functionName: freezed == functionName
                ? _value.functionName
                : functionName // ignore: cast_nullable_to_non_nullable
                      as String?,
            className: freezed == className
                ? _value.className
                : className // ignore: cast_nullable_to_non_nullable
                      as String?,
            lineStart: freezed == lineStart
                ? _value.lineStart
                : lineStart // ignore: cast_nullable_to_non_nullable
                      as int?,
            lineEnd: freezed == lineEnd
                ? _value.lineEnd
                : lineEnd // ignore: cast_nullable_to_non_nullable
                      as int?,
            lastModified: freezed == lastModified
                ? _value.lastModified
                : lastModified // ignore: cast_nullable_to_non_nullable
                      as String?,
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
abstract class _$$ChunkMetadataImplCopyWith<$Res>
    implements $ChunkMetadataCopyWith<$Res> {
  factory _$$ChunkMetadataImplCopyWith(
    _$ChunkMetadataImpl value,
    $Res Function(_$ChunkMetadataImpl) then,
  ) = __$$ChunkMetadataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String repo,
    @JsonKey(name: 'filePath') String filePath,
    @JsonKey(name: 'sourceType') SourceType sourceType,
    String? language,
    @JsonKey(name: 'functionName') String? functionName,
    @JsonKey(name: 'className') String? className,
    @JsonKey(name: 'lineStart') int? lineStart,
    @JsonKey(name: 'lineEnd') int? lineEnd,
    @JsonKey(name: 'lastModified') String? lastModified,
    List<String> tags,
  });
}

/// @nodoc
class __$$ChunkMetadataImplCopyWithImpl<$Res>
    extends _$ChunkMetadataCopyWithImpl<$Res, _$ChunkMetadataImpl>
    implements _$$ChunkMetadataImplCopyWith<$Res> {
  __$$ChunkMetadataImplCopyWithImpl(
    _$ChunkMetadataImpl _value,
    $Res Function(_$ChunkMetadataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChunkMetadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? repo = null,
    Object? filePath = null,
    Object? sourceType = null,
    Object? language = freezed,
    Object? functionName = freezed,
    Object? className = freezed,
    Object? lineStart = freezed,
    Object? lineEnd = freezed,
    Object? lastModified = freezed,
    Object? tags = null,
  }) {
    return _then(
      _$ChunkMetadataImpl(
        repo: null == repo
            ? _value.repo
            : repo // ignore: cast_nullable_to_non_nullable
                  as String,
        filePath: null == filePath
            ? _value.filePath
            : filePath // ignore: cast_nullable_to_non_nullable
                  as String,
        sourceType: null == sourceType
            ? _value.sourceType
            : sourceType // ignore: cast_nullable_to_non_nullable
                  as SourceType,
        language: freezed == language
            ? _value.language
            : language // ignore: cast_nullable_to_non_nullable
                  as String?,
        functionName: freezed == functionName
            ? _value.functionName
            : functionName // ignore: cast_nullable_to_non_nullable
                  as String?,
        className: freezed == className
            ? _value.className
            : className // ignore: cast_nullable_to_non_nullable
                  as String?,
        lineStart: freezed == lineStart
            ? _value.lineStart
            : lineStart // ignore: cast_nullable_to_non_nullable
                  as int?,
        lineEnd: freezed == lineEnd
            ? _value.lineEnd
            : lineEnd // ignore: cast_nullable_to_non_nullable
                  as int?,
        lastModified: freezed == lastModified
            ? _value.lastModified
            : lastModified // ignore: cast_nullable_to_non_nullable
                  as String?,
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
class _$ChunkMetadataImpl implements _ChunkMetadata {
  const _$ChunkMetadataImpl({
    required this.repo,
    @JsonKey(name: 'filePath') required this.filePath,
    @JsonKey(name: 'sourceType') required this.sourceType,
    this.language,
    @JsonKey(name: 'functionName') this.functionName,
    @JsonKey(name: 'className') this.className,
    @JsonKey(name: 'lineStart') this.lineStart,
    @JsonKey(name: 'lineEnd') this.lineEnd,
    @JsonKey(name: 'lastModified') this.lastModified,
    final List<String> tags = const [],
  }) : _tags = tags;

  factory _$ChunkMetadataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChunkMetadataImplFromJson(json);

  @override
  final String repo;
  @override
  @JsonKey(name: 'filePath')
  final String filePath;
  @override
  @JsonKey(name: 'sourceType')
  final SourceType sourceType;
  @override
  final String? language;
  @override
  @JsonKey(name: 'functionName')
  final String? functionName;
  @override
  @JsonKey(name: 'className')
  final String? className;
  @override
  @JsonKey(name: 'lineStart')
  final int? lineStart;
  @override
  @JsonKey(name: 'lineEnd')
  final int? lineEnd;
  @override
  @JsonKey(name: 'lastModified')
  final String? lastModified;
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
    return 'ChunkMetadata(repo: $repo, filePath: $filePath, sourceType: $sourceType, language: $language, functionName: $functionName, className: $className, lineStart: $lineStart, lineEnd: $lineEnd, lastModified: $lastModified, tags: $tags)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChunkMetadataImpl &&
            (identical(other.repo, repo) || other.repo == repo) &&
            (identical(other.filePath, filePath) ||
                other.filePath == filePath) &&
            (identical(other.sourceType, sourceType) ||
                other.sourceType == sourceType) &&
            (identical(other.language, language) ||
                other.language == language) &&
            (identical(other.functionName, functionName) ||
                other.functionName == functionName) &&
            (identical(other.className, className) ||
                other.className == className) &&
            (identical(other.lineStart, lineStart) ||
                other.lineStart == lineStart) &&
            (identical(other.lineEnd, lineEnd) || other.lineEnd == lineEnd) &&
            (identical(other.lastModified, lastModified) ||
                other.lastModified == lastModified) &&
            const DeepCollectionEquality().equals(other._tags, _tags));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    repo,
    filePath,
    sourceType,
    language,
    functionName,
    className,
    lineStart,
    lineEnd,
    lastModified,
    const DeepCollectionEquality().hash(_tags),
  );

  /// Create a copy of ChunkMetadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChunkMetadataImplCopyWith<_$ChunkMetadataImpl> get copyWith =>
      __$$ChunkMetadataImplCopyWithImpl<_$ChunkMetadataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChunkMetadataImplToJson(this);
  }
}

abstract class _ChunkMetadata implements ChunkMetadata {
  const factory _ChunkMetadata({
    required final String repo,
    @JsonKey(name: 'filePath') required final String filePath,
    @JsonKey(name: 'sourceType') required final SourceType sourceType,
    final String? language,
    @JsonKey(name: 'functionName') final String? functionName,
    @JsonKey(name: 'className') final String? className,
    @JsonKey(name: 'lineStart') final int? lineStart,
    @JsonKey(name: 'lineEnd') final int? lineEnd,
    @JsonKey(name: 'lastModified') final String? lastModified,
    final List<String> tags,
  }) = _$ChunkMetadataImpl;

  factory _ChunkMetadata.fromJson(Map<String, dynamic> json) =
      _$ChunkMetadataImpl.fromJson;

  @override
  String get repo;
  @override
  @JsonKey(name: 'filePath')
  String get filePath;
  @override
  @JsonKey(name: 'sourceType')
  SourceType get sourceType;
  @override
  String? get language;
  @override
  @JsonKey(name: 'functionName')
  String? get functionName;
  @override
  @JsonKey(name: 'className')
  String? get className;
  @override
  @JsonKey(name: 'lineStart')
  int? get lineStart;
  @override
  @JsonKey(name: 'lineEnd')
  int? get lineEnd;
  @override
  @JsonKey(name: 'lastModified')
  String? get lastModified;
  @override
  List<String> get tags;

  /// Create a copy of ChunkMetadata
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChunkMetadataImplCopyWith<_$ChunkMetadataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

IndexedChunk _$IndexedChunkFromJson(Map<String, dynamic> json) {
  return _IndexedChunk.fromJson(json);
}

/// @nodoc
mixin _$IndexedChunk {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'collection')
  CollectionType get collection => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  ChunkMetadata get metadata => throw _privateConstructorUsedError;
  @JsonKey(name: 'embeddingModel')
  String? get embeddingModel => throw _privateConstructorUsedError;
  @JsonKey(name: 'indexedAt')
  String? get indexedAt => throw _privateConstructorUsedError;

  /// Serializes this IndexedChunk to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of IndexedChunk
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IndexedChunkCopyWith<IndexedChunk> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndexedChunkCopyWith<$Res> {
  factory $IndexedChunkCopyWith(
    IndexedChunk value,
    $Res Function(IndexedChunk) then,
  ) = _$IndexedChunkCopyWithImpl<$Res, IndexedChunk>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'collection') CollectionType collection,
    String content,
    ChunkMetadata metadata,
    @JsonKey(name: 'embeddingModel') String? embeddingModel,
    @JsonKey(name: 'indexedAt') String? indexedAt,
  });

  $ChunkMetadataCopyWith<$Res> get metadata;
}

/// @nodoc
class _$IndexedChunkCopyWithImpl<$Res, $Val extends IndexedChunk>
    implements $IndexedChunkCopyWith<$Res> {
  _$IndexedChunkCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of IndexedChunk
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? collection = null,
    Object? content = null,
    Object? metadata = null,
    Object? embeddingModel = freezed,
    Object? indexedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            collection: null == collection
                ? _value.collection
                : collection // ignore: cast_nullable_to_non_nullable
                      as CollectionType,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String,
            metadata: null == metadata
                ? _value.metadata
                : metadata // ignore: cast_nullable_to_non_nullable
                      as ChunkMetadata,
            embeddingModel: freezed == embeddingModel
                ? _value.embeddingModel
                : embeddingModel // ignore: cast_nullable_to_non_nullable
                      as String?,
            indexedAt: freezed == indexedAt
                ? _value.indexedAt
                : indexedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of IndexedChunk
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChunkMetadataCopyWith<$Res> get metadata {
    return $ChunkMetadataCopyWith<$Res>(_value.metadata, (value) {
      return _then(_value.copyWith(metadata: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$IndexedChunkImplCopyWith<$Res>
    implements $IndexedChunkCopyWith<$Res> {
  factory _$$IndexedChunkImplCopyWith(
    _$IndexedChunkImpl value,
    $Res Function(_$IndexedChunkImpl) then,
  ) = __$$IndexedChunkImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'collection') CollectionType collection,
    String content,
    ChunkMetadata metadata,
    @JsonKey(name: 'embeddingModel') String? embeddingModel,
    @JsonKey(name: 'indexedAt') String? indexedAt,
  });

  @override
  $ChunkMetadataCopyWith<$Res> get metadata;
}

/// @nodoc
class __$$IndexedChunkImplCopyWithImpl<$Res>
    extends _$IndexedChunkCopyWithImpl<$Res, _$IndexedChunkImpl>
    implements _$$IndexedChunkImplCopyWith<$Res> {
  __$$IndexedChunkImplCopyWithImpl(
    _$IndexedChunkImpl _value,
    $Res Function(_$IndexedChunkImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of IndexedChunk
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? collection = null,
    Object? content = null,
    Object? metadata = null,
    Object? embeddingModel = freezed,
    Object? indexedAt = freezed,
  }) {
    return _then(
      _$IndexedChunkImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        collection: null == collection
            ? _value.collection
            : collection // ignore: cast_nullable_to_non_nullable
                  as CollectionType,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        metadata: null == metadata
            ? _value.metadata
            : metadata // ignore: cast_nullable_to_non_nullable
                  as ChunkMetadata,
        embeddingModel: freezed == embeddingModel
            ? _value.embeddingModel
            : embeddingModel // ignore: cast_nullable_to_non_nullable
                  as String?,
        indexedAt: freezed == indexedAt
            ? _value.indexedAt
            : indexedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$IndexedChunkImpl implements _IndexedChunk {
  const _$IndexedChunkImpl({
    required this.id,
    @JsonKey(name: 'collection') required this.collection,
    required this.content,
    required this.metadata,
    @JsonKey(name: 'embeddingModel') this.embeddingModel,
    @JsonKey(name: 'indexedAt') this.indexedAt,
  });

  factory _$IndexedChunkImpl.fromJson(Map<String, dynamic> json) =>
      _$$IndexedChunkImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'collection')
  final CollectionType collection;
  @override
  final String content;
  @override
  final ChunkMetadata metadata;
  @override
  @JsonKey(name: 'embeddingModel')
  final String? embeddingModel;
  @override
  @JsonKey(name: 'indexedAt')
  final String? indexedAt;

  @override
  String toString() {
    return 'IndexedChunk(id: $id, collection: $collection, content: $content, metadata: $metadata, embeddingModel: $embeddingModel, indexedAt: $indexedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndexedChunkImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.collection, collection) ||
                other.collection == collection) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.metadata, metadata) ||
                other.metadata == metadata) &&
            (identical(other.embeddingModel, embeddingModel) ||
                other.embeddingModel == embeddingModel) &&
            (identical(other.indexedAt, indexedAt) ||
                other.indexedAt == indexedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    collection,
    content,
    metadata,
    embeddingModel,
    indexedAt,
  );

  /// Create a copy of IndexedChunk
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IndexedChunkImplCopyWith<_$IndexedChunkImpl> get copyWith =>
      __$$IndexedChunkImplCopyWithImpl<_$IndexedChunkImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IndexedChunkImplToJson(this);
  }
}

abstract class _IndexedChunk implements IndexedChunk {
  const factory _IndexedChunk({
    required final String id,
    @JsonKey(name: 'collection') required final CollectionType collection,
    required final String content,
    required final ChunkMetadata metadata,
    @JsonKey(name: 'embeddingModel') final String? embeddingModel,
    @JsonKey(name: 'indexedAt') final String? indexedAt,
  }) = _$IndexedChunkImpl;

  factory _IndexedChunk.fromJson(Map<String, dynamic> json) =
      _$IndexedChunkImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'collection')
  CollectionType get collection;
  @override
  String get content;
  @override
  ChunkMetadata get metadata;
  @override
  @JsonKey(name: 'embeddingModel')
  String? get embeddingModel;
  @override
  @JsonKey(name: 'indexedAt')
  String? get indexedAt;

  /// Create a copy of IndexedChunk
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IndexedChunkImplCopyWith<_$IndexedChunkImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SearchResult _$SearchResultFromJson(Map<String, dynamic> json) {
  return _SearchResult.fromJson(json);
}

/// @nodoc
mixin _$SearchResult {
  String get id => throw _privateConstructorUsedError;
  double get score => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  ChunkMetadata get metadata => throw _privateConstructorUsedError;
  @JsonKey(name: 'highlights')
  List<String> get highlights => throw _privateConstructorUsedError;

  /// Serializes this SearchResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SearchResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SearchResultCopyWith<SearchResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchResultCopyWith<$Res> {
  factory $SearchResultCopyWith(
    SearchResult value,
    $Res Function(SearchResult) then,
  ) = _$SearchResultCopyWithImpl<$Res, SearchResult>;
  @useResult
  $Res call({
    String id,
    double score,
    String content,
    ChunkMetadata metadata,
    @JsonKey(name: 'highlights') List<String> highlights,
  });

  $ChunkMetadataCopyWith<$Res> get metadata;
}

/// @nodoc
class _$SearchResultCopyWithImpl<$Res, $Val extends SearchResult>
    implements $SearchResultCopyWith<$Res> {
  _$SearchResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? score = null,
    Object? content = null,
    Object? metadata = null,
    Object? highlights = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            score: null == score
                ? _value.score
                : score // ignore: cast_nullable_to_non_nullable
                      as double,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String,
            metadata: null == metadata
                ? _value.metadata
                : metadata // ignore: cast_nullable_to_non_nullable
                      as ChunkMetadata,
            highlights: null == highlights
                ? _value.highlights
                : highlights // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }

  /// Create a copy of SearchResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChunkMetadataCopyWith<$Res> get metadata {
    return $ChunkMetadataCopyWith<$Res>(_value.metadata, (value) {
      return _then(_value.copyWith(metadata: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SearchResultImplCopyWith<$Res>
    implements $SearchResultCopyWith<$Res> {
  factory _$$SearchResultImplCopyWith(
    _$SearchResultImpl value,
    $Res Function(_$SearchResultImpl) then,
  ) = __$$SearchResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    double score,
    String content,
    ChunkMetadata metadata,
    @JsonKey(name: 'highlights') List<String> highlights,
  });

  @override
  $ChunkMetadataCopyWith<$Res> get metadata;
}

/// @nodoc
class __$$SearchResultImplCopyWithImpl<$Res>
    extends _$SearchResultCopyWithImpl<$Res, _$SearchResultImpl>
    implements _$$SearchResultImplCopyWith<$Res> {
  __$$SearchResultImplCopyWithImpl(
    _$SearchResultImpl _value,
    $Res Function(_$SearchResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SearchResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? score = null,
    Object? content = null,
    Object? metadata = null,
    Object? highlights = null,
  }) {
    return _then(
      _$SearchResultImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        score: null == score
            ? _value.score
            : score // ignore: cast_nullable_to_non_nullable
                  as double,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        metadata: null == metadata
            ? _value.metadata
            : metadata // ignore: cast_nullable_to_non_nullable
                  as ChunkMetadata,
        highlights: null == highlights
            ? _value._highlights
            : highlights // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SearchResultImpl implements _SearchResult {
  const _$SearchResultImpl({
    required this.id,
    required this.score,
    required this.content,
    required this.metadata,
    @JsonKey(name: 'highlights') final List<String> highlights = const [],
  }) : _highlights = highlights;

  factory _$SearchResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$SearchResultImplFromJson(json);

  @override
  final String id;
  @override
  final double score;
  @override
  final String content;
  @override
  final ChunkMetadata metadata;
  final List<String> _highlights;
  @override
  @JsonKey(name: 'highlights')
  List<String> get highlights {
    if (_highlights is EqualUnmodifiableListView) return _highlights;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_highlights);
  }

  @override
  String toString() {
    return 'SearchResult(id: $id, score: $score, content: $content, metadata: $metadata, highlights: $highlights)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchResultImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.metadata, metadata) ||
                other.metadata == metadata) &&
            const DeepCollectionEquality().equals(
              other._highlights,
              _highlights,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    score,
    content,
    metadata,
    const DeepCollectionEquality().hash(_highlights),
  );

  /// Create a copy of SearchResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchResultImplCopyWith<_$SearchResultImpl> get copyWith =>
      __$$SearchResultImplCopyWithImpl<_$SearchResultImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SearchResultImplToJson(this);
  }
}

abstract class _SearchResult implements SearchResult {
  const factory _SearchResult({
    required final String id,
    required final double score,
    required final String content,
    required final ChunkMetadata metadata,
    @JsonKey(name: 'highlights') final List<String> highlights,
  }) = _$SearchResultImpl;

  factory _SearchResult.fromJson(Map<String, dynamic> json) =
      _$SearchResultImpl.fromJson;

  @override
  String get id;
  @override
  double get score;
  @override
  String get content;
  @override
  ChunkMetadata get metadata;
  @override
  @JsonKey(name: 'highlights')
  List<String> get highlights;

  /// Create a copy of SearchResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchResultImplCopyWith<_$SearchResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RagQuery _$RagQueryFromJson(Map<String, dynamic> json) {
  return _RagQuery.fromJson(json);
}

/// @nodoc
mixin _$RagQuery {
  String get query => throw _privateConstructorUsedError;
  @JsonKey(name: 'collections')
  List<CollectionType> get collections => throw _privateConstructorUsedError;
  int get limit => throw _privateConstructorUsedError;
  @JsonKey(name: 'minScore')
  double get minScore => throw _privateConstructorUsedError;
  @JsonKey(name: 'filterRepos')
  List<String> get filterRepos => throw _privateConstructorUsedError;
  @JsonKey(name: 'filterLanguages')
  List<String> get filterLanguages => throw _privateConstructorUsedError;
  @JsonKey(name: 'filterTags')
  List<String> get filterTags => throw _privateConstructorUsedError;

  /// Serializes this RagQuery to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RagQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RagQueryCopyWith<RagQuery> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RagQueryCopyWith<$Res> {
  factory $RagQueryCopyWith(RagQuery value, $Res Function(RagQuery) then) =
      _$RagQueryCopyWithImpl<$Res, RagQuery>;
  @useResult
  $Res call({
    String query,
    @JsonKey(name: 'collections') List<CollectionType> collections,
    int limit,
    @JsonKey(name: 'minScore') double minScore,
    @JsonKey(name: 'filterRepos') List<String> filterRepos,
    @JsonKey(name: 'filterLanguages') List<String> filterLanguages,
    @JsonKey(name: 'filterTags') List<String> filterTags,
  });
}

/// @nodoc
class _$RagQueryCopyWithImpl<$Res, $Val extends RagQuery>
    implements $RagQueryCopyWith<$Res> {
  _$RagQueryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RagQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = null,
    Object? collections = null,
    Object? limit = null,
    Object? minScore = null,
    Object? filterRepos = null,
    Object? filterLanguages = null,
    Object? filterTags = null,
  }) {
    return _then(
      _value.copyWith(
            query: null == query
                ? _value.query
                : query // ignore: cast_nullable_to_non_nullable
                      as String,
            collections: null == collections
                ? _value.collections
                : collections // ignore: cast_nullable_to_non_nullable
                      as List<CollectionType>,
            limit: null == limit
                ? _value.limit
                : limit // ignore: cast_nullable_to_non_nullable
                      as int,
            minScore: null == minScore
                ? _value.minScore
                : minScore // ignore: cast_nullable_to_non_nullable
                      as double,
            filterRepos: null == filterRepos
                ? _value.filterRepos
                : filterRepos // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            filterLanguages: null == filterLanguages
                ? _value.filterLanguages
                : filterLanguages // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            filterTags: null == filterTags
                ? _value.filterTags
                : filterTags // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RagQueryImplCopyWith<$Res>
    implements $RagQueryCopyWith<$Res> {
  factory _$$RagQueryImplCopyWith(
    _$RagQueryImpl value,
    $Res Function(_$RagQueryImpl) then,
  ) = __$$RagQueryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String query,
    @JsonKey(name: 'collections') List<CollectionType> collections,
    int limit,
    @JsonKey(name: 'minScore') double minScore,
    @JsonKey(name: 'filterRepos') List<String> filterRepos,
    @JsonKey(name: 'filterLanguages') List<String> filterLanguages,
    @JsonKey(name: 'filterTags') List<String> filterTags,
  });
}

/// @nodoc
class __$$RagQueryImplCopyWithImpl<$Res>
    extends _$RagQueryCopyWithImpl<$Res, _$RagQueryImpl>
    implements _$$RagQueryImplCopyWith<$Res> {
  __$$RagQueryImplCopyWithImpl(
    _$RagQueryImpl _value,
    $Res Function(_$RagQueryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RagQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = null,
    Object? collections = null,
    Object? limit = null,
    Object? minScore = null,
    Object? filterRepos = null,
    Object? filterLanguages = null,
    Object? filterTags = null,
  }) {
    return _then(
      _$RagQueryImpl(
        query: null == query
            ? _value.query
            : query // ignore: cast_nullable_to_non_nullable
                  as String,
        collections: null == collections
            ? _value._collections
            : collections // ignore: cast_nullable_to_non_nullable
                  as List<CollectionType>,
        limit: null == limit
            ? _value.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as int,
        minScore: null == minScore
            ? _value.minScore
            : minScore // ignore: cast_nullable_to_non_nullable
                  as double,
        filterRepos: null == filterRepos
            ? _value._filterRepos
            : filterRepos // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        filterLanguages: null == filterLanguages
            ? _value._filterLanguages
            : filterLanguages // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        filterTags: null == filterTags
            ? _value._filterTags
            : filterTags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RagQueryImpl implements _RagQuery {
  const _$RagQueryImpl({
    required this.query,
    @JsonKey(name: 'collections')
    final List<CollectionType> collections = const [],
    this.limit = 10,
    @JsonKey(name: 'minScore') this.minScore = 0.5,
    @JsonKey(name: 'filterRepos') final List<String> filterRepos = const [],
    @JsonKey(name: 'filterLanguages')
    final List<String> filterLanguages = const [],
    @JsonKey(name: 'filterTags') final List<String> filterTags = const [],
  }) : _collections = collections,
       _filterRepos = filterRepos,
       _filterLanguages = filterLanguages,
       _filterTags = filterTags;

  factory _$RagQueryImpl.fromJson(Map<String, dynamic> json) =>
      _$$RagQueryImplFromJson(json);

  @override
  final String query;
  final List<CollectionType> _collections;
  @override
  @JsonKey(name: 'collections')
  List<CollectionType> get collections {
    if (_collections is EqualUnmodifiableListView) return _collections;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_collections);
  }

  @override
  @JsonKey()
  final int limit;
  @override
  @JsonKey(name: 'minScore')
  final double minScore;
  final List<String> _filterRepos;
  @override
  @JsonKey(name: 'filterRepos')
  List<String> get filterRepos {
    if (_filterRepos is EqualUnmodifiableListView) return _filterRepos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filterRepos);
  }

  final List<String> _filterLanguages;
  @override
  @JsonKey(name: 'filterLanguages')
  List<String> get filterLanguages {
    if (_filterLanguages is EqualUnmodifiableListView) return _filterLanguages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filterLanguages);
  }

  final List<String> _filterTags;
  @override
  @JsonKey(name: 'filterTags')
  List<String> get filterTags {
    if (_filterTags is EqualUnmodifiableListView) return _filterTags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filterTags);
  }

  @override
  String toString() {
    return 'RagQuery(query: $query, collections: $collections, limit: $limit, minScore: $minScore, filterRepos: $filterRepos, filterLanguages: $filterLanguages, filterTags: $filterTags)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RagQueryImpl &&
            (identical(other.query, query) || other.query == query) &&
            const DeepCollectionEquality().equals(
              other._collections,
              _collections,
            ) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.minScore, minScore) ||
                other.minScore == minScore) &&
            const DeepCollectionEquality().equals(
              other._filterRepos,
              _filterRepos,
            ) &&
            const DeepCollectionEquality().equals(
              other._filterLanguages,
              _filterLanguages,
            ) &&
            const DeepCollectionEquality().equals(
              other._filterTags,
              _filterTags,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    query,
    const DeepCollectionEquality().hash(_collections),
    limit,
    minScore,
    const DeepCollectionEquality().hash(_filterRepos),
    const DeepCollectionEquality().hash(_filterLanguages),
    const DeepCollectionEquality().hash(_filterTags),
  );

  /// Create a copy of RagQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RagQueryImplCopyWith<_$RagQueryImpl> get copyWith =>
      __$$RagQueryImplCopyWithImpl<_$RagQueryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RagQueryImplToJson(this);
  }
}

abstract class _RagQuery implements RagQuery {
  const factory _RagQuery({
    required final String query,
    @JsonKey(name: 'collections') final List<CollectionType> collections,
    final int limit,
    @JsonKey(name: 'minScore') final double minScore,
    @JsonKey(name: 'filterRepos') final List<String> filterRepos,
    @JsonKey(name: 'filterLanguages') final List<String> filterLanguages,
    @JsonKey(name: 'filterTags') final List<String> filterTags,
  }) = _$RagQueryImpl;

  factory _RagQuery.fromJson(Map<String, dynamic> json) =
      _$RagQueryImpl.fromJson;

  @override
  String get query;
  @override
  @JsonKey(name: 'collections')
  List<CollectionType> get collections;
  @override
  int get limit;
  @override
  @JsonKey(name: 'minScore')
  double get minScore;
  @override
  @JsonKey(name: 'filterRepos')
  List<String> get filterRepos;
  @override
  @JsonKey(name: 'filterLanguages')
  List<String> get filterLanguages;
  @override
  @JsonKey(name: 'filterTags')
  List<String> get filterTags;

  /// Create a copy of RagQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RagQueryImplCopyWith<_$RagQueryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RagSearchResponse _$RagSearchResponseFromJson(Map<String, dynamic> json) {
  return _RagSearchResponse.fromJson(json);
}

/// @nodoc
mixin _$RagSearchResponse {
  String get query => throw _privateConstructorUsedError;
  List<SearchResult> get results => throw _privateConstructorUsedError;
  @JsonKey(name: 'totalFound')
  int get totalFound => throw _privateConstructorUsedError;
  @JsonKey(name: 'searchTimeMs')
  int? get searchTimeMs => throw _privateConstructorUsedError;

  /// Serializes this RagSearchResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RagSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RagSearchResponseCopyWith<RagSearchResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RagSearchResponseCopyWith<$Res> {
  factory $RagSearchResponseCopyWith(
    RagSearchResponse value,
    $Res Function(RagSearchResponse) then,
  ) = _$RagSearchResponseCopyWithImpl<$Res, RagSearchResponse>;
  @useResult
  $Res call({
    String query,
    List<SearchResult> results,
    @JsonKey(name: 'totalFound') int totalFound,
    @JsonKey(name: 'searchTimeMs') int? searchTimeMs,
  });
}

/// @nodoc
class _$RagSearchResponseCopyWithImpl<$Res, $Val extends RagSearchResponse>
    implements $RagSearchResponseCopyWith<$Res> {
  _$RagSearchResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RagSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = null,
    Object? results = null,
    Object? totalFound = null,
    Object? searchTimeMs = freezed,
  }) {
    return _then(
      _value.copyWith(
            query: null == query
                ? _value.query
                : query // ignore: cast_nullable_to_non_nullable
                      as String,
            results: null == results
                ? _value.results
                : results // ignore: cast_nullable_to_non_nullable
                      as List<SearchResult>,
            totalFound: null == totalFound
                ? _value.totalFound
                : totalFound // ignore: cast_nullable_to_non_nullable
                      as int,
            searchTimeMs: freezed == searchTimeMs
                ? _value.searchTimeMs
                : searchTimeMs // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RagSearchResponseImplCopyWith<$Res>
    implements $RagSearchResponseCopyWith<$Res> {
  factory _$$RagSearchResponseImplCopyWith(
    _$RagSearchResponseImpl value,
    $Res Function(_$RagSearchResponseImpl) then,
  ) = __$$RagSearchResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String query,
    List<SearchResult> results,
    @JsonKey(name: 'totalFound') int totalFound,
    @JsonKey(name: 'searchTimeMs') int? searchTimeMs,
  });
}

/// @nodoc
class __$$RagSearchResponseImplCopyWithImpl<$Res>
    extends _$RagSearchResponseCopyWithImpl<$Res, _$RagSearchResponseImpl>
    implements _$$RagSearchResponseImplCopyWith<$Res> {
  __$$RagSearchResponseImplCopyWithImpl(
    _$RagSearchResponseImpl _value,
    $Res Function(_$RagSearchResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RagSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = null,
    Object? results = null,
    Object? totalFound = null,
    Object? searchTimeMs = freezed,
  }) {
    return _then(
      _$RagSearchResponseImpl(
        query: null == query
            ? _value.query
            : query // ignore: cast_nullable_to_non_nullable
                  as String,
        results: null == results
            ? _value._results
            : results // ignore: cast_nullable_to_non_nullable
                  as List<SearchResult>,
        totalFound: null == totalFound
            ? _value.totalFound
            : totalFound // ignore: cast_nullable_to_non_nullable
                  as int,
        searchTimeMs: freezed == searchTimeMs
            ? _value.searchTimeMs
            : searchTimeMs // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RagSearchResponseImpl implements _RagSearchResponse {
  const _$RagSearchResponseImpl({
    required this.query,
    required final List<SearchResult> results,
    @JsonKey(name: 'totalFound') this.totalFound = 0,
    @JsonKey(name: 'searchTimeMs') this.searchTimeMs,
  }) : _results = results;

  factory _$RagSearchResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$RagSearchResponseImplFromJson(json);

  @override
  final String query;
  final List<SearchResult> _results;
  @override
  List<SearchResult> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  @JsonKey(name: 'totalFound')
  final int totalFound;
  @override
  @JsonKey(name: 'searchTimeMs')
  final int? searchTimeMs;

  @override
  String toString() {
    return 'RagSearchResponse(query: $query, results: $results, totalFound: $totalFound, searchTimeMs: $searchTimeMs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RagSearchResponseImpl &&
            (identical(other.query, query) || other.query == query) &&
            const DeepCollectionEquality().equals(other._results, _results) &&
            (identical(other.totalFound, totalFound) ||
                other.totalFound == totalFound) &&
            (identical(other.searchTimeMs, searchTimeMs) ||
                other.searchTimeMs == searchTimeMs));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    query,
    const DeepCollectionEquality().hash(_results),
    totalFound,
    searchTimeMs,
  );

  /// Create a copy of RagSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RagSearchResponseImplCopyWith<_$RagSearchResponseImpl> get copyWith =>
      __$$RagSearchResponseImplCopyWithImpl<_$RagSearchResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RagSearchResponseImplToJson(this);
  }
}

abstract class _RagSearchResponse implements RagSearchResponse {
  const factory _RagSearchResponse({
    required final String query,
    required final List<SearchResult> results,
    @JsonKey(name: 'totalFound') final int totalFound,
    @JsonKey(name: 'searchTimeMs') final int? searchTimeMs,
  }) = _$RagSearchResponseImpl;

  factory _RagSearchResponse.fromJson(Map<String, dynamic> json) =
      _$RagSearchResponseImpl.fromJson;

  @override
  String get query;
  @override
  List<SearchResult> get results;
  @override
  @JsonKey(name: 'totalFound')
  int get totalFound;
  @override
  @JsonKey(name: 'searchTimeMs')
  int? get searchTimeMs;

  /// Create a copy of RagSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RagSearchResponseImplCopyWith<_$RagSearchResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CollectionStats _$CollectionStatsFromJson(Map<String, dynamic> json) {
  return _CollectionStats.fromJson(json);
}

/// @nodoc
mixin _$CollectionStats {
  @JsonKey(name: 'collection')
  CollectionType get collection => throw _privateConstructorUsedError;
  @JsonKey(name: 'chunkCount')
  int get chunkCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'fileCount')
  int get fileCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'repoCount')
  int get repoCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'lastIndexed')
  String? get lastIndexed => throw _privateConstructorUsedError;
  @JsonKey(name: 'sizeBytes')
  int? get sizeBytes => throw _privateConstructorUsedError;

  /// Serializes this CollectionStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CollectionStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CollectionStatsCopyWith<CollectionStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CollectionStatsCopyWith<$Res> {
  factory $CollectionStatsCopyWith(
    CollectionStats value,
    $Res Function(CollectionStats) then,
  ) = _$CollectionStatsCopyWithImpl<$Res, CollectionStats>;
  @useResult
  $Res call({
    @JsonKey(name: 'collection') CollectionType collection,
    @JsonKey(name: 'chunkCount') int chunkCount,
    @JsonKey(name: 'fileCount') int fileCount,
    @JsonKey(name: 'repoCount') int repoCount,
    @JsonKey(name: 'lastIndexed') String? lastIndexed,
    @JsonKey(name: 'sizeBytes') int? sizeBytes,
  });
}

/// @nodoc
class _$CollectionStatsCopyWithImpl<$Res, $Val extends CollectionStats>
    implements $CollectionStatsCopyWith<$Res> {
  _$CollectionStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CollectionStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? collection = null,
    Object? chunkCount = null,
    Object? fileCount = null,
    Object? repoCount = null,
    Object? lastIndexed = freezed,
    Object? sizeBytes = freezed,
  }) {
    return _then(
      _value.copyWith(
            collection: null == collection
                ? _value.collection
                : collection // ignore: cast_nullable_to_non_nullable
                      as CollectionType,
            chunkCount: null == chunkCount
                ? _value.chunkCount
                : chunkCount // ignore: cast_nullable_to_non_nullable
                      as int,
            fileCount: null == fileCount
                ? _value.fileCount
                : fileCount // ignore: cast_nullable_to_non_nullable
                      as int,
            repoCount: null == repoCount
                ? _value.repoCount
                : repoCount // ignore: cast_nullable_to_non_nullable
                      as int,
            lastIndexed: freezed == lastIndexed
                ? _value.lastIndexed
                : lastIndexed // ignore: cast_nullable_to_non_nullable
                      as String?,
            sizeBytes: freezed == sizeBytes
                ? _value.sizeBytes
                : sizeBytes // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CollectionStatsImplCopyWith<$Res>
    implements $CollectionStatsCopyWith<$Res> {
  factory _$$CollectionStatsImplCopyWith(
    _$CollectionStatsImpl value,
    $Res Function(_$CollectionStatsImpl) then,
  ) = __$$CollectionStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'collection') CollectionType collection,
    @JsonKey(name: 'chunkCount') int chunkCount,
    @JsonKey(name: 'fileCount') int fileCount,
    @JsonKey(name: 'repoCount') int repoCount,
    @JsonKey(name: 'lastIndexed') String? lastIndexed,
    @JsonKey(name: 'sizeBytes') int? sizeBytes,
  });
}

/// @nodoc
class __$$CollectionStatsImplCopyWithImpl<$Res>
    extends _$CollectionStatsCopyWithImpl<$Res, _$CollectionStatsImpl>
    implements _$$CollectionStatsImplCopyWith<$Res> {
  __$$CollectionStatsImplCopyWithImpl(
    _$CollectionStatsImpl _value,
    $Res Function(_$CollectionStatsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CollectionStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? collection = null,
    Object? chunkCount = null,
    Object? fileCount = null,
    Object? repoCount = null,
    Object? lastIndexed = freezed,
    Object? sizeBytes = freezed,
  }) {
    return _then(
      _$CollectionStatsImpl(
        collection: null == collection
            ? _value.collection
            : collection // ignore: cast_nullable_to_non_nullable
                  as CollectionType,
        chunkCount: null == chunkCount
            ? _value.chunkCount
            : chunkCount // ignore: cast_nullable_to_non_nullable
                  as int,
        fileCount: null == fileCount
            ? _value.fileCount
            : fileCount // ignore: cast_nullable_to_non_nullable
                  as int,
        repoCount: null == repoCount
            ? _value.repoCount
            : repoCount // ignore: cast_nullable_to_non_nullable
                  as int,
        lastIndexed: freezed == lastIndexed
            ? _value.lastIndexed
            : lastIndexed // ignore: cast_nullable_to_non_nullable
                  as String?,
        sizeBytes: freezed == sizeBytes
            ? _value.sizeBytes
            : sizeBytes // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CollectionStatsImpl implements _CollectionStats {
  const _$CollectionStatsImpl({
    @JsonKey(name: 'collection') required this.collection,
    @JsonKey(name: 'chunkCount') this.chunkCount = 0,
    @JsonKey(name: 'fileCount') this.fileCount = 0,
    @JsonKey(name: 'repoCount') this.repoCount = 0,
    @JsonKey(name: 'lastIndexed') this.lastIndexed,
    @JsonKey(name: 'sizeBytes') this.sizeBytes,
  });

  factory _$CollectionStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$CollectionStatsImplFromJson(json);

  @override
  @JsonKey(name: 'collection')
  final CollectionType collection;
  @override
  @JsonKey(name: 'chunkCount')
  final int chunkCount;
  @override
  @JsonKey(name: 'fileCount')
  final int fileCount;
  @override
  @JsonKey(name: 'repoCount')
  final int repoCount;
  @override
  @JsonKey(name: 'lastIndexed')
  final String? lastIndexed;
  @override
  @JsonKey(name: 'sizeBytes')
  final int? sizeBytes;

  @override
  String toString() {
    return 'CollectionStats(collection: $collection, chunkCount: $chunkCount, fileCount: $fileCount, repoCount: $repoCount, lastIndexed: $lastIndexed, sizeBytes: $sizeBytes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CollectionStatsImpl &&
            (identical(other.collection, collection) ||
                other.collection == collection) &&
            (identical(other.chunkCount, chunkCount) ||
                other.chunkCount == chunkCount) &&
            (identical(other.fileCount, fileCount) ||
                other.fileCount == fileCount) &&
            (identical(other.repoCount, repoCount) ||
                other.repoCount == repoCount) &&
            (identical(other.lastIndexed, lastIndexed) ||
                other.lastIndexed == lastIndexed) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    collection,
    chunkCount,
    fileCount,
    repoCount,
    lastIndexed,
    sizeBytes,
  );

  /// Create a copy of CollectionStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CollectionStatsImplCopyWith<_$CollectionStatsImpl> get copyWith =>
      __$$CollectionStatsImplCopyWithImpl<_$CollectionStatsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CollectionStatsImplToJson(this);
  }
}

abstract class _CollectionStats implements CollectionStats {
  const factory _CollectionStats({
    @JsonKey(name: 'collection') required final CollectionType collection,
    @JsonKey(name: 'chunkCount') final int chunkCount,
    @JsonKey(name: 'fileCount') final int fileCount,
    @JsonKey(name: 'repoCount') final int repoCount,
    @JsonKey(name: 'lastIndexed') final String? lastIndexed,
    @JsonKey(name: 'sizeBytes') final int? sizeBytes,
  }) = _$CollectionStatsImpl;

  factory _CollectionStats.fromJson(Map<String, dynamic> json) =
      _$CollectionStatsImpl.fromJson;

  @override
  @JsonKey(name: 'collection')
  CollectionType get collection;
  @override
  @JsonKey(name: 'chunkCount')
  int get chunkCount;
  @override
  @JsonKey(name: 'fileCount')
  int get fileCount;
  @override
  @JsonKey(name: 'repoCount')
  int get repoCount;
  @override
  @JsonKey(name: 'lastIndexed')
  String? get lastIndexed;
  @override
  @JsonKey(name: 'sizeBytes')
  int? get sizeBytes;

  /// Create a copy of CollectionStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CollectionStatsImplCopyWith<_$CollectionStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RagConfig _$RagConfigFromJson(Map<String, dynamic> json) {
  return _RagConfig.fromJson(json);
}

/// @nodoc
mixin _$RagConfig {
  bool get enabled => throw _privateConstructorUsedError;
  @JsonKey(name: 'qdrantUrl')
  String get qdrantUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'embeddingModel')
  String get embeddingModel => throw _privateConstructorUsedError;
  @JsonKey(name: 'chunkSize')
  int get chunkSize => throw _privateConstructorUsedError;
  @JsonKey(name: 'chunkOverlap')
  int get chunkOverlap => throw _privateConstructorUsedError;
  @JsonKey(name: 'autoIndex')
  bool get autoIndex => throw _privateConstructorUsedError;
  @JsonKey(name: 'indexSchedule')
  String get indexSchedule => throw _privateConstructorUsedError;
  @JsonKey(name: 'excludePatterns')
  List<String> get excludePatterns => throw _privateConstructorUsedError;
  @JsonKey(name: 'includeExtensions')
  List<String> get includeExtensions => throw _privateConstructorUsedError;

  /// Serializes this RagConfig to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RagConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RagConfigCopyWith<RagConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RagConfigCopyWith<$Res> {
  factory $RagConfigCopyWith(RagConfig value, $Res Function(RagConfig) then) =
      _$RagConfigCopyWithImpl<$Res, RagConfig>;
  @useResult
  $Res call({
    bool enabled,
    @JsonKey(name: 'qdrantUrl') String qdrantUrl,
    @JsonKey(name: 'embeddingModel') String embeddingModel,
    @JsonKey(name: 'chunkSize') int chunkSize,
    @JsonKey(name: 'chunkOverlap') int chunkOverlap,
    @JsonKey(name: 'autoIndex') bool autoIndex,
    @JsonKey(name: 'indexSchedule') String indexSchedule,
    @JsonKey(name: 'excludePatterns') List<String> excludePatterns,
    @JsonKey(name: 'includeExtensions') List<String> includeExtensions,
  });
}

/// @nodoc
class _$RagConfigCopyWithImpl<$Res, $Val extends RagConfig>
    implements $RagConfigCopyWith<$Res> {
  _$RagConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RagConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enabled = null,
    Object? qdrantUrl = null,
    Object? embeddingModel = null,
    Object? chunkSize = null,
    Object? chunkOverlap = null,
    Object? autoIndex = null,
    Object? indexSchedule = null,
    Object? excludePatterns = null,
    Object? includeExtensions = null,
  }) {
    return _then(
      _value.copyWith(
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            qdrantUrl: null == qdrantUrl
                ? _value.qdrantUrl
                : qdrantUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            embeddingModel: null == embeddingModel
                ? _value.embeddingModel
                : embeddingModel // ignore: cast_nullable_to_non_nullable
                      as String,
            chunkSize: null == chunkSize
                ? _value.chunkSize
                : chunkSize // ignore: cast_nullable_to_non_nullable
                      as int,
            chunkOverlap: null == chunkOverlap
                ? _value.chunkOverlap
                : chunkOverlap // ignore: cast_nullable_to_non_nullable
                      as int,
            autoIndex: null == autoIndex
                ? _value.autoIndex
                : autoIndex // ignore: cast_nullable_to_non_nullable
                      as bool,
            indexSchedule: null == indexSchedule
                ? _value.indexSchedule
                : indexSchedule // ignore: cast_nullable_to_non_nullable
                      as String,
            excludePatterns: null == excludePatterns
                ? _value.excludePatterns
                : excludePatterns // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            includeExtensions: null == includeExtensions
                ? _value.includeExtensions
                : includeExtensions // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RagConfigImplCopyWith<$Res>
    implements $RagConfigCopyWith<$Res> {
  factory _$$RagConfigImplCopyWith(
    _$RagConfigImpl value,
    $Res Function(_$RagConfigImpl) then,
  ) = __$$RagConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool enabled,
    @JsonKey(name: 'qdrantUrl') String qdrantUrl,
    @JsonKey(name: 'embeddingModel') String embeddingModel,
    @JsonKey(name: 'chunkSize') int chunkSize,
    @JsonKey(name: 'chunkOverlap') int chunkOverlap,
    @JsonKey(name: 'autoIndex') bool autoIndex,
    @JsonKey(name: 'indexSchedule') String indexSchedule,
    @JsonKey(name: 'excludePatterns') List<String> excludePatterns,
    @JsonKey(name: 'includeExtensions') List<String> includeExtensions,
  });
}

/// @nodoc
class __$$RagConfigImplCopyWithImpl<$Res>
    extends _$RagConfigCopyWithImpl<$Res, _$RagConfigImpl>
    implements _$$RagConfigImplCopyWith<$Res> {
  __$$RagConfigImplCopyWithImpl(
    _$RagConfigImpl _value,
    $Res Function(_$RagConfigImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RagConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enabled = null,
    Object? qdrantUrl = null,
    Object? embeddingModel = null,
    Object? chunkSize = null,
    Object? chunkOverlap = null,
    Object? autoIndex = null,
    Object? indexSchedule = null,
    Object? excludePatterns = null,
    Object? includeExtensions = null,
  }) {
    return _then(
      _$RagConfigImpl(
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        qdrantUrl: null == qdrantUrl
            ? _value.qdrantUrl
            : qdrantUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        embeddingModel: null == embeddingModel
            ? _value.embeddingModel
            : embeddingModel // ignore: cast_nullable_to_non_nullable
                  as String,
        chunkSize: null == chunkSize
            ? _value.chunkSize
            : chunkSize // ignore: cast_nullable_to_non_nullable
                  as int,
        chunkOverlap: null == chunkOverlap
            ? _value.chunkOverlap
            : chunkOverlap // ignore: cast_nullable_to_non_nullable
                  as int,
        autoIndex: null == autoIndex
            ? _value.autoIndex
            : autoIndex // ignore: cast_nullable_to_non_nullable
                  as bool,
        indexSchedule: null == indexSchedule
            ? _value.indexSchedule
            : indexSchedule // ignore: cast_nullable_to_non_nullable
                  as String,
        excludePatterns: null == excludePatterns
            ? _value._excludePatterns
            : excludePatterns // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        includeExtensions: null == includeExtensions
            ? _value._includeExtensions
            : includeExtensions // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RagConfigImpl implements _RagConfig {
  const _$RagConfigImpl({
    this.enabled = false,
    @JsonKey(name: 'qdrantUrl') this.qdrantUrl = 'http://localhost:6333',
    @JsonKey(name: 'embeddingModel') this.embeddingModel = 'nomic-embed-code',
    @JsonKey(name: 'chunkSize') this.chunkSize = 500,
    @JsonKey(name: 'chunkOverlap') this.chunkOverlap = 50,
    @JsonKey(name: 'autoIndex') this.autoIndex = true,
    @JsonKey(name: 'indexSchedule') this.indexSchedule = 'weekly',
    @JsonKey(name: 'excludePatterns')
    final List<String> excludePatterns = const [
      'node_modules',
      '.git',
      'dist',
      'build',
    ],
    @JsonKey(name: 'includeExtensions')
    final List<String> includeExtensions = const [
      '.ts',
      '.js',
      '.dart',
      '.py',
      '.go',
      '.rs',
      '.md',
    ],
  }) : _excludePatterns = excludePatterns,
       _includeExtensions = includeExtensions;

  factory _$RagConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$RagConfigImplFromJson(json);

  @override
  @JsonKey()
  final bool enabled;
  @override
  @JsonKey(name: 'qdrantUrl')
  final String qdrantUrl;
  @override
  @JsonKey(name: 'embeddingModel')
  final String embeddingModel;
  @override
  @JsonKey(name: 'chunkSize')
  final int chunkSize;
  @override
  @JsonKey(name: 'chunkOverlap')
  final int chunkOverlap;
  @override
  @JsonKey(name: 'autoIndex')
  final bool autoIndex;
  @override
  @JsonKey(name: 'indexSchedule')
  final String indexSchedule;
  final List<String> _excludePatterns;
  @override
  @JsonKey(name: 'excludePatterns')
  List<String> get excludePatterns {
    if (_excludePatterns is EqualUnmodifiableListView) return _excludePatterns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_excludePatterns);
  }

  final List<String> _includeExtensions;
  @override
  @JsonKey(name: 'includeExtensions')
  List<String> get includeExtensions {
    if (_includeExtensions is EqualUnmodifiableListView)
      return _includeExtensions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_includeExtensions);
  }

  @override
  String toString() {
    return 'RagConfig(enabled: $enabled, qdrantUrl: $qdrantUrl, embeddingModel: $embeddingModel, chunkSize: $chunkSize, chunkOverlap: $chunkOverlap, autoIndex: $autoIndex, indexSchedule: $indexSchedule, excludePatterns: $excludePatterns, includeExtensions: $includeExtensions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RagConfigImpl &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.qdrantUrl, qdrantUrl) ||
                other.qdrantUrl == qdrantUrl) &&
            (identical(other.embeddingModel, embeddingModel) ||
                other.embeddingModel == embeddingModel) &&
            (identical(other.chunkSize, chunkSize) ||
                other.chunkSize == chunkSize) &&
            (identical(other.chunkOverlap, chunkOverlap) ||
                other.chunkOverlap == chunkOverlap) &&
            (identical(other.autoIndex, autoIndex) ||
                other.autoIndex == autoIndex) &&
            (identical(other.indexSchedule, indexSchedule) ||
                other.indexSchedule == indexSchedule) &&
            const DeepCollectionEquality().equals(
              other._excludePatterns,
              _excludePatterns,
            ) &&
            const DeepCollectionEquality().equals(
              other._includeExtensions,
              _includeExtensions,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    enabled,
    qdrantUrl,
    embeddingModel,
    chunkSize,
    chunkOverlap,
    autoIndex,
    indexSchedule,
    const DeepCollectionEquality().hash(_excludePatterns),
    const DeepCollectionEquality().hash(_includeExtensions),
  );

  /// Create a copy of RagConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RagConfigImplCopyWith<_$RagConfigImpl> get copyWith =>
      __$$RagConfigImplCopyWithImpl<_$RagConfigImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RagConfigImplToJson(this);
  }
}

abstract class _RagConfig implements RagConfig {
  const factory _RagConfig({
    final bool enabled,
    @JsonKey(name: 'qdrantUrl') final String qdrantUrl,
    @JsonKey(name: 'embeddingModel') final String embeddingModel,
    @JsonKey(name: 'chunkSize') final int chunkSize,
    @JsonKey(name: 'chunkOverlap') final int chunkOverlap,
    @JsonKey(name: 'autoIndex') final bool autoIndex,
    @JsonKey(name: 'indexSchedule') final String indexSchedule,
    @JsonKey(name: 'excludePatterns') final List<String> excludePatterns,
    @JsonKey(name: 'includeExtensions') final List<String> includeExtensions,
  }) = _$RagConfigImpl;

  factory _RagConfig.fromJson(Map<String, dynamic> json) =
      _$RagConfigImpl.fromJson;

  @override
  bool get enabled;
  @override
  @JsonKey(name: 'qdrantUrl')
  String get qdrantUrl;
  @override
  @JsonKey(name: 'embeddingModel')
  String get embeddingModel;
  @override
  @JsonKey(name: 'chunkSize')
  int get chunkSize;
  @override
  @JsonKey(name: 'chunkOverlap')
  int get chunkOverlap;
  @override
  @JsonKey(name: 'autoIndex')
  bool get autoIndex;
  @override
  @JsonKey(name: 'indexSchedule')
  String get indexSchedule;
  @override
  @JsonKey(name: 'excludePatterns')
  List<String> get excludePatterns;
  @override
  @JsonKey(name: 'includeExtensions')
  List<String> get includeExtensions;

  /// Create a copy of RagConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RagConfigImplCopyWith<_$RagConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RagState _$RagStateFromJson(Map<String, dynamic> json) {
  return _RagState.fromJson(json);
}

/// @nodoc
mixin _$RagState {
  RagStatus get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'config')
  RagConfig? get config => throw _privateConstructorUsedError;
  @JsonKey(name: 'collections')
  List<CollectionStats> get collections => throw _privateConstructorUsedError;
  @JsonKey(name: 'lastError')
  String? get lastError => throw _privateConstructorUsedError;
  @JsonKey(name: 'indexProgress')
  double? get indexProgress => throw _privateConstructorUsedError;
  @JsonKey(name: 'currentIndexingRepo')
  String? get currentIndexingRepo => throw _privateConstructorUsedError;

  /// Serializes this RagState to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RagState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RagStateCopyWith<RagState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RagStateCopyWith<$Res> {
  factory $RagStateCopyWith(RagState value, $Res Function(RagState) then) =
      _$RagStateCopyWithImpl<$Res, RagState>;
  @useResult
  $Res call({
    RagStatus status,
    @JsonKey(name: 'config') RagConfig? config,
    @JsonKey(name: 'collections') List<CollectionStats> collections,
    @JsonKey(name: 'lastError') String? lastError,
    @JsonKey(name: 'indexProgress') double? indexProgress,
    @JsonKey(name: 'currentIndexingRepo') String? currentIndexingRepo,
  });

  $RagConfigCopyWith<$Res>? get config;
}

/// @nodoc
class _$RagStateCopyWithImpl<$Res, $Val extends RagState>
    implements $RagStateCopyWith<$Res> {
  _$RagStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RagState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? config = freezed,
    Object? collections = null,
    Object? lastError = freezed,
    Object? indexProgress = freezed,
    Object? currentIndexingRepo = freezed,
  }) {
    return _then(
      _value.copyWith(
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as RagStatus,
            config: freezed == config
                ? _value.config
                : config // ignore: cast_nullable_to_non_nullable
                      as RagConfig?,
            collections: null == collections
                ? _value.collections
                : collections // ignore: cast_nullable_to_non_nullable
                      as List<CollectionStats>,
            lastError: freezed == lastError
                ? _value.lastError
                : lastError // ignore: cast_nullable_to_non_nullable
                      as String?,
            indexProgress: freezed == indexProgress
                ? _value.indexProgress
                : indexProgress // ignore: cast_nullable_to_non_nullable
                      as double?,
            currentIndexingRepo: freezed == currentIndexingRepo
                ? _value.currentIndexingRepo
                : currentIndexingRepo // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of RagState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RagConfigCopyWith<$Res>? get config {
    if (_value.config == null) {
      return null;
    }

    return $RagConfigCopyWith<$Res>(_value.config!, (value) {
      return _then(_value.copyWith(config: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RagStateImplCopyWith<$Res>
    implements $RagStateCopyWith<$Res> {
  factory _$$RagStateImplCopyWith(
    _$RagStateImpl value,
    $Res Function(_$RagStateImpl) then,
  ) = __$$RagStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RagStatus status,
    @JsonKey(name: 'config') RagConfig? config,
    @JsonKey(name: 'collections') List<CollectionStats> collections,
    @JsonKey(name: 'lastError') String? lastError,
    @JsonKey(name: 'indexProgress') double? indexProgress,
    @JsonKey(name: 'currentIndexingRepo') String? currentIndexingRepo,
  });

  @override
  $RagConfigCopyWith<$Res>? get config;
}

/// @nodoc
class __$$RagStateImplCopyWithImpl<$Res>
    extends _$RagStateCopyWithImpl<$Res, _$RagStateImpl>
    implements _$$RagStateImplCopyWith<$Res> {
  __$$RagStateImplCopyWithImpl(
    _$RagStateImpl _value,
    $Res Function(_$RagStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RagState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? config = freezed,
    Object? collections = null,
    Object? lastError = freezed,
    Object? indexProgress = freezed,
    Object? currentIndexingRepo = freezed,
  }) {
    return _then(
      _$RagStateImpl(
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as RagStatus,
        config: freezed == config
            ? _value.config
            : config // ignore: cast_nullable_to_non_nullable
                  as RagConfig?,
        collections: null == collections
            ? _value._collections
            : collections // ignore: cast_nullable_to_non_nullable
                  as List<CollectionStats>,
        lastError: freezed == lastError
            ? _value.lastError
            : lastError // ignore: cast_nullable_to_non_nullable
                  as String?,
        indexProgress: freezed == indexProgress
            ? _value.indexProgress
            : indexProgress // ignore: cast_nullable_to_non_nullable
                  as double?,
        currentIndexingRepo: freezed == currentIndexingRepo
            ? _value.currentIndexingRepo
            : currentIndexingRepo // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RagStateImpl implements _RagState {
  const _$RagStateImpl({
    this.status = RagStatus.disconnected,
    @JsonKey(name: 'config') this.config,
    @JsonKey(name: 'collections')
    final List<CollectionStats> collections = const [],
    @JsonKey(name: 'lastError') this.lastError,
    @JsonKey(name: 'indexProgress') this.indexProgress,
    @JsonKey(name: 'currentIndexingRepo') this.currentIndexingRepo,
  }) : _collections = collections;

  factory _$RagStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$RagStateImplFromJson(json);

  @override
  @JsonKey()
  final RagStatus status;
  @override
  @JsonKey(name: 'config')
  final RagConfig? config;
  final List<CollectionStats> _collections;
  @override
  @JsonKey(name: 'collections')
  List<CollectionStats> get collections {
    if (_collections is EqualUnmodifiableListView) return _collections;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_collections);
  }

  @override
  @JsonKey(name: 'lastError')
  final String? lastError;
  @override
  @JsonKey(name: 'indexProgress')
  final double? indexProgress;
  @override
  @JsonKey(name: 'currentIndexingRepo')
  final String? currentIndexingRepo;

  @override
  String toString() {
    return 'RagState(status: $status, config: $config, collections: $collections, lastError: $lastError, indexProgress: $indexProgress, currentIndexingRepo: $currentIndexingRepo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RagStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.config, config) || other.config == config) &&
            const DeepCollectionEquality().equals(
              other._collections,
              _collections,
            ) &&
            (identical(other.lastError, lastError) ||
                other.lastError == lastError) &&
            (identical(other.indexProgress, indexProgress) ||
                other.indexProgress == indexProgress) &&
            (identical(other.currentIndexingRepo, currentIndexingRepo) ||
                other.currentIndexingRepo == currentIndexingRepo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    status,
    config,
    const DeepCollectionEquality().hash(_collections),
    lastError,
    indexProgress,
    currentIndexingRepo,
  );

  /// Create a copy of RagState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RagStateImplCopyWith<_$RagStateImpl> get copyWith =>
      __$$RagStateImplCopyWithImpl<_$RagStateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RagStateImplToJson(this);
  }
}

abstract class _RagState implements RagState {
  const factory _RagState({
    final RagStatus status,
    @JsonKey(name: 'config') final RagConfig? config,
    @JsonKey(name: 'collections') final List<CollectionStats> collections,
    @JsonKey(name: 'lastError') final String? lastError,
    @JsonKey(name: 'indexProgress') final double? indexProgress,
    @JsonKey(name: 'currentIndexingRepo') final String? currentIndexingRepo,
  }) = _$RagStateImpl;

  factory _RagState.fromJson(Map<String, dynamic> json) =
      _$RagStateImpl.fromJson;

  @override
  RagStatus get status;
  @override
  @JsonKey(name: 'config')
  RagConfig? get config;
  @override
  @JsonKey(name: 'collections')
  List<CollectionStats> get collections;
  @override
  @JsonKey(name: 'lastError')
  String? get lastError;
  @override
  @JsonKey(name: 'indexProgress')
  double? get indexProgress;
  @override
  @JsonKey(name: 'currentIndexingRepo')
  String? get currentIndexingRepo;

  /// Create a copy of RagState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RagStateImplCopyWith<_$RagStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SchedulerRunResult _$SchedulerRunResultFromJson(Map<String, dynamic> json) {
  return _SchedulerRunResult.fromJson(json);
}

/// @nodoc
mixin _$SchedulerRunResult {
  String get repo => throw _privateConstructorUsedError;
  @JsonKey(name: 'totalFiles')
  int get totalFiles => throw _privateConstructorUsedError;
  @JsonKey(name: 'processedFiles')
  int get processedFiles => throw _privateConstructorUsedError;
  @JsonKey(name: 'skippedFiles')
  int get skippedFiles => throw _privateConstructorUsedError;
  @JsonKey(name: 'durationMs')
  int get durationMs => throw _privateConstructorUsedError;

  /// Serializes this SchedulerRunResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SchedulerRunResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SchedulerRunResultCopyWith<SchedulerRunResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SchedulerRunResultCopyWith<$Res> {
  factory $SchedulerRunResultCopyWith(
    SchedulerRunResult value,
    $Res Function(SchedulerRunResult) then,
  ) = _$SchedulerRunResultCopyWithImpl<$Res, SchedulerRunResult>;
  @useResult
  $Res call({
    String repo,
    @JsonKey(name: 'totalFiles') int totalFiles,
    @JsonKey(name: 'processedFiles') int processedFiles,
    @JsonKey(name: 'skippedFiles') int skippedFiles,
    @JsonKey(name: 'durationMs') int durationMs,
  });
}

/// @nodoc
class _$SchedulerRunResultCopyWithImpl<$Res, $Val extends SchedulerRunResult>
    implements $SchedulerRunResultCopyWith<$Res> {
  _$SchedulerRunResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SchedulerRunResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? repo = null,
    Object? totalFiles = null,
    Object? processedFiles = null,
    Object? skippedFiles = null,
    Object? durationMs = null,
  }) {
    return _then(
      _value.copyWith(
            repo: null == repo
                ? _value.repo
                : repo // ignore: cast_nullable_to_non_nullable
                      as String,
            totalFiles: null == totalFiles
                ? _value.totalFiles
                : totalFiles // ignore: cast_nullable_to_non_nullable
                      as int,
            processedFiles: null == processedFiles
                ? _value.processedFiles
                : processedFiles // ignore: cast_nullable_to_non_nullable
                      as int,
            skippedFiles: null == skippedFiles
                ? _value.skippedFiles
                : skippedFiles // ignore: cast_nullable_to_non_nullable
                      as int,
            durationMs: null == durationMs
                ? _value.durationMs
                : durationMs // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SchedulerRunResultImplCopyWith<$Res>
    implements $SchedulerRunResultCopyWith<$Res> {
  factory _$$SchedulerRunResultImplCopyWith(
    _$SchedulerRunResultImpl value,
    $Res Function(_$SchedulerRunResultImpl) then,
  ) = __$$SchedulerRunResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String repo,
    @JsonKey(name: 'totalFiles') int totalFiles,
    @JsonKey(name: 'processedFiles') int processedFiles,
    @JsonKey(name: 'skippedFiles') int skippedFiles,
    @JsonKey(name: 'durationMs') int durationMs,
  });
}

/// @nodoc
class __$$SchedulerRunResultImplCopyWithImpl<$Res>
    extends _$SchedulerRunResultCopyWithImpl<$Res, _$SchedulerRunResultImpl>
    implements _$$SchedulerRunResultImplCopyWith<$Res> {
  __$$SchedulerRunResultImplCopyWithImpl(
    _$SchedulerRunResultImpl _value,
    $Res Function(_$SchedulerRunResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SchedulerRunResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? repo = null,
    Object? totalFiles = null,
    Object? processedFiles = null,
    Object? skippedFiles = null,
    Object? durationMs = null,
  }) {
    return _then(
      _$SchedulerRunResultImpl(
        repo: null == repo
            ? _value.repo
            : repo // ignore: cast_nullable_to_non_nullable
                  as String,
        totalFiles: null == totalFiles
            ? _value.totalFiles
            : totalFiles // ignore: cast_nullable_to_non_nullable
                  as int,
        processedFiles: null == processedFiles
            ? _value.processedFiles
            : processedFiles // ignore: cast_nullable_to_non_nullable
                  as int,
        skippedFiles: null == skippedFiles
            ? _value.skippedFiles
            : skippedFiles // ignore: cast_nullable_to_non_nullable
                  as int,
        durationMs: null == durationMs
            ? _value.durationMs
            : durationMs // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SchedulerRunResultImpl implements _SchedulerRunResult {
  const _$SchedulerRunResultImpl({
    required this.repo,
    @JsonKey(name: 'totalFiles') this.totalFiles = 0,
    @JsonKey(name: 'processedFiles') this.processedFiles = 0,
    @JsonKey(name: 'skippedFiles') this.skippedFiles = 0,
    @JsonKey(name: 'durationMs') this.durationMs = 0,
  });

  factory _$SchedulerRunResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$SchedulerRunResultImplFromJson(json);

  @override
  final String repo;
  @override
  @JsonKey(name: 'totalFiles')
  final int totalFiles;
  @override
  @JsonKey(name: 'processedFiles')
  final int processedFiles;
  @override
  @JsonKey(name: 'skippedFiles')
  final int skippedFiles;
  @override
  @JsonKey(name: 'durationMs')
  final int durationMs;

  @override
  String toString() {
    return 'SchedulerRunResult(repo: $repo, totalFiles: $totalFiles, processedFiles: $processedFiles, skippedFiles: $skippedFiles, durationMs: $durationMs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SchedulerRunResultImpl &&
            (identical(other.repo, repo) || other.repo == repo) &&
            (identical(other.totalFiles, totalFiles) ||
                other.totalFiles == totalFiles) &&
            (identical(other.processedFiles, processedFiles) ||
                other.processedFiles == processedFiles) &&
            (identical(other.skippedFiles, skippedFiles) ||
                other.skippedFiles == skippedFiles) &&
            (identical(other.durationMs, durationMs) ||
                other.durationMs == durationMs));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    repo,
    totalFiles,
    processedFiles,
    skippedFiles,
    durationMs,
  );

  /// Create a copy of SchedulerRunResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SchedulerRunResultImplCopyWith<_$SchedulerRunResultImpl> get copyWith =>
      __$$SchedulerRunResultImplCopyWithImpl<_$SchedulerRunResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SchedulerRunResultImplToJson(this);
  }
}

abstract class _SchedulerRunResult implements SchedulerRunResult {
  const factory _SchedulerRunResult({
    required final String repo,
    @JsonKey(name: 'totalFiles') final int totalFiles,
    @JsonKey(name: 'processedFiles') final int processedFiles,
    @JsonKey(name: 'skippedFiles') final int skippedFiles,
    @JsonKey(name: 'durationMs') final int durationMs,
  }) = _$SchedulerRunResultImpl;

  factory _SchedulerRunResult.fromJson(Map<String, dynamic> json) =
      _$SchedulerRunResultImpl.fromJson;

  @override
  String get repo;
  @override
  @JsonKey(name: 'totalFiles')
  int get totalFiles;
  @override
  @JsonKey(name: 'processedFiles')
  int get processedFiles;
  @override
  @JsonKey(name: 'skippedFiles')
  int get skippedFiles;
  @override
  @JsonKey(name: 'durationMs')
  int get durationMs;

  /// Create a copy of SchedulerRunResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SchedulerRunResultImplCopyWith<_$SchedulerRunResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SchedulerStatus _$SchedulerStatusFromJson(Map<String, dynamic> json) {
  return _SchedulerStatus.fromJson(json);
}

/// @nodoc
mixin _$SchedulerStatus {
  bool get enabled => throw _privateConstructorUsedError;
  bool get running => throw _privateConstructorUsedError;
  @JsonKey(name: 'lastRun')
  String? get lastRun => throw _privateConstructorUsedError;
  @JsonKey(name: 'nextRun')
  String? get nextRun => throw _privateConstructorUsedError;
  @JsonKey(name: 'lastResults')
  List<SchedulerRunResult> get lastResults =>
      throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;

  /// Serializes this SchedulerStatus to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SchedulerStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SchedulerStatusCopyWith<SchedulerStatus> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SchedulerStatusCopyWith<$Res> {
  factory $SchedulerStatusCopyWith(
    SchedulerStatus value,
    $Res Function(SchedulerStatus) then,
  ) = _$SchedulerStatusCopyWithImpl<$Res, SchedulerStatus>;
  @useResult
  $Res call({
    bool enabled,
    bool running,
    @JsonKey(name: 'lastRun') String? lastRun,
    @JsonKey(name: 'nextRun') String? nextRun,
    @JsonKey(name: 'lastResults') List<SchedulerRunResult> lastResults,
    String? message,
  });
}

/// @nodoc
class _$SchedulerStatusCopyWithImpl<$Res, $Val extends SchedulerStatus>
    implements $SchedulerStatusCopyWith<$Res> {
  _$SchedulerStatusCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SchedulerStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enabled = null,
    Object? running = null,
    Object? lastRun = freezed,
    Object? nextRun = freezed,
    Object? lastResults = null,
    Object? message = freezed,
  }) {
    return _then(
      _value.copyWith(
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            running: null == running
                ? _value.running
                : running // ignore: cast_nullable_to_non_nullable
                      as bool,
            lastRun: freezed == lastRun
                ? _value.lastRun
                : lastRun // ignore: cast_nullable_to_non_nullable
                      as String?,
            nextRun: freezed == nextRun
                ? _value.nextRun
                : nextRun // ignore: cast_nullable_to_non_nullable
                      as String?,
            lastResults: null == lastResults
                ? _value.lastResults
                : lastResults // ignore: cast_nullable_to_non_nullable
                      as List<SchedulerRunResult>,
            message: freezed == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SchedulerStatusImplCopyWith<$Res>
    implements $SchedulerStatusCopyWith<$Res> {
  factory _$$SchedulerStatusImplCopyWith(
    _$SchedulerStatusImpl value,
    $Res Function(_$SchedulerStatusImpl) then,
  ) = __$$SchedulerStatusImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool enabled,
    bool running,
    @JsonKey(name: 'lastRun') String? lastRun,
    @JsonKey(name: 'nextRun') String? nextRun,
    @JsonKey(name: 'lastResults') List<SchedulerRunResult> lastResults,
    String? message,
  });
}

/// @nodoc
class __$$SchedulerStatusImplCopyWithImpl<$Res>
    extends _$SchedulerStatusCopyWithImpl<$Res, _$SchedulerStatusImpl>
    implements _$$SchedulerStatusImplCopyWith<$Res> {
  __$$SchedulerStatusImplCopyWithImpl(
    _$SchedulerStatusImpl _value,
    $Res Function(_$SchedulerStatusImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SchedulerStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enabled = null,
    Object? running = null,
    Object? lastRun = freezed,
    Object? nextRun = freezed,
    Object? lastResults = null,
    Object? message = freezed,
  }) {
    return _then(
      _$SchedulerStatusImpl(
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        running: null == running
            ? _value.running
            : running // ignore: cast_nullable_to_non_nullable
                  as bool,
        lastRun: freezed == lastRun
            ? _value.lastRun
            : lastRun // ignore: cast_nullable_to_non_nullable
                  as String?,
        nextRun: freezed == nextRun
            ? _value.nextRun
            : nextRun // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastResults: null == lastResults
            ? _value._lastResults
            : lastResults // ignore: cast_nullable_to_non_nullable
                  as List<SchedulerRunResult>,
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SchedulerStatusImpl implements _SchedulerStatus {
  const _$SchedulerStatusImpl({
    this.enabled = false,
    this.running = false,
    @JsonKey(name: 'lastRun') this.lastRun,
    @JsonKey(name: 'nextRun') this.nextRun,
    @JsonKey(name: 'lastResults')
    final List<SchedulerRunResult> lastResults = const [],
    this.message,
  }) : _lastResults = lastResults;

  factory _$SchedulerStatusImpl.fromJson(Map<String, dynamic> json) =>
      _$$SchedulerStatusImplFromJson(json);

  @override
  @JsonKey()
  final bool enabled;
  @override
  @JsonKey()
  final bool running;
  @override
  @JsonKey(name: 'lastRun')
  final String? lastRun;
  @override
  @JsonKey(name: 'nextRun')
  final String? nextRun;
  final List<SchedulerRunResult> _lastResults;
  @override
  @JsonKey(name: 'lastResults')
  List<SchedulerRunResult> get lastResults {
    if (_lastResults is EqualUnmodifiableListView) return _lastResults;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lastResults);
  }

  @override
  final String? message;

  @override
  String toString() {
    return 'SchedulerStatus(enabled: $enabled, running: $running, lastRun: $lastRun, nextRun: $nextRun, lastResults: $lastResults, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SchedulerStatusImpl &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.running, running) || other.running == running) &&
            (identical(other.lastRun, lastRun) || other.lastRun == lastRun) &&
            (identical(other.nextRun, nextRun) || other.nextRun == nextRun) &&
            const DeepCollectionEquality().equals(
              other._lastResults,
              _lastResults,
            ) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    enabled,
    running,
    lastRun,
    nextRun,
    const DeepCollectionEquality().hash(_lastResults),
    message,
  );

  /// Create a copy of SchedulerStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SchedulerStatusImplCopyWith<_$SchedulerStatusImpl> get copyWith =>
      __$$SchedulerStatusImplCopyWithImpl<_$SchedulerStatusImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SchedulerStatusImplToJson(this);
  }
}

abstract class _SchedulerStatus implements SchedulerStatus {
  const factory _SchedulerStatus({
    final bool enabled,
    final bool running,
    @JsonKey(name: 'lastRun') final String? lastRun,
    @JsonKey(name: 'nextRun') final String? nextRun,
    @JsonKey(name: 'lastResults') final List<SchedulerRunResult> lastResults,
    final String? message,
  }) = _$SchedulerStatusImpl;

  factory _SchedulerStatus.fromJson(Map<String, dynamic> json) =
      _$SchedulerStatusImpl.fromJson;

  @override
  bool get enabled;
  @override
  bool get running;
  @override
  @JsonKey(name: 'lastRun')
  String? get lastRun;
  @override
  @JsonKey(name: 'nextRun')
  String? get nextRun;
  @override
  @JsonKey(name: 'lastResults')
  List<SchedulerRunResult> get lastResults;
  @override
  String? get message;

  /// Create a copy of SchedulerStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SchedulerStatusImplCopyWith<_$SchedulerStatusImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
