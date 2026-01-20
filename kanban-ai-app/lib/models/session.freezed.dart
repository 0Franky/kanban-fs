// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SessionEvent _$SessionEventFromJson(Map<String, dynamic> json) {
  return _SessionEvent.fromJson(json);
}

/// @nodoc
mixin _$SessionEvent {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'timestamp')
  String get timestamp => throw _privateConstructorUsedError;
  @JsonKey(name: 'type')
  SessionEventType get type => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'offsetSeconds')
  int get offsetSeconds => throw _privateConstructorUsedError;
  String? get file => throw _privateConstructorUsedError;
  String? get diff => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;

  /// Serializes this SessionEvent to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SessionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SessionEventCopyWith<SessionEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SessionEventCopyWith<$Res> {
  factory $SessionEventCopyWith(
    SessionEvent value,
    $Res Function(SessionEvent) then,
  ) = _$SessionEventCopyWithImpl<$Res, SessionEvent>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'timestamp') String timestamp,
    @JsonKey(name: 'type') SessionEventType type,
    String description,
    @JsonKey(name: 'offsetSeconds') int offsetSeconds,
    String? file,
    String? diff,
    Map<String, dynamic>? metadata,
  });
}

/// @nodoc
class _$SessionEventCopyWithImpl<$Res, $Val extends SessionEvent>
    implements $SessionEventCopyWith<$Res> {
  _$SessionEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SessionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? type = null,
    Object? description = null,
    Object? offsetSeconds = null,
    Object? file = freezed,
    Object? diff = freezed,
    Object? metadata = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            timestamp: null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as SessionEventType,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            offsetSeconds: null == offsetSeconds
                ? _value.offsetSeconds
                : offsetSeconds // ignore: cast_nullable_to_non_nullable
                      as int,
            file: freezed == file
                ? _value.file
                : file // ignore: cast_nullable_to_non_nullable
                      as String?,
            diff: freezed == diff
                ? _value.diff
                : diff // ignore: cast_nullable_to_non_nullable
                      as String?,
            metadata: freezed == metadata
                ? _value.metadata
                : metadata // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SessionEventImplCopyWith<$Res>
    implements $SessionEventCopyWith<$Res> {
  factory _$$SessionEventImplCopyWith(
    _$SessionEventImpl value,
    $Res Function(_$SessionEventImpl) then,
  ) = __$$SessionEventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'timestamp') String timestamp,
    @JsonKey(name: 'type') SessionEventType type,
    String description,
    @JsonKey(name: 'offsetSeconds') int offsetSeconds,
    String? file,
    String? diff,
    Map<String, dynamic>? metadata,
  });
}

/// @nodoc
class __$$SessionEventImplCopyWithImpl<$Res>
    extends _$SessionEventCopyWithImpl<$Res, _$SessionEventImpl>
    implements _$$SessionEventImplCopyWith<$Res> {
  __$$SessionEventImplCopyWithImpl(
    _$SessionEventImpl _value,
    $Res Function(_$SessionEventImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SessionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? type = null,
    Object? description = null,
    Object? offsetSeconds = null,
    Object? file = freezed,
    Object? diff = freezed,
    Object? metadata = freezed,
  }) {
    return _then(
      _$SessionEventImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        timestamp: null == timestamp
            ? _value.timestamp
            : timestamp // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as SessionEventType,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        offsetSeconds: null == offsetSeconds
            ? _value.offsetSeconds
            : offsetSeconds // ignore: cast_nullable_to_non_nullable
                  as int,
        file: freezed == file
            ? _value.file
            : file // ignore: cast_nullable_to_non_nullable
                  as String?,
        diff: freezed == diff
            ? _value.diff
            : diff // ignore: cast_nullable_to_non_nullable
                  as String?,
        metadata: freezed == metadata
            ? _value._metadata
            : metadata // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SessionEventImpl implements _SessionEvent {
  const _$SessionEventImpl({
    required this.id,
    @JsonKey(name: 'timestamp') required this.timestamp,
    @JsonKey(name: 'type') required this.type,
    required this.description,
    @JsonKey(name: 'offsetSeconds') this.offsetSeconds = 0,
    this.file,
    this.diff,
    final Map<String, dynamic>? metadata,
  }) : _metadata = metadata;

  factory _$SessionEventImpl.fromJson(Map<String, dynamic> json) =>
      _$$SessionEventImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'timestamp')
  final String timestamp;
  @override
  @JsonKey(name: 'type')
  final SessionEventType type;
  @override
  final String description;
  @override
  @JsonKey(name: 'offsetSeconds')
  final int offsetSeconds;
  @override
  final String? file;
  @override
  final String? diff;
  final Map<String, dynamic>? _metadata;
  @override
  Map<String, dynamic>? get metadata {
    final value = _metadata;
    if (value == null) return null;
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'SessionEvent(id: $id, timestamp: $timestamp, type: $type, description: $description, offsetSeconds: $offsetSeconds, file: $file, diff: $diff, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SessionEventImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.offsetSeconds, offsetSeconds) ||
                other.offsetSeconds == offsetSeconds) &&
            (identical(other.file, file) || other.file == file) &&
            (identical(other.diff, diff) || other.diff == diff) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    timestamp,
    type,
    description,
    offsetSeconds,
    file,
    diff,
    const DeepCollectionEquality().hash(_metadata),
  );

  /// Create a copy of SessionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SessionEventImplCopyWith<_$SessionEventImpl> get copyWith =>
      __$$SessionEventImplCopyWithImpl<_$SessionEventImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SessionEventImplToJson(this);
  }
}

