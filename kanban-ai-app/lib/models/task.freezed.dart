// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TDDInfo _$TDDInfoFromJson(Map<String, dynamic> json) {
  return _TDDInfo.fromJson(json);
}

/// @nodoc
mixin _$TDDInfo {
  bool get enabled => throw _privateConstructorUsedError;
  @JsonKey(name: 'testFilesCreated')
  List<String> get testFilesCreated => throw _privateConstructorUsedError;
  @JsonKey(name: 'testResults')
  TestResults? get testResults => throw _privateConstructorUsedError;
  @JsonKey(name: 'fixAttempts')
  int get fixAttempts => throw _privateConstructorUsedError;

  /// Serializes this TDDInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TDDInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TDDInfoCopyWith<TDDInfo> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TDDInfoCopyWith<$Res> {
  factory $TDDInfoCopyWith(TDDInfo value, $Res Function(TDDInfo) then) =
      _$TDDInfoCopyWithImpl<$Res, TDDInfo>;
  @useResult
  $Res call({
    bool enabled,
    @JsonKey(name: 'testFilesCreated') List<String> testFilesCreated,
    @JsonKey(name: 'testResults') TestResults? testResults,
    @JsonKey(name: 'fixAttempts') int fixAttempts,
  });

  $TestResultsCopyWith<$Res>? get testResults;
}