abstract class _SessionEvent implements SessionEvent {
  const factory _SessionEvent({
    required final String id,
    @JsonKey(name: 'timestamp') required final String timestamp,
    @JsonKey(name: 'type') required final SessionEventType type,
    required final String description,
    @JsonKey(name: 'offsetSeconds') final int offsetSeconds,
    final String? file,
    final String? diff,
    final Map<String, dynamic>? metadata,
  }) = _$SessionEventImpl;

  factory _SessionEvent.fromJson(Map<String, dynamic> json) =
      _$SessionEventImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'timestamp')
  String get timestamp;
  @override
  @JsonKey(name: 'type')
  SessionEventType get type;
  @override
  String get description;
  @override
  @JsonKey(name: 'offsetSeconds')
  int get offsetSeconds;
  @override
  String? get file;
  @override
  String? get diff;
  @override
  Map<String, dynamic>? get metadata;

  /// Create a copy of SessionEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SessionEventImplCopyWith<_$SessionEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SessionTestResults _$SessionTestResultsFromJson(Map<String, dynamic> json) {
  return _SessionTestResults.fromJson(json);
}

/// @nodoc
mixin _$SessionTestResults {
  int get passed => throw _privateConstructorUsedError;
  int get failed => throw _privateConstructorUsedError;
  int get skipped => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  @JsonKey(name: 'durationMs')
  int? get durationMs => throw _privateConstructorUsedError;
  @JsonKey(name: 'failedTests')
  List<String> get failedTests => throw _privateConstructorUsedError;

  /// Serializes this SessionTestResults to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SessionTestResults
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SessionTestResultsCopyWith<SessionTestResults> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SessionTestResultsCopyWith<$Res> {
  factory $SessionTestResultsCopyWith(
    SessionTestResults value,
    $Res Function(SessionTestResults) then,
  ) = _$SessionTestResultsCopyWithImpl<$Res, SessionTestResults>;
  @useResult
  $Res call({
    int passed,
    int failed,
    int skipped,
    int total,
    @JsonKey(name: 'durationMs') int? durationMs,
    @JsonKey(name: 'failedTests') List<String> failedTests,
  });
}

/// @nodoc
class _$SessionTestResultsCopyWithImpl<$Res, $Val extends SessionTestResults>
    implements $SessionTestResultsCopyWith<$Res> {
  _$SessionTestResultsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SessionTestResults
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? passed = null,
    Object? failed = null,
    Object? skipped = null,
    Object? total = null,
    Object? durationMs = freezed,
    Object? failedTests = null,
  }) {
    return _then(
      _value.copyWith(
            passed: null == passed
                ? _value.passed
                : passed // ignore: cast_nullable_to_non_nullable
                      as int,
            failed: null == failed
                ? _value.failed
                : failed // ignore: cast_nullable_to_non_nullable
                      as int,
            skipped: null == skipped
                ? _value.skipped
                : skipped // ignore: cast_nullable_to_non_nullable
                      as int,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
            durationMs: freezed == durationMs
                ? _value.durationMs
                : durationMs // ignore: cast_nullable_to_non_nullable
                      as int?,
            failedTests: null == failedTests
                ? _value.failedTests
                : failedTests // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SessionTestResultsImplCopyWith<$Res>
    implements $SessionTestResultsCopyWith<$Res> {
  factory _$$SessionTestResultsImplCopyWith(
    _$SessionTestResultsImpl value,
    $Res Function(_$SessionTestResultsImpl) then,
  ) = __$$SessionTestResultsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int passed,
    int failed,
    int skipped,
    int total,
    @JsonKey(name: 'durationMs') int? durationMs,
    @JsonKey(name: 'failedTests') List<String> failedTests,
  });
}

/// @nodoc
class __$$SessionTestResultsImplCopyWithImpl<$Res>
    extends _$SessionTestResultsCopyWithImpl<$Res, _$SessionTestResultsImpl>
    implements _$$SessionTestResultsImplCopyWith<$Res> {
  __$$SessionTestResultsImplCopyWithImpl(
    _$SessionTestResultsImpl _value,
    $Res Function(_$SessionTestResultsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SessionTestResults
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? passed = null,
    Object? failed = null,
    Object? skipped = null,
    Object? total = null,
    Object? durationMs = freezed,
    Object? failedTests = null,
  }) {
    return _then(
      _$SessionTestResultsImpl(
        passed: null == passed
            ? _value.passed
            : passed // ignore: cast_nullable_to_non_nullable
                  as int,
        failed: null == failed
            ? _value.failed
            : failed // ignore: cast_nullable_to_non_nullable
                  as int,
        skipped: null == skipped
            ? _value.skipped
            : skipped // ignore: cast_nullable_to_non_nullable
                  as int,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
        durationMs: freezed == durationMs
            ? _value.durationMs
            : durationMs // ignore: cast_nullable_to_non_nullable
                  as int?,
        failedTests: null == failedTests
            ? _value._failedTests
            : failedTests // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SessionTestResultsImpl implements _SessionTestResults {
  const _$SessionTestResultsImpl({
    this.passed = 0,
    this.failed = 0,
    this.skipped = 0,
    this.total = 0,
    @JsonKey(name: 'durationMs') this.durationMs,
    @JsonKey(name: 'failedTests') final List<String> failedTests = const [],
  }) : _failedTests = failedTests;

  factory _$SessionTestResultsImpl.fromJson(Map<String, dynamic> json) =>
      _$$SessionTestResultsImplFromJson(json);

  @override
  @JsonKey()
  final int passed;
  @override
  @JsonKey()
  final int failed;
  @override
  @JsonKey()
  final int skipped;
  @override
  @JsonKey()
  final int total;
  @override
  @JsonKey(name: 'durationMs')
  final int? durationMs;
  final List<String> _failedTests;
  @override
  @JsonKey(name: 'failedTests')
  List<String> get failedTests {
    if (_failedTests is EqualUnmodifiableListView) return _failedTests;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_failedTests);
  }

  @override
  String toString() {
    return 'SessionTestResults(passed: $passed, failed: $failed, skipped: $skipped, total: $total, durationMs: $durationMs, failedTests: $failedTests)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SessionTestResultsImpl &&
            (identical(other.passed, passed) || other.passed == passed) &&
            (identical(other.failed, failed) || other.failed == failed) &&
            (identical(other.skipped, skipped) || other.skipped == skipped) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.durationMs, durationMs) ||
                other.durationMs == durationMs) &&
            const DeepCollectionEquality().equals(
              other._failedTests,
              _failedTests,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    passed,
    failed,
    skipped,
    total,
    durationMs,
    const DeepCollectionEquality().hash(_failedTests),
  );

  /// Create a copy of SessionTestResults
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SessionTestResultsImplCopyWith<_$SessionTestResultsImpl> get copyWith =>
      __$$SessionTestResultsImplCopyWithImpl<_$SessionTestResultsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SessionTestResultsImplToJson(this);
  }
}

abstract class _SessionTestResults implements SessionTestResults {
  const factory _SessionTestResults({
    final int passed,
    final int failed,
    final int skipped,
    final int total,
    @JsonKey(name: 'durationMs') final int? durationMs,
    @JsonKey(name: 'failedTests') final List<String> failedTests,
  }) = _$SessionTestResultsImpl;

  factory _SessionTestResults.fromJson(Map<String, dynamic> json) =
      _$SessionTestResultsImpl.fromJson;

  @override
  int get passed;
  @override
  int get failed;
  @override
  int get skipped;
  @override
  int get total;
  @override
  @JsonKey(name: 'durationMs')
  int? get durationMs;
  @override
  @JsonKey(name: 'failedTests')
  List<String> get failedTests;

  /// Create a copy of SessionTestResults
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SessionTestResultsImplCopyWith<_$SessionTestResultsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SessionFileChange _$SessionFileChangeFromJson(Map<String, dynamic> json) {
  return _SessionFileChange.fromJson(json);
}

/// @nodoc
mixin _$SessionFileChange {
  String get path => throw _privateConstructorUsedError;
  String get action =>
      throw _privateConstructorUsedError; // 'created', 'modified', 'deleted'
  @JsonKey(name: 'linesAdded')
  int get linesAdded => throw _privateConstructorUsedError;
  @JsonKey(name: 'linesRemoved')
  int get linesRemoved => throw _privateConstructorUsedError;
  String? get diff => throw _privateConstructorUsedError;
  String? get before => throw _privateConstructorUsedError;
  String? get after => throw _privateConstructorUsedError;

  /// Serializes this SessionFileChange to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SessionFileChange
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SessionFileChangeCopyWith<SessionFileChange> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SessionFileChangeCopyWith<$Res> {
  factory $SessionFileChangeCopyWith(
    SessionFileChange value,
    $Res Function(SessionFileChange) then,
  ) = _$SessionFileChangeCopyWithImpl<$Res, SessionFileChange>;
  @useResult
  $Res call({
    String path,
    String action,
    @JsonKey(name: 'linesAdded') int linesAdded,
    @JsonKey(name: 'linesRemoved') int linesRemoved,
    String? diff,
    String? before,
    String? after,
  });
}

/// @nodoc
class _$SessionFileChangeCopyWithImpl<$Res, $Val extends SessionFileChange>
    implements $SessionFileChangeCopyWith<$Res> {
  _$SessionFileChangeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SessionFileChange
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? path = null,
    Object? action = null,
    Object? linesAdded = null,
    Object? linesRemoved = null,
    Object? diff = freezed,
    Object? before = freezed,
    Object? after = freezed,
  }) {
    return _then(
      _value.copyWith(
            path: null == path
                ? _value.path
                : path // ignore: cast_nullable_to_non_nullable
                      as String,
            action: null == action
                ? _value.action
                : action // ignore: cast_nullable_to_non_nullable
                      as String,
            linesAdded: null == linesAdded
                ? _value.linesAdded
                : linesAdded // ignore: cast_nullable_to_non_nullable
                      as int,
            linesRemoved: null == linesRemoved
                ? _value.linesRemoved
                : linesRemoved // ignore: cast_nullable_to_non_nullable
                      as int,
            diff: freezed == diff
                ? _value.diff
                : diff // ignore: cast_nullable_to_non_nullable
                      as String?,
            before: freezed == before
                ? _value.before
                : before // ignore: cast_nullable_to_non_nullable
                      as String?,
            after: freezed == after
                ? _value.after
                : after // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SessionFileChangeImplCopyWith<$Res>
    implements $SessionFileChangeCopyWith<$Res> {
  factory _$$SessionFileChangeImplCopyWith(
    _$SessionFileChangeImpl value,
    $Res Function(_$SessionFileChangeImpl) then,
  ) = __$$SessionFileChangeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String path,
    String action,
    @JsonKey(name: 'linesAdded') int linesAdded,
    @JsonKey(name: 'linesRemoved') int linesRemoved,
    String? diff,
    String? before,
    String? after,
  });
}

/// @nodoc
class __$$SessionFileChangeImplCopyWithImpl<$Res>
    extends _$SessionFileChangeCopyWithImpl<$Res, _$SessionFileChangeImpl>
    implements _$$SessionFileChangeImplCopyWith<$Res> {
  __$$SessionFileChangeImplCopyWithImpl(
    _$SessionFileChangeImpl _value,
    $Res Function(_$SessionFileChangeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SessionFileChange
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? path = null,
    Object? action = null,
    Object? linesAdded = null,
    Object? linesRemoved = null,
    Object? diff = freezed,
    Object? before = freezed,
    Object? after = freezed,
  }) {
    return _then(
      _$SessionFileChangeImpl(
        path: null == path
            ? _value.path
            : path // ignore: cast_nullable_to_non_nullable
                  as String,
        action: null == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String,
        linesAdded: null == linesAdded
            ? _value.linesAdded
            : linesAdded // ignore: cast_nullable_to_non_nullable
                  as int,
        linesRemoved: null == linesRemoved
            ? _value.linesRemoved
            : linesRemoved // ignore: cast_nullable_to_non_nullable
                  as int,
        diff: freezed == diff
            ? _value.diff
            : diff // ignore: cast_nullable_to_non_nullable
                  as String?,
        before: freezed == before
            ? _value.before
            : before // ignore: cast_nullable_to_non_nullable
                  as String?,
        after: freezed == after
            ? _value.after
            : after // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SessionFileChangeImpl implements _SessionFileChange {
  const _$SessionFileChangeImpl({
    required this.path,
    required this.action,
    @JsonKey(name: 'linesAdded') this.linesAdded = 0,
    @JsonKey(name: 'linesRemoved') this.linesRemoved = 0,
    this.diff,
    this.before,
    this.after,
  });

  factory _$SessionFileChangeImpl.fromJson(Map<String, dynamic> json) =>
      _$$SessionFileChangeImplFromJson(json);

  @override
  final String path;
  @override
  final String action;
  // 'created', 'modified', 'deleted'
  @override
  @JsonKey(name: 'linesAdded')
  final int linesAdded;
  @override
  @JsonKey(name: 'linesRemoved')
  final int linesRemoved;
  @override
  final String? diff;
  @override
  final String? before;
  @override
  final String? after;

  @override
  String toString() {
    return 'SessionFileChange(path: $path, action: $action, linesAdded: $linesAdded, linesRemoved: $linesRemoved, diff: $diff, before: $before, after: $after)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SessionFileChangeImpl &&
            (identical(other.path, path) || other.path == path) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.linesAdded, linesAdded) ||
                other.linesAdded == linesAdded) &&
            (identical(other.linesRemoved, linesRemoved) ||
                other.linesRemoved == linesRemoved) &&
            (identical(other.diff, diff) || other.diff == diff) &&
            (identical(other.before, before) || other.before == before) &&
            (identical(other.after, after) || other.after == after));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    path,
    action,
    linesAdded,
    linesRemoved,
    diff,
    before,
    after,
  );

  /// Create a copy of SessionFileChange
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SessionFileChangeImplCopyWith<_$SessionFileChangeImpl> get copyWith =>
      __$$SessionFileChangeImplCopyWithImpl<_$SessionFileChangeImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SessionFileChangeImplToJson(this);
  }
}

abstract class _SessionFileChange implements SessionFileChange {
  const factory _SessionFileChange({
    required final String path,
    required final String action,
    @JsonKey(name: 'linesAdded') final int linesAdded,
    @JsonKey(name: 'linesRemoved') final int linesRemoved,
    final String? diff,
    final String? before,
    final String? after,
  }) = _$SessionFileChangeImpl;

  factory _SessionFileChange.fromJson(Map<String, dynamic> json) =
      _$SessionFileChangeImpl.fromJson;

  @override
  String get path;
  @override
  String get action; // 'created', 'modified', 'deleted'
  @override
  @JsonKey(name: 'linesAdded')
  int get linesAdded;
  @override
  @JsonKey(name: 'linesRemoved')
  int get linesRemoved;
  @override
  String? get diff;
  @override
  String? get before;
  @override
  String? get after;

  /// Create a copy of SessionFileChange
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SessionFileChangeImplCopyWith<_$SessionFileChangeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TranscriptMessage _$TranscriptMessageFromJson(Map<String, dynamic> json) {
  return _TranscriptMessage.fromJson(json);
}

/// @nodoc
mixin _$TranscriptMessage {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'timestamp')
  String get timestamp => throw _privateConstructorUsedError;
  String get role =>
      throw _privateConstructorUsedError; // 'user', 'assistant', 'system'
  String get content => throw _privateConstructorUsedError;
  @JsonKey(name: 'toolCalls')
  List<String> get toolCalls => throw _privateConstructorUsedError;

  /// Serializes this TranscriptMessage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TranscriptMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TranscriptMessageCopyWith<TranscriptMessage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TranscriptMessageCopyWith<$Res> {
  factory $TranscriptMessageCopyWith(
    TranscriptMessage value,
    $Res Function(TranscriptMessage) then,
  ) = _$TranscriptMessageCopyWithImpl<$Res, TranscriptMessage>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'timestamp') String timestamp,
    String role,
    String content,
    @JsonKey(name: 'toolCalls') List<String> toolCalls,
  });
}

/// @nodoc
class _$TranscriptMessageCopyWithImpl<$Res, $Val extends TranscriptMessage>
    implements $TranscriptMessageCopyWith<$Res> {
  _$TranscriptMessageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TranscriptMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? role = null,
    Object? content = null,
    Object? toolCalls = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            timestamp: null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                      as String,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String,
            toolCalls: null == toolCalls
                ? _value.toolCalls
                : toolCalls // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TranscriptMessageImplCopyWith<$Res>
    implements $TranscriptMessageCopyWith<$Res> {
  factory _$$TranscriptMessageImplCopyWith(
    _$TranscriptMessageImpl value,
    $Res Function(_$TranscriptMessageImpl) then,
  ) = __$$TranscriptMessageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'timestamp') String timestamp,
    String role,
    String content,
    @JsonKey(name: 'toolCalls') List<String> toolCalls,
  });
}

/// @nodoc
class __$$TranscriptMessageImplCopyWithImpl<$Res>
    extends _$TranscriptMessageCopyWithImpl<$Res, _$TranscriptMessageImpl>
    implements _$$TranscriptMessageImplCopyWith<$Res> {
  __$$TranscriptMessageImplCopyWithImpl(
    _$TranscriptMessageImpl _value,
    $Res Function(_$TranscriptMessageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TranscriptMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? role = null,
    Object? content = null,
    Object? toolCalls = null,
  }) {
    return _then(
      _$TranscriptMessageImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        timestamp: null == timestamp
            ? _value.timestamp
            : timestamp // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        toolCalls: null == toolCalls
            ? _value._toolCalls
            : toolCalls // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TranscriptMessageImpl implements _TranscriptMessage {
  const _$TranscriptMessageImpl({
    required this.id,
    @JsonKey(name: 'timestamp') required this.timestamp,
    required this.role,
    required this.content,
    @JsonKey(name: 'toolCalls') final List<String> toolCalls = const [],
  }) : _toolCalls = toolCalls;

  factory _$TranscriptMessageImpl.fromJson(Map<String, dynamic> json) =>
      _$$TranscriptMessageImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'timestamp')
  final String timestamp;
  @override
  final String role;
  // 'user', 'assistant', 'system'
  @override
  final String content;
  final List<String> _toolCalls;
  @override
  @JsonKey(name: 'toolCalls')
  List<String> get toolCalls {
    if (_toolCalls is EqualUnmodifiableListView) return _toolCalls;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_toolCalls);
  }

  @override
  String toString() {
    return 'TranscriptMessage(id: $id, timestamp: $timestamp, role: $role, content: $content, toolCalls: $toolCalls)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TranscriptMessageImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.content, content) || other.content == content) &&
            const DeepCollectionEquality().equals(
              other._toolCalls,
              _toolCalls,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    timestamp,
    role,
    content,
    const DeepCollectionEquality().hash(_toolCalls),
  );

  /// Create a copy of TranscriptMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TranscriptMessageImplCopyWith<_$TranscriptMessageImpl> get copyWith =>
      __$$TranscriptMessageImplCopyWithImpl<_$TranscriptMessageImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TranscriptMessageImplToJson(this);
  }
}