/// @nodoc
class _$TDDInfoCopyWithImpl<$Res, $Val extends TDDInfo>
    implements $TDDInfoCopyWith<$Res> {
  _$TDDInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TDDInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enabled = null,
    Object? testFilesCreated = null,
    Object? testResults = freezed,
    Object? fixAttempts = null,
  }) {
    return _then(
      _value.copyWith(
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            testFilesCreated: null == testFilesCreated
                ? _value.testFilesCreated
                : testFilesCreated // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            testResults: freezed == testResults
                ? _value.testResults
                : testResults // ignore: cast_nullable_to_non_nullable
                      as TestResults?,
            fixAttempts: null == fixAttempts
                ? _value.fixAttempts
                : fixAttempts // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }

  /// Create a copy of TDDInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TestResultsCopyWith<$Res>? get testResults {
    if (_value.testResults == null) {
      return null;
    }

    return $TestResultsCopyWith<$Res>(_value.testResults!, (value) {
      return _then(_value.copyWith(testResults: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TDDInfoImplCopyWith<$Res> implements $TDDInfoCopyWith<$Res> {
  factory _$$TDDInfoImplCopyWith(
    _$TDDInfoImpl value,
    $Res Function(_$TDDInfoImpl) then,
  ) = __$$TDDInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool enabled,
    @JsonKey(name: 'testFilesCreated') List<String> testFilesCreated,
    @JsonKey(name: 'testResults') TestResults? testResults,
    @JsonKey(name: 'fixAttempts') int fixAttempts,
  });

  @override
  $TestResultsCopyWith<$Res>? get testResults;
}

/// @nodoc
class __$$TDDInfoImplCopyWithImpl<$Res>
    extends _$TDDInfoCopyWithImpl<$Res, _$TDDInfoImpl>
    implements _$$TDDInfoImplCopyWith<$Res> {
  __$$TDDInfoImplCopyWithImpl(
    _$TDDInfoImpl _value,
    $Res Function(_$TDDInfoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TDDInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enabled = null,
    Object? testFilesCreated = null,
    Object? testResults = freezed,
    Object? fixAttempts = null,
  }) {
    return _then(
      _$TDDInfoImpl(
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        testFilesCreated: null == testFilesCreated
            ? _value._testFilesCreated
            : testFilesCreated // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        testResults: freezed == testResults
            ? _value.testResults
            : testResults // ignore: cast_nullable_to_non_nullable
                  as TestResults?,
        fixAttempts: null == fixAttempts
            ? _value.fixAttempts
            : fixAttempts // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TDDInfoImpl implements _TDDInfo {
  const _$TDDInfoImpl({
    this.enabled = false,
    @JsonKey(name: 'testFilesCreated')
    final List<String> testFilesCreated = const [],
    @JsonKey(name: 'testResults') this.testResults,
    @JsonKey(name: 'fixAttempts') this.fixAttempts = 0,
  }) : _testFilesCreated = testFilesCreated;

  factory _$TDDInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$TDDInfoImplFromJson(json);

  @override
  @JsonKey()
  final bool enabled;
  final List<String> _testFilesCreated;
  @override
  @JsonKey(name: 'testFilesCreated')
  List<String> get testFilesCreated {
    if (_testFilesCreated is EqualUnmodifiableListView)
      return _testFilesCreated;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_testFilesCreated);
  }

  @override
  @JsonKey(name: 'testResults')
  final TestResults? testResults;
  @override
  @JsonKey(name: 'fixAttempts')
  final int fixAttempts;

  @override
  String toString() {
    return 'TDDInfo(enabled: $enabled, testFilesCreated: $testFilesCreated, testResults: $testResults, fixAttempts: $fixAttempts)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TDDInfoImpl &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            const DeepCollectionEquality().equals(
              other._testFilesCreated,
              _testFilesCreated,
            ) &&
            (identical(other.testResults, testResults) ||
                other.testResults == testResults) &&
            (identical(other.fixAttempts, fixAttempts) ||
                other.fixAttempts == fixAttempts));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    enabled,
    const DeepCollectionEquality().hash(_testFilesCreated),
    testResults,
    fixAttempts,
  );

  /// Create a copy of TDDInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TDDInfoImplCopyWith<_$TDDInfoImpl> get copyWith =>
      __$$TDDInfoImplCopyWithImpl<_$TDDInfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TDDInfoImplToJson(this);
  }
}

abstract class _TDDInfo implements TDDInfo {
  const factory _TDDInfo({
    final bool enabled,
    @JsonKey(name: 'testFilesCreated') final List<String> testFilesCreated,
    @JsonKey(name: 'testResults') final TestResults? testResults,
    @JsonKey(name: 'fixAttempts') final int fixAttempts,
  }) = _$TDDInfoImpl;

  factory _TDDInfo.fromJson(Map<String, dynamic> json) = _$TDDInfoImpl.fromJson;

  @override
  bool get enabled;
  @override
  @JsonKey(name: 'testFilesCreated')
  List<String> get testFilesCreated;
  @override
  @JsonKey(name: 'testResults')
  TestResults? get testResults;
  @override
  @JsonKey(name: 'fixAttempts')
  int get fixAttempts;

  /// Create a copy of TDDInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TDDInfoImplCopyWith<_$TDDInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TestResults _$TestResultsFromJson(Map<String, dynamic> json) {
  return _TestResults.fromJson(json);
}

/// @nodoc
mixin _$TestResults {
  @JsonKey(name: 'initialRun')
  TestRun? get initialRun => throw _privateConstructorUsedError;
  @JsonKey(name: 'afterImplementation')
  TestRun? get afterImplementation => throw _privateConstructorUsedError;
  @JsonKey(name: 'fullSuite')
  TestRun? get fullSuite => throw _privateConstructorUsedError;

  /// Serializes this TestResults to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TestResults
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TestResultsCopyWith<TestResults> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TestResultsCopyWith<$Res> {
  factory $TestResultsCopyWith(
    TestResults value,
    $Res Function(TestResults) then,
  ) = _$TestResultsCopyWithImpl<$Res, TestResults>;
  @useResult
  $Res call({
    @JsonKey(name: 'initialRun') TestRun? initialRun,
    @JsonKey(name: 'afterImplementation') TestRun? afterImplementation,
    @JsonKey(name: 'fullSuite') TestRun? fullSuite,
  });

  $TestRunCopyWith<$Res>? get initialRun;
  $TestRunCopyWith<$Res>? get afterImplementation;
  $TestRunCopyWith<$Res>? get fullSuite;
}

/// @nodoc
class _$TestResultsCopyWithImpl<$Res, $Val extends TestResults>
    implements $TestResultsCopyWith<$Res> {
  _$TestResultsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TestResults
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? initialRun = freezed,
    Object? afterImplementation = freezed,
    Object? fullSuite = freezed,
  }) {
    return _then(
      _value.copyWith(
            initialRun: freezed == initialRun
                ? _value.initialRun
                : initialRun // ignore: cast_nullable_to_non_nullable
                      as TestRun?,
            afterImplementation: freezed == afterImplementation
                ? _value.afterImplementation
                : afterImplementation // ignore: cast_nullable_to_non_nullable
                      as TestRun?,
            fullSuite: freezed == fullSuite
                ? _value.fullSuite
                : fullSuite // ignore: cast_nullable_to_non_nullable
                      as TestRun?,
          )
          as $Val,
    );
  }

  /// Create a copy of TestResults
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TestRunCopyWith<$Res>? get initialRun {
    if (_value.initialRun == null) {
      return null;
    }

    return $TestRunCopyWith<$Res>(_value.initialRun!, (value) {
      return _then(_value.copyWith(initialRun: value) as $Val);
    });
  }

  /// Create a copy of TestResults
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TestRunCopyWith<$Res>? get afterImplementation {
    if (_value.afterImplementation == null) {
      return null;
    }

    return $TestRunCopyWith<$Res>(_value.afterImplementation!, (value) {
      return _then(_value.copyWith(afterImplementation: value) as $Val);
    });
  }

  /// Create a copy of TestResults
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TestRunCopyWith<$Res>? get fullSuite {
    if (_value.fullSuite == null) {
      return null;
    }

    return $TestRunCopyWith<$Res>(_value.fullSuite!, (value) {
      return _then(_value.copyWith(fullSuite: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TestResultsImplCopyWith<$Res>
    implements $TestResultsCopyWith<$Res> {
  factory _$$TestResultsImplCopyWith(
    _$TestResultsImpl value,
    $Res Function(_$TestResultsImpl) then,
  ) = __$$TestResultsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'initialRun') TestRun? initialRun,
    @JsonKey(name: 'afterImplementation') TestRun? afterImplementation,
    @JsonKey(name: 'fullSuite') TestRun? fullSuite,
  });

  @override
  $TestRunCopyWith<$Res>? get initialRun;
  @override
  $TestRunCopyWith<$Res>? get afterImplementation;
  @override
  $TestRunCopyWith<$Res>? get fullSuite;
}

/// @nodoc
class __$$TestResultsImplCopyWithImpl<$Res>
    extends _$TestResultsCopyWithImpl<$Res, _$TestResultsImpl>
    implements _$$TestResultsImplCopyWith<$Res> {
  __$$TestResultsImplCopyWithImpl(
    _$TestResultsImpl _value,
    $Res Function(_$TestResultsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TestResults
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? initialRun = freezed,
    Object? afterImplementation = freezed,
    Object? fullSuite = freezed,
  }) {
    return _then(
      _$TestResultsImpl(
        initialRun: freezed == initialRun
            ? _value.initialRun
            : initialRun // ignore: cast_nullable_to_non_nullable
                  as TestRun?,
        afterImplementation: freezed == afterImplementation
            ? _value.afterImplementation
            : afterImplementation // ignore: cast_nullable_to_non_nullable
                  as TestRun?,
        fullSuite: freezed == fullSuite
            ? _value.fullSuite
            : fullSuite // ignore: cast_nullable_to_non_nullable
                  as TestRun?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TestResultsImpl implements _TestResults {
  const _$TestResultsImpl({
    @JsonKey(name: 'initialRun') this.initialRun,
    @JsonKey(name: 'afterImplementation') this.afterImplementation,
    @JsonKey(name: 'fullSuite') this.fullSuite,
  });

  factory _$TestResultsImpl.fromJson(Map<String, dynamic> json) =>
      _$$TestResultsImplFromJson(json);

  @override
  @JsonKey(name: 'initialRun')
  final TestRun? initialRun;
  @override
  @JsonKey(name: 'afterImplementation')
  final TestRun? afterImplementation;
  @override
  @JsonKey(name: 'fullSuite')
  final TestRun? fullSuite;

  @override
  String toString() {
    return 'TestResults(initialRun: $initialRun, afterImplementation: $afterImplementation, fullSuite: $fullSuite)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TestResultsImpl &&
            (identical(other.initialRun, initialRun) ||
                other.initialRun == initialRun) &&
            (identical(other.afterImplementation, afterImplementation) ||
                other.afterImplementation == afterImplementation) &&
            (identical(other.fullSuite, fullSuite) ||
                other.fullSuite == fullSuite));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, initialRun, afterImplementation, fullSuite);

  /// Create a copy of TestResults
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TestResultsImplCopyWith<_$TestResultsImpl> get copyWith =>
      __$$TestResultsImplCopyWithImpl<_$TestResultsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TestResultsImplToJson(this);
  }
}

abstract class _TestResults implements TestResults {
  const factory _TestResults({
    @JsonKey(name: 'initialRun') final TestRun? initialRun,
    @JsonKey(name: 'afterImplementation') final TestRun? afterImplementation,
    @JsonKey(name: 'fullSuite') final TestRun? fullSuite,
  }) = _$TestResultsImpl;

  factory _TestResults.fromJson(Map<String, dynamic> json) =
      _$TestResultsImpl.fromJson;

  @override
  @JsonKey(name: 'initialRun')
  TestRun? get initialRun;
  @override
  @JsonKey(name: 'afterImplementation')
  TestRun? get afterImplementation;
  @override
  @JsonKey(name: 'fullSuite')
  TestRun? get fullSuite;

  /// Create a copy of TestResults
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TestResultsImplCopyWith<_$TestResultsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TestRun _$TestRunFromJson(Map<String, dynamic> json) {
  return _TestRun.fromJson(json);
}

/// @nodoc
mixin _$TestRun {
  int get passed => throw _privateConstructorUsedError;
  int get failed => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;

  /// Serializes this TestRun to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TestRun
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TestRunCopyWith<TestRun> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TestRunCopyWith<$Res> {
  factory $TestRunCopyWith(TestRun value, $Res Function(TestRun) then) =
      _$TestRunCopyWithImpl<$Res, TestRun>;
  @useResult
  $Res call({int passed, int failed, int total});
}

/// @nodoc
class _$TestRunCopyWithImpl<$Res, $Val extends TestRun>
    implements $TestRunCopyWith<$Res> {
  _$TestRunCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TestRun
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? passed = null,
    Object? failed = null,
    Object? total = null,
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
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TestRunImplCopyWith<$Res> implements $TestRunCopyWith<$Res> {
  factory _$$TestRunImplCopyWith(
    _$TestRunImpl value,
    $Res Function(_$TestRunImpl) then,
  ) = __$$TestRunImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int passed, int failed, int total});
}

/// @nodoc
class __$$TestRunImplCopyWithImpl<$Res>
    extends _$TestRunCopyWithImpl<$Res, _$TestRunImpl>
    implements _$$TestRunImplCopyWith<$Res> {
  __$$TestRunImplCopyWithImpl(
    _$TestRunImpl _value,
    $Res Function(_$TestRunImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TestRun
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? passed = null,
    Object? failed = null,
    Object? total = null,
  }) {
    return _then(
      _$TestRunImpl(
        passed: null == passed
            ? _value.passed
            : passed // ignore: cast_nullable_to_non_nullable
                  as int,
        failed: null == failed
            ? _value.failed
            : failed // ignore: cast_nullable_to_non_nullable
                  as int,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TestRunImpl implements _TestRun {
  const _$TestRunImpl({this.passed = 0, this.failed = 0, this.total = 0});

  factory _$TestRunImpl.fromJson(Map<String, dynamic> json) =>
      _$$TestRunImplFromJson(json);

  @override
  @JsonKey()
  final int passed;
  @override
  @JsonKey()
  final int failed;
  @override
  @JsonKey()
  final int total;

  @override
  String toString() {
    return 'TestRun(passed: $passed, failed: $failed, total: $total)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TestRunImpl &&
            (identical(other.passed, passed) || other.passed == passed) &&
            (identical(other.failed, failed) || other.failed == failed) &&
            (identical(other.total, total) || other.total == total));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, passed, failed, total);

  /// Create a copy of TestRun
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TestRunImplCopyWith<_$TestRunImpl> get copyWith =>
      __$$TestRunImplCopyWithImpl<_$TestRunImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TestRunImplToJson(this);
  }
}

abstract class _TestRun implements TestRun {
  const factory _TestRun({
    final int passed,
    final int failed,
    final int total,
  }) = _$TestRunImpl;

  factory _TestRun.fromJson(Map<String, dynamic> json) = _$TestRunImpl.fromJson;

  @override
  int get passed;
  @override
  int get failed;
  @override
  int get total;

  /// Create a copy of TestRun
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TestRunImplCopyWith<_$TestRunImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TaskExecution _$TaskExecutionFromJson(Map<String, dynamic> json) {
  return _TaskExecution.fromJson(json);
}

/// @nodoc
mixin _$TaskExecution {
  @JsonKey(name: 'startedAt')
  String? get startedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'completedAt')
  String? get completedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'durationSeconds')
  int? get durationSeconds => throw _privateConstructorUsedError;
  String get agent => throw _privateConstructorUsedError;
  @JsonKey(name: 'sessionFile')
  String? get sessionFile => throw _privateConstructorUsedError;

  /// Serializes this TaskExecution to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TaskExecution
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TaskExecutionCopyWith<TaskExecution> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaskExecutionCopyWith<$Res> {
  factory $TaskExecutionCopyWith(
    TaskExecution value,
    $Res Function(TaskExecution) then,
  ) = _$TaskExecutionCopyWithImpl<$Res, TaskExecution>;
  @useResult
  $Res call({
    @JsonKey(name: 'startedAt') String? startedAt,
    @JsonKey(name: 'completedAt') String? completedAt,
    @JsonKey(name: 'durationSeconds') int? durationSeconds,
    String agent,
    @JsonKey(name: 'sessionFile') String? sessionFile,
  });
}

/// @nodoc
class _$TaskExecutionCopyWithImpl<$Res, $Val extends TaskExecution>
    implements $TaskExecutionCopyWith<$Res> {
  _$TaskExecutionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TaskExecution
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? durationSeconds = freezed,
    Object? agent = null,
    Object? sessionFile = freezed,
  }) {
    return _then(
      _value.copyWith(
            startedAt: freezed == startedAt
                ? _value.startedAt
                : startedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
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
            sessionFile: freezed == sessionFile
                ? _value.sessionFile
                : sessionFile // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TaskExecutionImplCopyWith<$Res>
    implements $TaskExecutionCopyWith<$Res> {
  factory _$$TaskExecutionImplCopyWith(
    _$TaskExecutionImpl value,
    $Res Function(_$TaskExecutionImpl) then,
  ) = __$$TaskExecutionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'startedAt') String? startedAt,
    @JsonKey(name: 'completedAt') String? completedAt,
    @JsonKey(name: 'durationSeconds') int? durationSeconds,
    String agent,
    @JsonKey(name: 'sessionFile') String? sessionFile,
  });
}

/// @nodoc
class __$$TaskExecutionImplCopyWithImpl<$Res>
    extends _$TaskExecutionCopyWithImpl<$Res, _$TaskExecutionImpl>
    implements _$$TaskExecutionImplCopyWith<$Res> {
  __$$TaskExecutionImplCopyWithImpl(
    _$TaskExecutionImpl _value,
    $Res Function(_$TaskExecutionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TaskExecution
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? durationSeconds = freezed,
    Object? agent = null,
    Object? sessionFile = freezed,
  }) {
    return _then(
      _$TaskExecutionImpl(
        startedAt: freezed == startedAt
            ? _value.startedAt
            : startedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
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
        sessionFile: freezed == sessionFile
            ? _value.sessionFile
            : sessionFile // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TaskExecutionImpl implements _TaskExecution {
  const _$TaskExecutionImpl({
    @JsonKey(name: 'startedAt') this.startedAt,
    @JsonKey(name: 'completedAt') this.completedAt,
    @JsonKey(name: 'durationSeconds') this.durationSeconds,
    this.agent = 'claude-code',
    @JsonKey(name: 'sessionFile') this.sessionFile,
  });

  factory _$TaskExecutionImpl.fromJson(Map<String, dynamic> json) =>
      _$$TaskExecutionImplFromJson(json);

  @override
  @JsonKey(name: 'startedAt')
  final String? startedAt;
  @override
  @JsonKey(name: 'completedAt')
  final String? completedAt;
  @override
  @JsonKey(name: 'durationSeconds')
  final int? durationSeconds;
  @override
  @JsonKey()
  final String agent;
  @override
  @JsonKey(name: 'sessionFile')
  final String? sessionFile;

  @override
  String toString() {
    return 'TaskExecution(startedAt: $startedAt, completedAt: $completedAt, durationSeconds: $durationSeconds, agent: $agent, sessionFile: $sessionFile)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskExecutionImpl &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.agent, agent) || other.agent == agent) &&
            (identical(other.sessionFile, sessionFile) ||
                other.sessionFile == sessionFile));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    startedAt,
    completedAt,
    durationSeconds,
    agent,
    sessionFile,
  );

  /// Create a copy of TaskExecution
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskExecutionImplCopyWith<_$TaskExecutionImpl> get copyWith =>
      __$$TaskExecutionImplCopyWithImpl<_$TaskExecutionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TaskExecutionImplToJson(this);
  }
}

abstract class _TaskExecution implements TaskExecution {
  const factory _TaskExecution({
    @JsonKey(name: 'startedAt') final String? startedAt,
    @JsonKey(name: 'completedAt') final String? completedAt,
    @JsonKey(name: 'durationSeconds') final int? durationSeconds,
    final String agent,
    @JsonKey(name: 'sessionFile') final String? sessionFile,
  }) = _$TaskExecutionImpl;

  factory _TaskExecution.fromJson(Map<String, dynamic> json) =
      _$TaskExecutionImpl.fromJson;

  @override
  @JsonKey(name: 'startedAt')
  String? get startedAt;
  @override
  @JsonKey(name: 'completedAt')
  String? get completedAt;
  @override
  @JsonKey(name: 'durationSeconds')
  int? get durationSeconds;
  @override
  String get agent;
  @override
  @JsonKey(name: 'sessionFile')
  String? get sessionFile;

  /// Create a copy of TaskExecution
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaskExecutionImplCopyWith<_$TaskExecutionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FileModification _$FileModificationFromJson(Map<String, dynamic> json) {
  return _FileModification.fromJson(json);
}

/// @nodoc
mixin _$FileModification {
  String get path => throw _privateConstructorUsedError;
  String? get diff => throw _privateConstructorUsedError;
  String get action => throw _privateConstructorUsedError;

  /// Serializes this FileModification to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FileModification
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FileModificationCopyWith<FileModification> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FileModificationCopyWith<$Res> {
  factory $FileModificationCopyWith(
    FileModification value,
    $Res Function(FileModification) then,
  ) = _$FileModificationCopyWithImpl<$Res, FileModification>;
  @useResult
  $Res call({String path, String? diff, String action});
}

/// @nodoc
class _$FileModificationCopyWithImpl<$Res, $Val extends FileModification>
    implements $FileModificationCopyWith<$Res> {
  _$FileModificationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FileModification
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? path = null,
    Object? diff = freezed,
    Object? action = null,
  }) {
    return _then(
      _value.copyWith(
            path: null == path
                ? _value.path
                : path // ignore: cast_nullable_to_non_nullable
                      as String,
            diff: freezed == diff
                ? _value.diff
                : diff // ignore: cast_nullable_to_non_nullable
                      as String?,
            action: null == action
                ? _value.action
                : action // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FileModificationImplCopyWith<$Res>
    implements $FileModificationCopyWith<$Res> {
  factory _$$FileModificationImplCopyWith(
    _$FileModificationImpl value,
    $Res Function(_$FileModificationImpl) then,
  ) = __$$FileModificationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String path, String? diff, String action});
}

/// @nodoc
class __$$FileModificationImplCopyWithImpl<$Res>
    extends _$FileModificationCopyWithImpl<$Res, _$FileModificationImpl>
    implements _$$FileModificationImplCopyWith<$Res> {
  __$$FileModificationImplCopyWithImpl(
    _$FileModificationImpl _value,
    $Res Function(_$FileModificationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FileModification
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? path = null,
    Object? diff = freezed,
    Object? action = null,
  }) {
    return _then(
      _$FileModificationImpl(
        path: null == path
            ? _value.path
            : path // ignore: cast_nullable_to_non_nullable
                  as String,
        diff: freezed == diff
            ? _value.diff
            : diff // ignore: cast_nullable_to_non_nullable
                  as String?,
        action: null == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FileModificationImpl implements _FileModification {
  const _$FileModificationImpl({
    required this.path,
    this.diff,
    required this.action,
  });

  factory _$FileModificationImpl.fromJson(Map<String, dynamic> json) =>
      _$$FileModificationImplFromJson(json);

  @override
  final String path;
  @override
  final String? diff;
  @override
  final String action;

  @override
  String toString() {
    return 'FileModification(path: $path, diff: $diff, action: $action)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FileModificationImpl &&
            (identical(other.path, path) || other.path == path) &&
            (identical(other.diff, diff) || other.diff == diff) &&
            (identical(other.action, action) || other.action == action));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, path, diff, action);

  /// Create a copy of FileModification
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FileModificationImplCopyWith<_$FileModificationImpl> get copyWith =>
      __$$FileModificationImplCopyWithImpl<_$FileModificationImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FileModificationImplToJson(this);
  }
}

abstract class _FileModification implements FileModification {
  const factory _FileModification({
    required final String path,
    final String? diff,
    required final String action,
  }) = _$FileModificationImpl;

  factory _FileModification.fromJson(Map<String, dynamic> json) =
      _$FileModificationImpl.fromJson;

  @override
  String get path;
  @override
  String? get diff;
  @override
  String get action;

  /// Create a copy of FileModification
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FileModificationImplCopyWith<_$FileModificationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TaskResult _$TaskResultFromJson(Map<String, dynamic> json) {
  return _TaskResult.fromJson(json);
}

/// @nodoc
mixin _$TaskResult {
  bool get success => throw _privateConstructorUsedError;
  @JsonKey(name: 'filesModified')
  List<FileModification> get filesModified =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'testsRun')
  int? get testsRun => throw _privateConstructorUsedError;
  @JsonKey(name: 'testsPassed')
  int? get testsPassed => throw _privateConstructorUsedError;
  @JsonKey(name: 'commitHash')
  String? get commitHash => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  /// Serializes this TaskResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TaskResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TaskResultCopyWith<TaskResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaskResultCopyWith<$Res> {
  factory $TaskResultCopyWith(
    TaskResult value,
    $Res Function(TaskResult) then,
  ) = _$TaskResultCopyWithImpl<$Res, TaskResult>;
  @useResult
  $Res call({
    bool success,
    @JsonKey(name: 'filesModified') List<FileModification> filesModified,
    @JsonKey(name: 'testsRun') int? testsRun,
    @JsonKey(name: 'testsPassed') int? testsPassed,
    @JsonKey(name: 'commitHash') String? commitHash,
    String? error,
  });
}

/// @nodoc
class _$TaskResultCopyWithImpl<$Res, $Val extends TaskResult>
    implements $TaskResultCopyWith<$Res> {
  _$TaskResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TaskResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? filesModified = null,
    Object? testsRun = freezed,
    Object? testsPassed = freezed,
    Object? commitHash = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _value.copyWith(
            success: null == success
                ? _value.success
                : success // ignore: cast_nullable_to_non_nullable
                      as bool,
            filesModified: null == filesModified
                ? _value.filesModified
                : filesModified // ignore: cast_nullable_to_non_nullable
                      as List<FileModification>,
            testsRun: freezed == testsRun
                ? _value.testsRun
                : testsRun // ignore: cast_nullable_to_non_nullable
                      as int?,
            testsPassed: freezed == testsPassed
                ? _value.testsPassed
                : testsPassed // ignore: cast_nullable_to_non_nullable
                      as int?,
            commitHash: freezed == commitHash
                ? _value.commitHash
                : commitHash // ignore: cast_nullable_to_non_nullable
                      as String?,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TaskResultImplCopyWith<$Res>
    implements $TaskResultCopyWith<$Res> {
  factory _$$TaskResultImplCopyWith(
    _$TaskResultImpl value,
    $Res Function(_$TaskResultImpl) then,
  ) = __$$TaskResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool success,
    @JsonKey(name: 'filesModified') List<FileModification> filesModified,
    @JsonKey(name: 'testsRun') int? testsRun,
    @JsonKey(name: 'testsPassed') int? testsPassed,
    @JsonKey(name: 'commitHash') String? commitHash,
    String? error,
  });
}

/// @nodoc
class __$$TaskResultImplCopyWithImpl<$Res>
    extends _$TaskResultCopyWithImpl<$Res, _$TaskResultImpl>
    implements _$$TaskResultImplCopyWith<$Res> {
  __$$TaskResultImplCopyWithImpl(
    _$TaskResultImpl _value,
    $Res Function(_$TaskResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TaskResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? filesModified = null,
    Object? testsRun = freezed,
    Object? testsPassed = freezed,
    Object? commitHash = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _$TaskResultImpl(
        success: null == success
            ? _value.success
            : success // ignore: cast_nullable_to_non_nullable
                  as bool,
        filesModified: null == filesModified
            ? _value._filesModified
            : filesModified // ignore: cast_nullable_to_non_nullable
                  as List<FileModification>,
        testsRun: freezed == testsRun
            ? _value.testsRun
            : testsRun // ignore: cast_nullable_to_non_nullable
                  as int?,
        testsPassed: freezed == testsPassed
            ? _value.testsPassed
            : testsPassed // ignore: cast_nullable_to_non_nullable
                  as int?,
        commitHash: freezed == commitHash
            ? _value.commitHash
            : commitHash // ignore: cast_nullable_to_non_nullable
                  as String?,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TaskResultImpl implements _TaskResult {
  const _$TaskResultImpl({
    this.success = false,
    @JsonKey(name: 'filesModified')
    final List<FileModification> filesModified = const [],
    @JsonKey(name: 'testsRun') this.testsRun,
    @JsonKey(name: 'testsPassed') this.testsPassed,
    @JsonKey(name: 'commitHash') this.commitHash,
    this.error,
  }) : _filesModified = filesModified;

  factory _$TaskResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$TaskResultImplFromJson(json);

  @override
  @JsonKey()
  final bool success;
  final List<FileModification> _filesModified;
  @override
  @JsonKey(name: 'filesModified')
  List<FileModification> get filesModified {
    if (_filesModified is EqualUnmodifiableListView) return _filesModified;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filesModified);
  }

  @override
  @JsonKey(name: 'testsRun')
  final int? testsRun;
  @override
  @JsonKey(name: 'testsPassed')
  final int? testsPassed;
  @override
  @JsonKey(name: 'commitHash')
  final String? commitHash;
  @override
  final String? error;

  @override
  String toString() {
    return 'TaskResult(success: $success, filesModified: $filesModified, testsRun: $testsRun, testsPassed: $testsPassed, commitHash: $commitHash, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskResultImpl &&
            (identical(other.success, success) || other.success == success) &&
            const DeepCollectionEquality().equals(
              other._filesModified,
              _filesModified,
            ) &&
            (identical(other.testsRun, testsRun) ||
                other.testsRun == testsRun) &&
            (identical(other.testsPassed, testsPassed) ||
                other.testsPassed == testsPassed) &&
            (identical(other.commitHash, commitHash) ||
                other.commitHash == commitHash) &&
            (identical(other.error, error) || other.error == error));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    success,
    const DeepCollectionEquality().hash(_filesModified),
    testsRun,
    testsPassed,
    commitHash,
    error,
  );

  /// Create a copy of TaskResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskResultImplCopyWith<_$TaskResultImpl> get copyWith =>
      __$$TaskResultImplCopyWithImpl<_$TaskResultImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TaskResultImplToJson(this);
  }
}

abstract class _TaskResult implements TaskResult {
  const factory _TaskResult({
    final bool success,
    @JsonKey(name: 'filesModified') final List<FileModification> filesModified,
    @JsonKey(name: 'testsRun') final int? testsRun,
    @JsonKey(name: 'testsPassed') final int? testsPassed,
    @JsonKey(name: 'commitHash') final String? commitHash,
    final String? error,
  }) = _$TaskResultImpl;

  factory _TaskResult.fromJson(Map<String, dynamic> json) =
      _$TaskResultImpl.fromJson;

  @override
  bool get success;
  @override
  @JsonKey(name: 'filesModified')
  List<FileModification> get filesModified;
  @override
  @JsonKey(name: 'testsRun')
  int? get testsRun;
  @override
  @JsonKey(name: 'testsPassed')
  int? get testsPassed;
  @override
  @JsonKey(name: 'commitHash')
  String? get commitHash;
  @override
  String? get error;

  /// Create a copy of TaskResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaskResultImplCopyWith<_$TaskResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TaskRollback _$TaskRollbackFromJson(Map<String, dynamic> json) {
  return _TaskRollback.fromJson(json);
}

/// @nodoc
mixin _$TaskRollback {
  bool get available => throw _privateConstructorUsedError;
  @JsonKey(name: 'filesBackup')
  List<String> get filesBackup => throw _privateConstructorUsedError;

  /// Serializes this TaskRollback to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TaskRollback
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TaskRollbackCopyWith<TaskRollback> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaskRollbackCopyWith<$Res> {
  factory $TaskRollbackCopyWith(
    TaskRollback value,
    $Res Function(TaskRollback) then,
  ) = _$TaskRollbackCopyWithImpl<$Res, TaskRollback>;
  @useResult
  $Res call({
    bool available,
    @JsonKey(name: 'filesBackup') List<String> filesBackup,
  });
}

/// @nodoc
class _$TaskRollbackCopyWithImpl<$Res, $Val extends TaskRollback>
    implements $TaskRollbackCopyWith<$Res> {
  _$TaskRollbackCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TaskRollback
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? available = null, Object? filesBackup = null}) {
    return _then(
      _value.copyWith(
            available: null == available
                ? _value.available
                : available // ignore: cast_nullable_to_non_nullable
                      as bool,
            filesBackup: null == filesBackup
                ? _value.filesBackup
                : filesBackup // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TaskRollbackImplCopyWith<$Res>
    implements $TaskRollbackCopyWith<$Res> {
  factory _$$TaskRollbackImplCopyWith(
    _$TaskRollbackImpl value,
    $Res Function(_$TaskRollbackImpl) then,
  ) = __$$TaskRollbackImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool available,
    @JsonKey(name: 'filesBackup') List<String> filesBackup,
  });
}

/// @nodoc
class __$$TaskRollbackImplCopyWithImpl<$Res>
    extends _$TaskRollbackCopyWithImpl<$Res, _$TaskRollbackImpl>
    implements _$$TaskRollbackImplCopyWith<$Res> {
  __$$TaskRollbackImplCopyWithImpl(
    _$TaskRollbackImpl _value,
    $Res Function(_$TaskRollbackImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TaskRollback
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? available = null, Object? filesBackup = null}) {
    return _then(
      _$TaskRollbackImpl(
        available: null == available
            ? _value.available
            : available // ignore: cast_nullable_to_non_nullable
                  as bool,
        filesBackup: null == filesBackup
            ? _value._filesBackup
            : filesBackup // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TaskRollbackImpl implements _TaskRollback {
  const _$TaskRollbackImpl({
    this.available = false,
    @JsonKey(name: 'filesBackup') final List<String> filesBackup = const [],
  }) : _filesBackup = filesBackup;

  factory _$TaskRollbackImpl.fromJson(Map<String, dynamic> json) =>
      _$$TaskRollbackImplFromJson(json);

  @override
  @JsonKey()
  final bool available;
  final List<String> _filesBackup;
  @override
  @JsonKey(name: 'filesBackup')
  List<String> get filesBackup {
    if (_filesBackup is EqualUnmodifiableListView) return _filesBackup;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filesBackup);
  }

  @override
  String toString() {
    return 'TaskRollback(available: $available, filesBackup: $filesBackup)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskRollbackImpl &&
            (identical(other.available, available) ||
                other.available == available) &&
            const DeepCollectionEquality().equals(
              other._filesBackup,
              _filesBackup,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    available,
    const DeepCollectionEquality().hash(_filesBackup),
  );

  /// Create a copy of TaskRollback
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskRollbackImplCopyWith<_$TaskRollbackImpl> get copyWith =>
      __$$TaskRollbackImplCopyWithImpl<_$TaskRollbackImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TaskRollbackImplToJson(this);
  }
}

abstract class _TaskRollback implements TaskRollback {
  const factory _TaskRollback({
    final bool available,
    @JsonKey(name: 'filesBackup') final List<String> filesBackup,
  }) = _$TaskRollbackImpl;

  factory _TaskRollback.fromJson(Map<String, dynamic> json) =
      _$TaskRollbackImpl.fromJson;

  @override
  bool get available;
  @override
  @JsonKey(name: 'filesBackup')
  List<String> get filesBackup;

  /// Create a copy of TaskRollback
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaskRollbackImplCopyWith<_$TaskRollbackImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StructuralChangeWarning _$StructuralChangeWarningFromJson(
  Map<String, dynamic> json,
) {
  return _StructuralChangeWarning.fromJson(json);
}

/// @nodoc
mixin _$StructuralChangeWarning {
  String get type => throw _privateConstructorUsedError;
  String get severity => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'affectedFiles')
  List<String> get affectedFiles => throw _privateConstructorUsedError;
  @JsonKey(name: 'suggestedApproach')
  String get suggestedApproach => throw _privateConstructorUsedError;

  /// Serializes this StructuralChangeWarning to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StructuralChangeWarning
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StructuralChangeWarningCopyWith<StructuralChangeWarning> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StructuralChangeWarningCopyWith<$Res> {
  factory $StructuralChangeWarningCopyWith(
    StructuralChangeWarning value,
    $Res Function(StructuralChangeWarning) then,
  ) = _$StructuralChangeWarningCopyWithImpl<$Res, StructuralChangeWarning>;
  @useResult
  $Res call({
    String type,
    String severity,
    String description,
    @JsonKey(name: 'affectedFiles') List<String> affectedFiles,
    @JsonKey(name: 'suggestedApproach') String suggestedApproach,
  });
}

/// @nodoc
class _$StructuralChangeWarningCopyWithImpl<
  $Res,
  $Val extends StructuralChangeWarning
>
    implements $StructuralChangeWarningCopyWith<$Res> {
  _$StructuralChangeWarningCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StructuralChangeWarning
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? severity = null,
    Object? description = null,
    Object? affectedFiles = null,
    Object? suggestedApproach = null,
  }) {
    return _then(
      _value.copyWith(
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            severity: null == severity
                ? _value.severity
                : severity // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            affectedFiles: null == affectedFiles
                ? _value.affectedFiles
                : affectedFiles // ignore: cast_nullable_to_non_nullable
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
abstract class _$$StructuralChangeWarningImplCopyWith<$Res>
    implements $StructuralChangeWarningCopyWith<$Res> {
  factory _$$StructuralChangeWarningImplCopyWith(
    _$StructuralChangeWarningImpl value,
    $Res Function(_$StructuralChangeWarningImpl) then,
  ) = __$$StructuralChangeWarningImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String type,
    String severity,
    String description,
    @JsonKey(name: 'affectedFiles') List<String> affectedFiles,
    @JsonKey(name: 'suggestedApproach') String suggestedApproach,
  });
}

/// @nodoc
class __$$StructuralChangeWarningImplCopyWithImpl<$Res>
    extends
        _$StructuralChangeWarningCopyWithImpl<
          $Res,
          _$StructuralChangeWarningImpl
        >
    implements _$$StructuralChangeWarningImplCopyWith<$Res> {
  __$$StructuralChangeWarningImplCopyWithImpl(
    _$StructuralChangeWarningImpl _value,
    $Res Function(_$StructuralChangeWarningImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StructuralChangeWarning
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? severity = null,
    Object? description = null,
    Object? affectedFiles = null,
    Object? suggestedApproach = null,
  }) {
    return _then(
      _$StructuralChangeWarningImpl(
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        severity: null == severity
            ? _value.severity
            : severity // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        affectedFiles: null == affectedFiles
            ? _value._affectedFiles
            : affectedFiles // ignore: cast_nullable_to_non_nullable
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
class _$StructuralChangeWarningImpl implements _StructuralChangeWarning {
  const _$StructuralChangeWarningImpl({
    required this.type,
    required this.severity,
    required this.description,
    @JsonKey(name: 'affectedFiles') final List<String> affectedFiles = const [],
    @JsonKey(name: 'suggestedApproach') required this.suggestedApproach,
  }) : _affectedFiles = affectedFiles;

  factory _$StructuralChangeWarningImpl.fromJson(Map<String, dynamic> json) =>
      _$$StructuralChangeWarningImplFromJson(json);

  @override
  final String type;
  @override
  final String severity;
  @override
  final String description;
  final List<String> _affectedFiles;
  @override
  @JsonKey(name: 'affectedFiles')
  List<String> get affectedFiles {
    if (_affectedFiles is EqualUnmodifiableListView) return _affectedFiles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_affectedFiles);
  }

  @override
  @JsonKey(name: 'suggestedApproach')
  final String suggestedApproach;

  @override
  String toString() {
    return 'StructuralChangeWarning(type: $type, severity: $severity, description: $description, affectedFiles: $affectedFiles, suggestedApproach: $suggestedApproach)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StructuralChangeWarningImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(
              other._affectedFiles,
              _affectedFiles,
            ) &&
            (identical(other.suggestedApproach, suggestedApproach) ||
                other.suggestedApproach == suggestedApproach));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    type,
    severity,
    description,
    const DeepCollectionEquality().hash(_affectedFiles),
    suggestedApproach,
  );

  /// Create a copy of StructuralChangeWarning
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StructuralChangeWarningImplCopyWith<_$StructuralChangeWarningImpl>
  get copyWith =>
      __$$StructuralChangeWarningImplCopyWithImpl<
        _$StructuralChangeWarningImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StructuralChangeWarningImplToJson(this);
  }
}

abstract class _StructuralChangeWarning implements StructuralChangeWarning {
  const factory _StructuralChangeWarning({
    required final String type,
    required final String severity,
    required final String description,
    @JsonKey(name: 'affectedFiles') final List<String> affectedFiles,
    @JsonKey(name: 'suggestedApproach') required final String suggestedApproach,
  }) = _$StructuralChangeWarningImpl;

  factory _StructuralChangeWarning.fromJson(Map<String, dynamic> json) =
      _$StructuralChangeWarningImpl.fromJson;

  @override
  String get type;
  @override
  String get severity;
  @override
  String get description;
  @override
  @JsonKey(name: 'affectedFiles')
  List<String> get affectedFiles;
  @override
  @JsonKey(name: 'suggestedApproach')
  String get suggestedApproach;

  /// Create a copy of StructuralChangeWarning
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StructuralChangeWarningImplCopyWith<_$StructuralChangeWarningImpl>
  get copyWith => throw _privateConstructorUsedError;
}

Task _$TaskFromJson(Map<String, dynamic> json) {
  return _Task.fromJson(json);
}

/// @nodoc
mixin _$Task {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'issueId')
  String get issueId => throw _privateConstructorUsedError;
  @JsonKey(name: 'problemId')
  String get problemId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  TaskStatus get status => throw _privateConstructorUsedError;
  String get repo => throw _privateConstructorUsedError;
  @JsonKey(name: 'workingDirectory')
  String get workingDirectory => throw _privateConstructorUsedError;
  String get prompt => throw _privateConstructorUsedError;
  @JsonKey(name: 'contextFiles')
  List<String> get contextFiles => throw _privateConstructorUsedError;
  @JsonKey(name: 'acceptanceCriteria')
  List<String>? get acceptanceCriteria => throw _privateConstructorUsedError;
  TDDInfo? get tdd => throw _privateConstructorUsedError;
  TaskExecution? get execution => throw _privateConstructorUsedError;
  TaskResult? get result => throw _privateConstructorUsedError;
  TaskRollback? get rollback => throw _privateConstructorUsedError;
  @JsonKey(name: 'structuralWarning')
  StructuralChangeWarning? get structuralWarning =>
      throw _privateConstructorUsedError;
  String get created => throw _privateConstructorUsedError;
  String? get updated => throw _privateConstructorUsedError;

  /// Serializes this Task to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Task
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TaskCopyWith<Task> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaskCopyWith<$Res> {
  factory $TaskCopyWith(Task value, $Res Function(Task) then) =
      _$TaskCopyWithImpl<$Res, Task>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'issueId') String issueId,
    @JsonKey(name: 'problemId') String problemId,
    String title,
    TaskStatus status,
    String repo,
    @JsonKey(name: 'workingDirectory') String workingDirectory,
    String prompt,
    @JsonKey(name: 'contextFiles') List<String> contextFiles,
    @JsonKey(name: 'acceptanceCriteria') List<String>? acceptanceCriteria,
    TDDInfo? tdd,
    TaskExecution? execution,
    TaskResult? result,
    TaskRollback? rollback,
    @JsonKey(name: 'structuralWarning')
    StructuralChangeWarning? structuralWarning,
    String created,
    String? updated,
  });

  $TDDInfoCopyWith<$Res>? get tdd;
  $TaskExecutionCopyWith<$Res>? get execution;
  $TaskResultCopyWith<$Res>? get result;
  $TaskRollbackCopyWith<$Res>? get rollback;
  $StructuralChangeWarningCopyWith<$Res>? get structuralWarning;
}

/// @nodoc
class _$TaskCopyWithImpl<$Res, $Val extends Task>
    implements $TaskCopyWith<$Res> {
  _$TaskCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Task
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? issueId = null,
    Object? problemId = null,
    Object? title = null,
    Object? status = null,
    Object? repo = null,
    Object? workingDirectory = null,
    Object? prompt = null,
    Object? contextFiles = null,
    Object? acceptanceCriteria = freezed,
    Object? tdd = freezed,
    Object? execution = freezed,
    Object? result = freezed,
    Object? rollback = freezed,
    Object? structuralWarning = freezed,
    Object? created = null,
    Object? updated = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            issueId: null == issueId
                ? _value.issueId
                : issueId // ignore: cast_nullable_to_non_nullable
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
                      as TaskStatus,
            repo: null == repo
                ? _value.repo
                : repo // ignore: cast_nullable_to_non_nullable
                      as String,
            workingDirectory: null == workingDirectory
                ? _value.workingDirectory
                : workingDirectory // ignore: cast_nullable_to_non_nullable
                      as String,
            prompt: null == prompt
                ? _value.prompt
                : prompt // ignore: cast_nullable_to_non_nullable
                      as String,
            contextFiles: null == contextFiles
                ? _value.contextFiles
                : contextFiles // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            acceptanceCriteria: freezed == acceptanceCriteria
                ? _value.acceptanceCriteria
                : acceptanceCriteria // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            tdd: freezed == tdd
                ? _value.tdd
                : tdd // ignore: cast_nullable_to_non_nullable
                      as TDDInfo?,
            execution: freezed == execution
                ? _value.execution
                : execution // ignore: cast_nullable_to_non_nullable
                      as TaskExecution?,
            result: freezed == result
                ? _value.result
                : result // ignore: cast_nullable_to_non_nullable
                      as TaskResult?,
            rollback: freezed == rollback
                ? _value.rollback
                : rollback // ignore: cast_nullable_to_non_nullable
                      as TaskRollback?,
            structuralWarning: freezed == structuralWarning
                ? _value.structuralWarning
                : structuralWarning // ignore: cast_nullable_to_non_nullable
                      as StructuralChangeWarning?,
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

  /// Create a copy of Task
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TDDInfoCopyWith<$Res>? get tdd {
    if (_value.tdd == null) {
      return null;
    }

    return $TDDInfoCopyWith<$Res>(_value.tdd!, (value) {
      return _then(_value.copyWith(tdd: value) as $Val);
    });
  }

  /// Create a copy of Task
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TaskExecutionCopyWith<$Res>? get execution {
    if (_value.execution == null) {
      return null;
    }

    return $TaskExecutionCopyWith<$Res>(_value.execution!, (value) {
      return _then(_value.copyWith(execution: value) as $Val);
    });
  }

  /// Create a copy of Task
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TaskResultCopyWith<$Res>? get result {
    if (_value.result == null) {
      return null;
    }

    return $TaskResultCopyWith<$Res>(_value.result!, (value) {
      return _then(_value.copyWith(result: value) as $Val);
    });
  }

  /// Create a copy of Task
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TaskRollbackCopyWith<$Res>? get rollback {
    if (_value.rollback == null) {
      return null;
    }

    return $TaskRollbackCopyWith<$Res>(_value.rollback!, (value) {
      return _then(_value.copyWith(rollback: value) as $Val);
    });
  }

  /// Create a copy of Task
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StructuralChangeWarningCopyWith<$Res>? get structuralWarning {
    if (_value.structuralWarning == null) {
      return null;
    }

    return $StructuralChangeWarningCopyWith<$Res>(_value.structuralWarning!, (
      value,
    ) {
      return _then(_value.copyWith(structuralWarning: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TaskImplCopyWith<$Res> implements $TaskCopyWith<$Res> {
  factory _$$TaskImplCopyWith(
    _$TaskImpl value,
    $Res Function(_$TaskImpl) then,
  ) = __$$TaskImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'issueId') String issueId,
    @JsonKey(name: 'problemId') String problemId,
    String title,
    TaskStatus status,
    String repo,
    @JsonKey(name: 'workingDirectory') String workingDirectory,
    String prompt,
    @JsonKey(name: 'contextFiles') List<String> contextFiles,
    @JsonKey(name: 'acceptanceCriteria') List<String>? acceptanceCriteria,
    TDDInfo? tdd,
    TaskExecution? execution,
    TaskResult? result,
    TaskRollback? rollback,
    @JsonKey(name: 'structuralWarning')
    StructuralChangeWarning? structuralWarning,
    String created,
    String? updated,
  });

  @override
  $TDDInfoCopyWith<$Res>? get tdd;
  @override
  $TaskExecutionCopyWith<$Res>? get execution;
  @override
  $TaskResultCopyWith<$Res>? get result;
  @override
  $TaskRollbackCopyWith<$Res>? get rollback;
  @override
  $StructuralChangeWarningCopyWith<$Res>? get structuralWarning;
}

/// @nodoc
class __$$TaskImplCopyWithImpl<$Res>
    extends _$TaskCopyWithImpl<$Res, _$TaskImpl>
    implements _$$TaskImplCopyWith<$Res> {
  __$$TaskImplCopyWithImpl(_$TaskImpl _value, $Res Function(_$TaskImpl) _then)
    : super(_value, _then);

  /// Create a copy of Task
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? issueId = null,
    Object? problemId = null,
    Object? title = null,
    Object? status = null,
    Object? repo = null,
    Object? workingDirectory = null,
    Object? prompt = null,
    Object? contextFiles = null,
    Object? acceptanceCriteria = freezed,
    Object? tdd = freezed,
    Object? execution = freezed,
    Object? result = freezed,
    Object? rollback = freezed,
    Object? structuralWarning = freezed,
    Object? created = null,
    Object? updated = freezed,
  }) {
    return _then(
      _$TaskImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        issueId: null == issueId
            ? _value.issueId
            : issueId // ignore: cast_nullable_to_non_nullable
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
                  as TaskStatus,
        repo: null == repo
            ? _value.repo
            : repo // ignore: cast_nullable_to_non_nullable
                  as String,
        workingDirectory: null == workingDirectory
            ? _value.workingDirectory
            : workingDirectory // ignore: cast_nullable_to_non_nullable
                  as String,
        prompt: null == prompt
            ? _value.prompt
            : prompt // ignore: cast_nullable_to_non_nullable
                  as String,
        contextFiles: null == contextFiles
            ? _value._contextFiles
            : contextFiles // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        acceptanceCriteria: freezed == acceptanceCriteria
            ? _value._acceptanceCriteria
            : acceptanceCriteria // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        tdd: freezed == tdd
            ? _value.tdd
            : tdd // ignore: cast_nullable_to_non_nullable
                  as TDDInfo?,
        execution: freezed == execution
            ? _value.execution
            : execution // ignore: cast_nullable_to_non_nullable
                  as TaskExecution?,
        result: freezed == result
            ? _value.result
            : result // ignore: cast_nullable_to_non_nullable
                  as TaskResult?,
        rollback: freezed == rollback
            ? _value.rollback
            : rollback // ignore: cast_nullable_to_non_nullable
                  as TaskRollback?,
        structuralWarning: freezed == structuralWarning
            ? _value.structuralWarning
            : structuralWarning // ignore: cast_nullable_to_non_nullable
                  as StructuralChangeWarning?,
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
class _$TaskImpl implements _Task {
  const _$TaskImpl({
    required this.id,
    @JsonKey(name: 'issueId') required this.issueId,
    @JsonKey(name: 'problemId') required this.problemId,
    required this.title,
    required this.status,
    required this.repo,
    @JsonKey(name: 'workingDirectory') required this.workingDirectory,
    required this.prompt,
    @JsonKey(name: 'contextFiles') final List<String> contextFiles = const [],
    @JsonKey(name: 'acceptanceCriteria') final List<String>? acceptanceCriteria,
    this.tdd,
    this.execution,
    this.result,
    this.rollback,
    @JsonKey(name: 'structuralWarning') this.structuralWarning,
    required this.created,
    this.updated,
  }) : _contextFiles = contextFiles,
       _acceptanceCriteria = acceptanceCriteria;

  factory _$TaskImpl.fromJson(Map<String, dynamic> json) =>
      _$$TaskImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'issueId')
  final String issueId;
  @override
  @JsonKey(name: 'problemId')
  final String problemId;
  @override
  final String title;
  @override
  final TaskStatus status;
  @override
  final String repo;
  @override
  @JsonKey(name: 'workingDirectory')
  final String workingDirectory;
  @override
  final String prompt;
  final List<String> _contextFiles;
  @override
  @JsonKey(name: 'contextFiles')
  List<String> get contextFiles {
    if (_contextFiles is EqualUnmodifiableListView) return _contextFiles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_contextFiles);
  }

  final List<String>? _acceptanceCriteria;
  @override
  @JsonKey(name: 'acceptanceCriteria')
  List<String>? get acceptanceCriteria {
    final value = _acceptanceCriteria;
    if (value == null) return null;
    if (_acceptanceCriteria is EqualUnmodifiableListView)
      return _acceptanceCriteria;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final TDDInfo? tdd;
  @override
  final TaskExecution? execution;
  @override
  final TaskResult? result;
  @override
  final TaskRollback? rollback;
  @override
  @JsonKey(name: 'structuralWarning')
  final StructuralChangeWarning? structuralWarning;
  @override
  final String created;
  @override
  final String? updated;

  @override
  String toString() {
    return 'Task(id: $id, issueId: $issueId, problemId: $problemId, title: $title, status: $status, repo: $repo, workingDirectory: $workingDirectory, prompt: $prompt, contextFiles: $contextFiles, acceptanceCriteria: $acceptanceCriteria, tdd: $tdd, execution: $execution, result: $result, rollback: $rollback, structuralWarning: $structuralWarning, created: $created, updated: $updated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.issueId, issueId) || other.issueId == issueId) &&
            (identical(other.problemId, problemId) ||
                other.problemId == problemId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.repo, repo) || other.repo == repo) &&
            (identical(other.workingDirectory, workingDirectory) ||
                other.workingDirectory == workingDirectory) &&
            (identical(other.prompt, prompt) || other.prompt == prompt) &&
            const DeepCollectionEquality().equals(
              other._contextFiles,
              _contextFiles,
            ) &&
            const DeepCollectionEquality().equals(
              other._acceptanceCriteria,
              _acceptanceCriteria,
            ) &&
            (identical(other.tdd, tdd) || other.tdd == tdd) &&
            (identical(other.execution, execution) ||
                other.execution == execution) &&
            (identical(other.result, result) || other.result == result) &&
            (identical(other.rollback, rollback) ||
                other.rollback == rollback) &&
            (identical(other.structuralWarning, structuralWarning) ||
                other.structuralWarning == structuralWarning) &&
            (identical(other.created, created) || other.created == created) &&
            (identical(other.updated, updated) || other.updated == updated));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    issueId,
    problemId,
    title,
    status,
    repo,
    workingDirectory,
    prompt,
    const DeepCollectionEquality().hash(_contextFiles),
    const DeepCollectionEquality().hash(_acceptanceCriteria),
    tdd,
    execution,
    result,
    rollback,
    structuralWarning,
    created,
    updated,
  );

  /// Create a copy of Task
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskImplCopyWith<_$TaskImpl> get copyWith =>
      __$$TaskImplCopyWithImpl<_$TaskImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TaskImplToJson(this);
  }
}

abstract class _Task implements Task {
  const factory _Task({
    required final String id,
    @JsonKey(name: 'issueId') required final String issueId,
    @JsonKey(name: 'problemId') required final String problemId,
    required final String title,
    required final TaskStatus status,
    required final String repo,
    @JsonKey(name: 'workingDirectory') required final String workingDirectory,
    required final String prompt,
    @JsonKey(name: 'contextFiles') final List<String> contextFiles,
    @JsonKey(name: 'acceptanceCriteria') final List<String>? acceptanceCriteria,
    final TDDInfo? tdd,
    final TaskExecution? execution,
    final TaskResult? result,
    final TaskRollback? rollback,
    @JsonKey(name: 'structuralWarning')
    final StructuralChangeWarning? structuralWarning,
    required final String created,
    final String? updated,
  }) = _$TaskImpl;

  factory _Task.fromJson(Map<String, dynamic> json) = _$TaskImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'issueId')
  String get issueId;
  @override
  @JsonKey(name: 'problemId')
  String get problemId;
  @override
  String get title;
  @override
  TaskStatus get status;
  @override
  String get repo;
  @override
  @JsonKey(name: 'workingDirectory')
  String get workingDirectory;
  @override
  String get prompt;
  @override
  @JsonKey(name: 'contextFiles')
  List<String> get contextFiles;
  @override
  @JsonKey(name: 'acceptanceCriteria')
  List<String>? get acceptanceCriteria;
  @override
  TDDInfo? get tdd;
  @override
  TaskExecution? get execution;
  @override
  TaskResult? get result;
  @override
  TaskRollback? get rollback;
  @override
  @JsonKey(name: 'structuralWarning')
  StructuralChangeWarning? get structuralWarning;
  @override
  String get created;
  @override
  String? get updated;

  /// Create a copy of Task
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaskImplCopyWith<_$TaskImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