abstract class _TranscriptMessage implements TranscriptMessage {
  const factory _TranscriptMessage({
    required final String id,
    @JsonKey(name: 'timestamp') required final String timestamp,
    required final String role,
    required final String content,
    @JsonKey(name: 'toolCalls') final List<String> toolCalls,
  }) = _$TranscriptMessageImpl;

  factory _TranscriptMessage.fromJson(Map<String, dynamic> json) =
      _$TranscriptMessageImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'timestamp')
  String get timestamp;
  @override
  String get role; // 'user', 'assistant', 'system'
  @override
  String get content;
  @override
  @JsonKey(name: 'toolCalls')
  List<String> get toolCalls;

  /// Create a copy of TranscriptMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TranscriptMessageImplCopyWith<_$TranscriptMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Session _$SessionFromJson(Map<String, dynamic> json) {
  return _Session.fromJson(json);
}

/// @nodoc
mixin _$Session {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'taskId')
  String get taskId => throw _privateConstructorUsedError;
  @JsonKey(name: 'problemId')
  String? get problemId => throw _privateConstructorUsedError;
  @JsonKey(name: 'issueId')
  String? get issueId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  SessionStatus get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'startedAt')
  String get startedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'completedAt')
  String? get completedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'durationSeconds')
  int? get durationSeconds => throw _privateConstructorUsedError;
  String get agent => throw _privateConstructorUsedError;
  List<SessionEvent> get events => throw _privateConstructorUsedError;
  List<TranscriptMessage> get transcript => throw _privateConstructorUsedError;
  @JsonKey(name: 'fileChanges')
  List<SessionFileChange> get fileChanges => throw _privateConstructorUsedError;
  @JsonKey(name: 'testResults')
  SessionTestResults? get testResults => throw _privateConstructorUsedError;
  @JsonKey(name: 'filesGathered')
  List<String> get filesGathered => throw _privateConstructorUsedError;
  String? get summary => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;

  /// Serializes this Session to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Session
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SessionCopyWith<Session> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SessionCopyWith<$Res> {
  factory $SessionCopyWith(Session value, $Res Function(Session) then) =
      _$SessionCopyWithImpl<$Res, Session>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'taskId') String taskId,
    @JsonKey(name: 'problemId') String? problemId,
    @JsonKey(name: 'issueId') String? issueId,
    String title,
    SessionStatus status,
    @JsonKey(name: 'startedAt') String startedAt,
    @JsonKey(name: 'completedAt') String? completedAt,
    @JsonKey(name: 'durationSeconds') int? durationSeconds,
    String agent,
    List<SessionEvent> events,
    List<TranscriptMessage> transcript,
    @JsonKey(name: 'fileChanges') List<SessionFileChange> fileChanges,
    @JsonKey(name: 'testResults') SessionTestResults? testResults,
    @JsonKey(name: 'filesGathered') List<String> filesGathered,
    String? summary,
    String? error,
    Map<String, dynamic>? metadata,
  });

  $SessionTestResultsCopyWith<$Res>? get testResults;
}

/// @nodoc
class _$SessionCopyWithImpl<$Res, $Val extends Session>
    implements $SessionCopyWith<$Res> {
  _$SessionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Session
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? taskId = null,
    Object? problemId = freezed,
    Object? issueId = freezed,
    Object? title = null,
    Object? status = null,
    Object? startedAt = null,
    Object? completedAt = freezed,
    Object? durationSeconds = freezed,
    Object? agent = null,
    Object? events = null,
    Object? transcript = null,
    Object? fileChanges = null,
    Object? testResults = freezed,
    Object? filesGathered = null,
    Object? summary = freezed,
    Object? error = freezed,
    Object? metadata = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            taskId: null == taskId
                ? _value.taskId
                : taskId // ignore: cast_nullable_to_non_nullable
                      as String,
            problemId: freezed == problemId
                ? _value.problemId
                : problemId // ignore: cast_nullable_to_non_nullable
                      as String?,
            issueId: freezed == issueId
                ? _value.issueId
                : issueId // ignore: cast_nullable_to_non_nullable
                      as String?,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as SessionStatus,
            startedAt: null == startedAt
                ? _value.startedAt
                : startedAt // ignore: cast_nullable_to_non_nullable
                      as String,
            completedAt: freezed == completedAt
                ? _value.completedAt
                : completedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            durationSeconds: freezed == durationSeconds
                ? _value.durationSeconds
                : durationSeconds // ignore: cast_nullable_to_non_nullable
                      as int?,
            agent: null == agent
                ? _value.agent
                : agent // ignore: cast_nullable_to_non_nullable
                      as String,
            events: null == events
                ? _value.events
                : events // ignore: cast_nullable_to_non_nullable
                      as List<SessionEvent>,
            transcript: null == transcript
                ? _value.transcript
                : transcript // ignore: cast_nullable_to_non_nullable
                      as List<TranscriptMessage>,
            fileChanges: null == fileChanges
                ? _value.fileChanges
                : fileChanges // ignore: cast_nullable_to_non_nullable
                      as List<SessionFileChange>,
            testResults: freezed == testResults
                ? _value.testResults
                : testResults // ignore: cast_nullable_to_non_nullable
                      as SessionTestResults?,
            filesGathered: null == filesGathered
                ? _value.filesGathered
                : filesGathered // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            summary: freezed == summary
                ? _value.summary
                : summary // ignore: cast_nullable_to_non_nullable
                      as String?,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
            metadata: freezed == metadata
                ? _value.metadata
                : metadata // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
          )
          as $Val,
    );
  }

  /// Create a copy of Session
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SessionTestResultsCopyWith<$Res>? get testResults {
    if (_value.testResults == null) {
      return null;
    }

    return $SessionTestResultsCopyWith<$Res>(_value.testResults!, (value) {
      return _then(_value.copyWith(testResults: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SessionImplCopyWith<$Res> implements $SessionCopyWith<$Res> {
  factory _$$SessionImplCopyWith(
    _$SessionImpl value,
    $Res Function(_$SessionImpl) then,
  ) = __$$SessionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'taskId') String taskId,
    @JsonKey(name: 'problemId') String? problemId,
    @JsonKey(name: 'issueId') String? issueId,
    String title,
    SessionStatus status,
    @JsonKey(name: 'startedAt') String startedAt,
    @JsonKey(name: 'completedAt') String? completedAt,
    @JsonKey(name: 'durationSeconds') int? durationSeconds,
    String agent,
    List<SessionEvent> events,
    List<TranscriptMessage> transcript,
    @JsonKey(name: 'fileChanges') List<SessionFileChange> fileChanges,
    @JsonKey(name: 'testResults') SessionTestResults? testResults,
    @JsonKey(name: 'filesGathered') List<String> filesGathered,
    String? summary,
    String? error,
    Map<String, dynamic>? metadata,
  });

  @override
  $SessionTestResultsCopyWith<$Res>? get testResults;
}

/// @nodoc
class __$$SessionImplCopyWithImpl<$Res>
    extends _$SessionCopyWithImpl<$Res, _$SessionImpl>
    implements _$$SessionImplCopyWith<$Res> {
  __$$SessionImplCopyWithImpl(
    _$SessionImpl _value,
    $Res Function(_$SessionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Session
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? taskId = null,
    Object? problemId = freezed,
    Object? issueId = freezed,
    Object? title = null,
    Object? status = null,
    Object? startedAt = null,
    Object? completedAt = freezed,
    Object? durationSeconds = freezed,
    Object? agent = null,
    Object? events = null,
    Object? transcript = null,
    Object? fileChanges = null,
    Object? testResults = freezed,
    Object? filesGathered = null,
    Object? summary = freezed,
    Object? error = freezed,
    Object? metadata = freezed,
  }) {
    return _then(
      _$SessionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        taskId: null == taskId
            ? _value.taskId
            : taskId // ignore: cast_nullable_to_non_nullable
                  as String,
        problemId: freezed == problemId
            ? _value.problemId
            : problemId // ignore: cast_nullable_to_non_nullable
                  as String?,
        issueId: freezed == issueId
            ? _value.issueId
            : issueId // ignore: cast_nullable_to_non_nullable
                  as String?,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as SessionStatus,
        startedAt: null == startedAt
            ? _value.startedAt
            : startedAt // ignore: cast_nullable_to_non_nullable
                  as String,
        completedAt: freezed == completedAt
            ? _value.completedAt
            : completedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        durationSeconds: freezed == durationSeconds
            ? _value.durationSeconds
            : durationSeconds // ignore: cast_nullable_to_non_nullable
                  as int?,
        agent: null == agent
            ? _value.agent
            : agent // ignore: cast_nullable_to_non_nullable
                  as String,
        events: null == events
            ? _value._events
            : events // ignore: cast_nullable_to_non_nullable
                  as List<SessionEvent>,
        transcript: null == transcript
            ? _value._transcript
            : transcript // ignore: cast_nullable_to_non_nullable
                  as List<TranscriptMessage>,
        fileChanges: null == fileChanges
            ? _value._fileChanges
            : fileChanges // ignore: cast_nullable_to_non_nullable
                  as List<SessionFileChange>,
        testResults: freezed == testResults
            ? _value.testResults
            : testResults // ignore: cast_nullable_to_non_nullable
                  as SessionTestResults?,
        filesGathered: null == filesGathered
            ? _value._filesGathered
            : filesGathered // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        summary: freezed == summary
            ? _value.summary
            : summary // ignore: cast_nullable_to_non_nullable
                  as String?,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
        metadata: freezed == metadata
            ? _value._metadata
            : metadata // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SessionImpl implements _Session {
  const _$SessionImpl({
    required this.id,
    @JsonKey(name: 'taskId') required this.taskId,
    @JsonKey(name: 'problemId') this.problemId,
    @JsonKey(name: 'issueId') this.issueId,
    required this.title,
    this.status = SessionStatus.recording,
    @JsonKey(name: 'startedAt') required this.startedAt,
    @JsonKey(name: 'completedAt') this.completedAt,
    @JsonKey(name: 'durationSeconds') this.durationSeconds,
    this.agent = 'claude-code',
    final List<SessionEvent> events = const [],
    final List<TranscriptMessage> transcript = const [],
    @JsonKey(name: 'fileChanges')
    final List<SessionFileChange> fileChanges = const [],
    @JsonKey(name: 'testResults') this.testResults,
    @JsonKey(name: 'filesGathered') final List<String> filesGathered = const [],
    this.summary,
    this.error,
    final Map<String, dynamic>? metadata,
  }) : _events = events,
       _transcript = transcript,
       _fileChanges = fileChanges,
       _filesGathered = filesGathered,
       _metadata = metadata;

  factory _$SessionImpl.fromJson(Map<String, dynamic> json) =>
      _$$SessionImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'taskId')
  final String taskId;
  @override
  @JsonKey(name: 'problemId')
  final String? problemId;
  @override
  @JsonKey(name: 'issueId')
  final String? issueId;
  @override
  final String title;
  @override
  @JsonKey()
  final SessionStatus status;
  @override
  @JsonKey(name: 'startedAt')
  final String startedAt;
  @override
  @JsonKey(name: 'completedAt')
  final String? completedAt;
  @override
  @JsonKey(name: 'durationSeconds')
  final int? durationSeconds;
  @override
  @JsonKey()
  final String agent;
  final List<SessionEvent> _events;
  @override
  @JsonKey()
  List<SessionEvent> get events {
    if (_events is EqualUnmodifiableListView) return _events;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_events);
  }

  final List<TranscriptMessage> _transcript;
  @override
  @JsonKey()
  List<TranscriptMessage> get transcript {
    if (_transcript is EqualUnmodifiableListView) return _transcript;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_transcript);
  }

  final List<SessionFileChange> _fileChanges;
  @override
  @JsonKey(name: 'fileChanges')
  List<SessionFileChange> get fileChanges {
    if (_fileChanges is EqualUnmodifiableListView) return _fileChanges;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_fileChanges);
  }

  @override
  @JsonKey(name: 'testResults')
  final SessionTestResults? testResults;
  final List<String> _filesGathered;
  @override
  @JsonKey(name: 'filesGathered')
  List<String> get filesGathered {
    if (_filesGathered is EqualUnmodifiableListView) return _filesGathered;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filesGathered);
  }

  @override
  final String? summary;
  @override
  final String? error;
  final Map<String, dynamic>? _metadata;
  @override
  Map<String, dynamic>? get metadata {
    final value = _metadata;
    if (value == null) return null;
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'Session(id: $id, taskId: $taskId, problemId: $problemId, issueId: $issueId, title: $title, status: $status, startedAt: $startedAt, completedAt: $completedAt, durationSeconds: $durationSeconds, agent: $agent, events: $events, transcript: $transcript, fileChanges: $fileChanges, testResults: $testResults, filesGathered: $filesGathered, summary: $summary, error: $error, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SessionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.taskId, taskId) || other.taskId == taskId) &&
            (identical(other.problemId, problemId) ||
                other.problemId == problemId) &&
            (identical(other.issueId, issueId) || other.issueId == issueId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.agent, agent) || other.agent == agent) &&
            const DeepCollectionEquality().equals(other._events, _events) &&
            const DeepCollectionEquality().equals(
              other._transcript,
              _transcript,
            ) &&
            const DeepCollectionEquality().equals(
              other._fileChanges,
              _fileChanges,
            ) &&
            (identical(other.testResults, testResults) ||
                other.testResults == testResults) &&
            const DeepCollectionEquality().equals(
              other._filesGathered,
              _filesGathered,
            ) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    taskId,
    problemId,
    issueId,
    title,
    status,
    startedAt,
    completedAt,
    durationSeconds,
    agent,
    const DeepCollectionEquality().hash(_events),
    const DeepCollectionEquality().hash(_transcript),
    const DeepCollectionEquality().hash(_fileChanges),
    testResults,
    const DeepCollectionEquality().hash(_filesGathered),
    summary,
    error,
    const DeepCollectionEquality().hash(_metadata),
  );

  /// Create a copy of Session
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SessionImplCopyWith<_$SessionImpl> get copyWith =>
      __$$SessionImplCopyWithImpl<_$SessionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SessionImplToJson(this);
  }
}

abstract class _Session implements Session {
  const factory _Session({
    required final String id,
    @JsonKey(name: 'taskId') required final String taskId,
    @JsonKey(name: 'problemId') final String? problemId,
    @JsonKey(name: 'issueId') final String? issueId,
    required final String title,
    final SessionStatus status,
    @JsonKey(name: 'startedAt') required final String startedAt,
    @JsonKey(name: 'completedAt') final String? completedAt,
    @JsonKey(name: 'durationSeconds') final int? durationSeconds,
    final String agent,
    final List<SessionEvent> events,
    final List<TranscriptMessage> transcript,
    @JsonKey(name: 'fileChanges') final List<SessionFileChange> fileChanges,
    @JsonKey(name: 'testResults') final SessionTestResults? testResults,
    @JsonKey(name: 'filesGathered') final List<String> filesGathered,
    final String? summary,
    final String? error,
    final Map<String, dynamic>? metadata,
  }) = _$SessionImpl;

  factory _Session.fromJson(Map<String, dynamic> json) = _$SessionImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'taskId')
  String get taskId;
  @override
  @JsonKey(name: 'problemId')
  String? get problemId;
  @override
  @JsonKey(name: 'issueId')
  String? get issueId;
  @override
  String get title;
  @override
  SessionStatus get status;
  @override
  @JsonKey(name: 'startedAt')
  String get startedAt;
  @override
  @JsonKey(name: 'completedAt')
  String? get completedAt;
  @override
  @JsonKey(name: 'durationSeconds')
  int? get durationSeconds;
  @override
  String get agent;
  @override
  List<SessionEvent> get events;
  @override
  List<TranscriptMessage> get transcript;
  @override
  @JsonKey(name: 'fileChanges')
  List<SessionFileChange> get fileChanges;
  @override
  @JsonKey(name: 'testResults')
  SessionTestResults? get testResults;
  @override
  @JsonKey(name: 'filesGathered')
  List<String> get filesGathered;
  @override
  String? get summary;
  @override
  String? get error;
  @override
  Map<String, dynamic>? get metadata;

  /// Create a copy of Session
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SessionImplCopyWith<_$SessionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
