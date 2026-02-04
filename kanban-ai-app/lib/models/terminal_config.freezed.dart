// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'terminal_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TerminalConfig _$TerminalConfigFromJson(Map<String, dynamic> json) {
  return _TerminalConfig.fromJson(json);
}

/// @nodoc
mixin _$TerminalConfig {
  /// Unique session ID (e.g., "problem-P001", "task-T001")
  String get sessionId => throw _privateConstructorUsedError;

  /// Type of session
  TerminalSessionType get sessionType => throw _privateConstructorUsedError;

  /// Associated entity ID (problemId or taskId)
  String? get entityId => throw _privateConstructorUsedError;

  /// Working directory for the process
  String get workingDirectory => throw _privateConstructorUsedError;

  /// Initial prompt to send to Claude
  String? get initialPrompt => throw _privateConstructorUsedError;

  /// Execution mode
  ExecutionMode get mode => throw _privateConstructorUsedError;

  /// Use Docker container
  bool get useDocker => throw _privateConstructorUsedError;

  /// Docker image to use (if useDocker is true)
  String? get dockerImage => throw _privateConstructorUsedError;

  /// Volume mounts for Docker
  List<VolumeMount> get volumeMounts => throw _privateConstructorUsedError;

  /// Network mode for Docker
  NetworkMode get networkMode => throw _privateConstructorUsedError;

  /// Environment variables
  Map<String, String> get environment => throw _privateConstructorUsedError;

  /// MCP config file path
  String? get mcpConfigPath => throw _privateConstructorUsedError;

  /// Timeout duration in seconds (0 = no timeout)
  int get timeoutSeconds => throw _privateConstructorUsedError;

  /// Terminal columns
  int get columns => throw _privateConstructorUsedError;

  /// Terminal rows
  int get rows => throw _privateConstructorUsedError;

  /// Scrollback buffer lines
  int get scrollbackLines => throw _privateConstructorUsedError;

  /// Serializes this TerminalConfig to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TerminalConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TerminalConfigCopyWith<TerminalConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TerminalConfigCopyWith<$Res> {
  factory $TerminalConfigCopyWith(
    TerminalConfig value,
    $Res Function(TerminalConfig) then,
  ) = _$TerminalConfigCopyWithImpl<$Res, TerminalConfig>;
  @useResult
  $Res call({
    String sessionId,
    TerminalSessionType sessionType,
    String? entityId,
    String workingDirectory,
    String? initialPrompt,
    ExecutionMode mode,
    bool useDocker,
    String? dockerImage,
    List<VolumeMount> volumeMounts,
    NetworkMode networkMode,
    Map<String, String> environment,
    String? mcpConfigPath,
    int timeoutSeconds,
    int columns,
    int rows,
    int scrollbackLines,
  });
}

/// @nodoc
class _$TerminalConfigCopyWithImpl<$Res, $Val extends TerminalConfig>
    implements $TerminalConfigCopyWith<$Res> {
  _$TerminalConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TerminalConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? sessionType = null,
    Object? entityId = freezed,
    Object? workingDirectory = null,
    Object? initialPrompt = freezed,
    Object? mode = null,
    Object? useDocker = null,
    Object? dockerImage = freezed,
    Object? volumeMounts = null,
    Object? networkMode = null,
    Object? environment = null,
    Object? mcpConfigPath = freezed,
    Object? timeoutSeconds = null,
    Object? columns = null,
    Object? rows = null,
    Object? scrollbackLines = null,
  }) {
    return _then(
      _value.copyWith(
            sessionId: null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                      as String,
            sessionType: null == sessionType
                ? _value.sessionType
                : sessionType // ignore: cast_nullable_to_non_nullable
                      as TerminalSessionType,
            entityId: freezed == entityId
                ? _value.entityId
                : entityId // ignore: cast_nullable_to_non_nullable
                      as String?,
            workingDirectory: null == workingDirectory
                ? _value.workingDirectory
                : workingDirectory // ignore: cast_nullable_to_non_nullable
                      as String,
            initialPrompt: freezed == initialPrompt
                ? _value.initialPrompt
                : initialPrompt // ignore: cast_nullable_to_non_nullable
                      as String?,
            mode: null == mode
                ? _value.mode
                : mode // ignore: cast_nullable_to_non_nullable
                      as ExecutionMode,
            useDocker: null == useDocker
                ? _value.useDocker
                : useDocker // ignore: cast_nullable_to_non_nullable
                      as bool,
            dockerImage: freezed == dockerImage
                ? _value.dockerImage
                : dockerImage // ignore: cast_nullable_to_non_nullable
                      as String?,
            volumeMounts: null == volumeMounts
                ? _value.volumeMounts
                : volumeMounts // ignore: cast_nullable_to_non_nullable
                      as List<VolumeMount>,
            networkMode: null == networkMode
                ? _value.networkMode
                : networkMode // ignore: cast_nullable_to_non_nullable
                      as NetworkMode,
            environment: null == environment
                ? _value.environment
                : environment // ignore: cast_nullable_to_non_nullable
                      as Map<String, String>,
            mcpConfigPath: freezed == mcpConfigPath
                ? _value.mcpConfigPath
                : mcpConfigPath // ignore: cast_nullable_to_non_nullable
                      as String?,
            timeoutSeconds: null == timeoutSeconds
                ? _value.timeoutSeconds
                : timeoutSeconds // ignore: cast_nullable_to_non_nullable
                      as int,
            columns: null == columns
                ? _value.columns
                : columns // ignore: cast_nullable_to_non_nullable
                      as int,
            rows: null == rows
                ? _value.rows
                : rows // ignore: cast_nullable_to_non_nullable
                      as int,
            scrollbackLines: null == scrollbackLines
                ? _value.scrollbackLines
                : scrollbackLines // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TerminalConfigImplCopyWith<$Res>
    implements $TerminalConfigCopyWith<$Res> {
  factory _$$TerminalConfigImplCopyWith(
    _$TerminalConfigImpl value,
    $Res Function(_$TerminalConfigImpl) then,
  ) = __$$TerminalConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String sessionId,
    TerminalSessionType sessionType,
    String? entityId,
    String workingDirectory,
    String? initialPrompt,
    ExecutionMode mode,
    bool useDocker,
    String? dockerImage,
    List<VolumeMount> volumeMounts,
    NetworkMode networkMode,
    Map<String, String> environment,
    String? mcpConfigPath,
    int timeoutSeconds,
    int columns,
    int rows,
    int scrollbackLines,
  });
}

/// @nodoc
class __$$TerminalConfigImplCopyWithImpl<$Res>
    extends _$TerminalConfigCopyWithImpl<$Res, _$TerminalConfigImpl>
    implements _$$TerminalConfigImplCopyWith<$Res> {
  __$$TerminalConfigImplCopyWithImpl(
    _$TerminalConfigImpl _value,
    $Res Function(_$TerminalConfigImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TerminalConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? sessionType = null,
    Object? entityId = freezed,
    Object? workingDirectory = null,
    Object? initialPrompt = freezed,
    Object? mode = null,
    Object? useDocker = null,
    Object? dockerImage = freezed,
    Object? volumeMounts = null,
    Object? networkMode = null,
    Object? environment = null,
    Object? mcpConfigPath = freezed,
    Object? timeoutSeconds = null,
    Object? columns = null,
    Object? rows = null,
    Object? scrollbackLines = null,
  }) {
    return _then(
      _$TerminalConfigImpl(
        sessionId: null == sessionId
            ? _value.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as String,
        sessionType: null == sessionType
            ? _value.sessionType
            : sessionType // ignore: cast_nullable_to_non_nullable
                  as TerminalSessionType,
        entityId: freezed == entityId
            ? _value.entityId
            : entityId // ignore: cast_nullable_to_non_nullable
                  as String?,
        workingDirectory: null == workingDirectory
            ? _value.workingDirectory
            : workingDirectory // ignore: cast_nullable_to_non_nullable
                  as String,
        initialPrompt: freezed == initialPrompt
            ? _value.initialPrompt
            : initialPrompt // ignore: cast_nullable_to_non_nullable
                  as String?,
        mode: null == mode
            ? _value.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as ExecutionMode,
        useDocker: null == useDocker
            ? _value.useDocker
            : useDocker // ignore: cast_nullable_to_non_nullable
                  as bool,
        dockerImage: freezed == dockerImage
            ? _value.dockerImage
            : dockerImage // ignore: cast_nullable_to_non_nullable
                  as String?,
        volumeMounts: null == volumeMounts
            ? _value._volumeMounts
            : volumeMounts // ignore: cast_nullable_to_non_nullable
                  as List<VolumeMount>,
        networkMode: null == networkMode
            ? _value.networkMode
            : networkMode // ignore: cast_nullable_to_non_nullable
                  as NetworkMode,
        environment: null == environment
            ? _value._environment
            : environment // ignore: cast_nullable_to_non_nullable
                  as Map<String, String>,
        mcpConfigPath: freezed == mcpConfigPath
            ? _value.mcpConfigPath
            : mcpConfigPath // ignore: cast_nullable_to_non_nullable
                  as String?,
        timeoutSeconds: null == timeoutSeconds
            ? _value.timeoutSeconds
            : timeoutSeconds // ignore: cast_nullable_to_non_nullable
                  as int,
        columns: null == columns
            ? _value.columns
            : columns // ignore: cast_nullable_to_non_nullable
                  as int,
        rows: null == rows
            ? _value.rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as int,
        scrollbackLines: null == scrollbackLines
            ? _value.scrollbackLines
            : scrollbackLines // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TerminalConfigImpl implements _TerminalConfig {
  const _$TerminalConfigImpl({
    required this.sessionId,
    this.sessionType = TerminalSessionType.generic,
    this.entityId,
    required this.workingDirectory,
    this.initialPrompt,
    this.mode = ExecutionMode.safe,
    this.useDocker = false,
    this.dockerImage,
    final List<VolumeMount> volumeMounts = const [],
    this.networkMode = NetworkMode.bridge,
    final Map<String, String> environment = const {},
    this.mcpConfigPath,
    this.timeoutSeconds = 0,
    this.columns = 120,
    this.rows = 30,
    this.scrollbackLines = 10000,
  }) : _volumeMounts = volumeMounts,
       _environment = environment;

  factory _$TerminalConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$TerminalConfigImplFromJson(json);

  /// Unique session ID (e.g., "problem-P001", "task-T001")
  @override
  final String sessionId;

  /// Type of session
  @override
  @JsonKey()
  final TerminalSessionType sessionType;

  /// Associated entity ID (problemId or taskId)
  @override
  final String? entityId;

  /// Working directory for the process
  @override
  final String workingDirectory;

  /// Initial prompt to send to Claude
  @override
  final String? initialPrompt;

  /// Execution mode
  @override
  @JsonKey()
  final ExecutionMode mode;

  /// Use Docker container
  @override
  @JsonKey()
  final bool useDocker;

  /// Docker image to use (if useDocker is true)
  @override
  final String? dockerImage;

  /// Volume mounts for Docker
  final List<VolumeMount> _volumeMounts;

  /// Volume mounts for Docker
  @override
  @JsonKey()
  List<VolumeMount> get volumeMounts {
    if (_volumeMounts is EqualUnmodifiableListView) return _volumeMounts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_volumeMounts);
  }

  /// Network mode for Docker
  @override
  @JsonKey()
  final NetworkMode networkMode;

  /// Environment variables
  final Map<String, String> _environment;

  /// Environment variables
  @override
  @JsonKey()
  Map<String, String> get environment {
    if (_environment is EqualUnmodifiableMapView) return _environment;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_environment);
  }

  /// MCP config file path
  @override
  final String? mcpConfigPath;

  /// Timeout duration in seconds (0 = no timeout)
  @override
  @JsonKey()
  final int timeoutSeconds;

  /// Terminal columns
  @override
  @JsonKey()
  final int columns;

  /// Terminal rows
  @override
  @JsonKey()
  final int rows;

  /// Scrollback buffer lines
  @override
  @JsonKey()
  final int scrollbackLines;

  @override
  String toString() {
    return 'TerminalConfig(sessionId: $sessionId, sessionType: $sessionType, entityId: $entityId, workingDirectory: $workingDirectory, initialPrompt: $initialPrompt, mode: $mode, useDocker: $useDocker, dockerImage: $dockerImage, volumeMounts: $volumeMounts, networkMode: $networkMode, environment: $environment, mcpConfigPath: $mcpConfigPath, timeoutSeconds: $timeoutSeconds, columns: $columns, rows: $rows, scrollbackLines: $scrollbackLines)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TerminalConfigImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.sessionType, sessionType) ||
                other.sessionType == sessionType) &&
            (identical(other.entityId, entityId) ||
                other.entityId == entityId) &&
            (identical(other.workingDirectory, workingDirectory) ||
                other.workingDirectory == workingDirectory) &&
            (identical(other.initialPrompt, initialPrompt) ||
                other.initialPrompt == initialPrompt) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.useDocker, useDocker) ||
                other.useDocker == useDocker) &&
            (identical(other.dockerImage, dockerImage) ||
                other.dockerImage == dockerImage) &&
            const DeepCollectionEquality().equals(
              other._volumeMounts,
              _volumeMounts,
            ) &&
            (identical(other.networkMode, networkMode) ||
                other.networkMode == networkMode) &&
            const DeepCollectionEquality().equals(
              other._environment,
              _environment,
            ) &&
            (identical(other.mcpConfigPath, mcpConfigPath) ||
                other.mcpConfigPath == mcpConfigPath) &&
            (identical(other.timeoutSeconds, timeoutSeconds) ||
                other.timeoutSeconds == timeoutSeconds) &&
            (identical(other.columns, columns) || other.columns == columns) &&
            (identical(other.rows, rows) || other.rows == rows) &&
            (identical(other.scrollbackLines, scrollbackLines) ||
                other.scrollbackLines == scrollbackLines));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    sessionId,
    sessionType,
    entityId,
    workingDirectory,
    initialPrompt,
    mode,
    useDocker,
    dockerImage,
    const DeepCollectionEquality().hash(_volumeMounts),
    networkMode,
    const DeepCollectionEquality().hash(_environment),
    mcpConfigPath,
    timeoutSeconds,
    columns,
    rows,
    scrollbackLines,
  );

  /// Create a copy of TerminalConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TerminalConfigImplCopyWith<_$TerminalConfigImpl> get copyWith =>
      __$$TerminalConfigImplCopyWithImpl<_$TerminalConfigImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TerminalConfigImplToJson(this);
  }
}

abstract class _TerminalConfig implements TerminalConfig {
  const factory _TerminalConfig({
    required final String sessionId,
    final TerminalSessionType sessionType,
    final String? entityId,
    required final String workingDirectory,
    final String? initialPrompt,
    final ExecutionMode mode,
    final bool useDocker,
    final String? dockerImage,
    final List<VolumeMount> volumeMounts,
    final NetworkMode networkMode,
    final Map<String, String> environment,
    final String? mcpConfigPath,
    final int timeoutSeconds,
    final int columns,
    final int rows,
    final int scrollbackLines,
  }) = _$TerminalConfigImpl;

  factory _TerminalConfig.fromJson(Map<String, dynamic> json) =
      _$TerminalConfigImpl.fromJson;

  /// Unique session ID (e.g., "problem-P001", "task-T001")
  @override
  String get sessionId;

  /// Type of session
  @override
  TerminalSessionType get sessionType;

  /// Associated entity ID (problemId or taskId)
  @override
  String? get entityId;

  /// Working directory for the process
  @override
  String get workingDirectory;

  /// Initial prompt to send to Claude
  @override
  String? get initialPrompt;

  /// Execution mode
  @override
  ExecutionMode get mode;

  /// Use Docker container
  @override
  bool get useDocker;

  /// Docker image to use (if useDocker is true)
  @override
  String? get dockerImage;

  /// Volume mounts for Docker
  @override
  List<VolumeMount> get volumeMounts;

  /// Network mode for Docker
  @override
  NetworkMode get networkMode;

  /// Environment variables
  @override
  Map<String, String> get environment;

  /// MCP config file path
  @override
  String? get mcpConfigPath;

  /// Timeout duration in seconds (0 = no timeout)
  @override
  int get timeoutSeconds;

  /// Terminal columns
  @override
  int get columns;

  /// Terminal rows
  @override
  int get rows;

  /// Scrollback buffer lines
  @override
  int get scrollbackLines;

  /// Create a copy of TerminalConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TerminalConfigImplCopyWith<_$TerminalConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

VolumeMount _$VolumeMountFromJson(Map<String, dynamic> json) {
  return _VolumeMount.fromJson(json);
}

/// @nodoc
mixin _$VolumeMount {
  /// Host path
  String get hostPath => throw _privateConstructorUsedError;

  /// Container path
  String get containerPath => throw _privateConstructorUsedError;

  /// Read-only mount
  bool get readOnly => throw _privateConstructorUsedError;

  /// Serializes this VolumeMount to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VolumeMount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VolumeMountCopyWith<VolumeMount> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VolumeMountCopyWith<$Res> {
  factory $VolumeMountCopyWith(
    VolumeMount value,
    $Res Function(VolumeMount) then,
  ) = _$VolumeMountCopyWithImpl<$Res, VolumeMount>;
  @useResult
  $Res call({String hostPath, String containerPath, bool readOnly});
}

/// @nodoc
class _$VolumeMountCopyWithImpl<$Res, $Val extends VolumeMount>
    implements $VolumeMountCopyWith<$Res> {
  _$VolumeMountCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VolumeMount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hostPath = null,
    Object? containerPath = null,
    Object? readOnly = null,
  }) {
    return _then(
      _value.copyWith(
            hostPath: null == hostPath
                ? _value.hostPath
                : hostPath // ignore: cast_nullable_to_non_nullable
                      as String,
            containerPath: null == containerPath
                ? _value.containerPath
                : containerPath // ignore: cast_nullable_to_non_nullable
                      as String,
            readOnly: null == readOnly
                ? _value.readOnly
                : readOnly // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$VolumeMountImplCopyWith<$Res>
    implements $VolumeMountCopyWith<$Res> {
  factory _$$VolumeMountImplCopyWith(
    _$VolumeMountImpl value,
    $Res Function(_$VolumeMountImpl) then,
  ) = __$$VolumeMountImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String hostPath, String containerPath, bool readOnly});
}

/// @nodoc
class __$$VolumeMountImplCopyWithImpl<$Res>
    extends _$VolumeMountCopyWithImpl<$Res, _$VolumeMountImpl>
    implements _$$VolumeMountImplCopyWith<$Res> {
  __$$VolumeMountImplCopyWithImpl(
    _$VolumeMountImpl _value,
    $Res Function(_$VolumeMountImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VolumeMount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hostPath = null,
    Object? containerPath = null,
    Object? readOnly = null,
  }) {
    return _then(
      _$VolumeMountImpl(
        hostPath: null == hostPath
            ? _value.hostPath
            : hostPath // ignore: cast_nullable_to_non_nullable
                  as String,
        containerPath: null == containerPath
            ? _value.containerPath
            : containerPath // ignore: cast_nullable_to_non_nullable
                  as String,
        readOnly: null == readOnly
            ? _value.readOnly
            : readOnly // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VolumeMountImpl implements _VolumeMount {
  const _$VolumeMountImpl({
    required this.hostPath,
    required this.containerPath,
    this.readOnly = false,
  });

  factory _$VolumeMountImpl.fromJson(Map<String, dynamic> json) =>
      _$$VolumeMountImplFromJson(json);

  /// Host path
  @override
  final String hostPath;

  /// Container path
  @override
  final String containerPath;

  /// Read-only mount
  @override
  @JsonKey()
  final bool readOnly;

  @override
  String toString() {
    return 'VolumeMount(hostPath: $hostPath, containerPath: $containerPath, readOnly: $readOnly)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VolumeMountImpl &&
            (identical(other.hostPath, hostPath) ||
                other.hostPath == hostPath) &&
            (identical(other.containerPath, containerPath) ||
                other.containerPath == containerPath) &&
            (identical(other.readOnly, readOnly) ||
                other.readOnly == readOnly));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, hostPath, containerPath, readOnly);

  /// Create a copy of VolumeMount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VolumeMountImplCopyWith<_$VolumeMountImpl> get copyWith =>
      __$$VolumeMountImplCopyWithImpl<_$VolumeMountImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VolumeMountImplToJson(this);
  }
}

abstract class _VolumeMount implements VolumeMount {
  const factory _VolumeMount({
    required final String hostPath,
    required final String containerPath,
    final bool readOnly,
  }) = _$VolumeMountImpl;

  factory _VolumeMount.fromJson(Map<String, dynamic> json) =
      _$VolumeMountImpl.fromJson;

  /// Host path
  @override
  String get hostPath;

  /// Container path
  @override
  String get containerPath;

  /// Read-only mount
  @override
  bool get readOnly;

  /// Create a copy of VolumeMount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VolumeMountImplCopyWith<_$VolumeMountImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TerminalSessionState _$TerminalSessionStateFromJson(Map<String, dynamic> json) {
  return _TerminalSessionState.fromJson(json);
}

/// @nodoc
mixin _$TerminalSessionState {
  /// Terminal configuration
  TerminalConfig get config => throw _privateConstructorUsedError;

  /// Current status
  TerminalStatus get status => throw _privateConstructorUsedError;

  /// Process exit code (null if still running)
  int? get exitCode => throw _privateConstructorUsedError;

  /// Error message if failed
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Start timestamp
  String? get startedAt => throw _privateConstructorUsedError;

  /// End timestamp
  String? get completedAt => throw _privateConstructorUsedError;

  /// Serializes this TerminalSessionState to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TerminalSessionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TerminalSessionStateCopyWith<TerminalSessionState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TerminalSessionStateCopyWith<$Res> {
  factory $TerminalSessionStateCopyWith(
    TerminalSessionState value,
    $Res Function(TerminalSessionState) then,
  ) = _$TerminalSessionStateCopyWithImpl<$Res, TerminalSessionState>;
  @useResult
  $Res call({
    TerminalConfig config,
    TerminalStatus status,
    int? exitCode,
    String? errorMessage,
    String? startedAt,
    String? completedAt,
  });

  $TerminalConfigCopyWith<$Res> get config;
}

/// @nodoc
class _$TerminalSessionStateCopyWithImpl<
  $Res,
  $Val extends TerminalSessionState
>
    implements $TerminalSessionStateCopyWith<$Res> {
  _$TerminalSessionStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TerminalSessionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? config = null,
    Object? status = null,
    Object? exitCode = freezed,
    Object? errorMessage = freezed,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            config: null == config
                ? _value.config
                : config // ignore: cast_nullable_to_non_nullable
                      as TerminalConfig,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as TerminalStatus,
            exitCode: freezed == exitCode
                ? _value.exitCode
                : exitCode // ignore: cast_nullable_to_non_nullable
                      as int?,
            errorMessage: freezed == errorMessage
                ? _value.errorMessage
                : errorMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
            startedAt: freezed == startedAt
                ? _value.startedAt
                : startedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            completedAt: freezed == completedAt
                ? _value.completedAt
                : completedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of TerminalSessionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TerminalConfigCopyWith<$Res> get config {
    return $TerminalConfigCopyWith<$Res>(_value.config, (value) {
      return _then(_value.copyWith(config: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TerminalSessionStateImplCopyWith<$Res>
    implements $TerminalSessionStateCopyWith<$Res> {
  factory _$$TerminalSessionStateImplCopyWith(
    _$TerminalSessionStateImpl value,
    $Res Function(_$TerminalSessionStateImpl) then,
  ) = __$$TerminalSessionStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    TerminalConfig config,
    TerminalStatus status,
    int? exitCode,
    String? errorMessage,
    String? startedAt,
    String? completedAt,
  });

  @override
  $TerminalConfigCopyWith<$Res> get config;
}

/// @nodoc
class __$$TerminalSessionStateImplCopyWithImpl<$Res>
    extends _$TerminalSessionStateCopyWithImpl<$Res, _$TerminalSessionStateImpl>
    implements _$$TerminalSessionStateImplCopyWith<$Res> {
  __$$TerminalSessionStateImplCopyWithImpl(
    _$TerminalSessionStateImpl _value,
    $Res Function(_$TerminalSessionStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TerminalSessionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? config = null,
    Object? status = null,
    Object? exitCode = freezed,
    Object? errorMessage = freezed,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
  }) {
    return _then(
      _$TerminalSessionStateImpl(
        config: null == config
            ? _value.config
            : config // ignore: cast_nullable_to_non_nullable
                  as TerminalConfig,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as TerminalStatus,
        exitCode: freezed == exitCode
            ? _value.exitCode
            : exitCode // ignore: cast_nullable_to_non_nullable
                  as int?,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
        startedAt: freezed == startedAt
            ? _value.startedAt
            : startedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        completedAt: freezed == completedAt
            ? _value.completedAt
            : completedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TerminalSessionStateImpl implements _TerminalSessionState {
  const _$TerminalSessionStateImpl({
    required this.config,
    this.status = TerminalStatus.idle,
    this.exitCode,
    this.errorMessage,
    this.startedAt,
    this.completedAt,
  });

  factory _$TerminalSessionStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TerminalSessionStateImplFromJson(json);

  /// Terminal configuration
  @override
  final TerminalConfig config;

  /// Current status
  @override
  @JsonKey()
  final TerminalStatus status;

  /// Process exit code (null if still running)
  @override
  final int? exitCode;

  /// Error message if failed
  @override
  final String? errorMessage;

  /// Start timestamp
  @override
  final String? startedAt;

  /// End timestamp
  @override
  final String? completedAt;

  @override
  String toString() {
    return 'TerminalSessionState(config: $config, status: $status, exitCode: $exitCode, errorMessage: $errorMessage, startedAt: $startedAt, completedAt: $completedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TerminalSessionStateImpl &&
            (identical(other.config, config) || other.config == config) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.exitCode, exitCode) ||
                other.exitCode == exitCode) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    config,
    status,
    exitCode,
    errorMessage,
    startedAt,
    completedAt,
  );

  /// Create a copy of TerminalSessionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TerminalSessionStateImplCopyWith<_$TerminalSessionStateImpl>
  get copyWith =>
      __$$TerminalSessionStateImplCopyWithImpl<_$TerminalSessionStateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TerminalSessionStateImplToJson(this);
  }
}

abstract class _TerminalSessionState implements TerminalSessionState {
  const factory _TerminalSessionState({
    required final TerminalConfig config,
    final TerminalStatus status,
    final int? exitCode,
    final String? errorMessage,
    final String? startedAt,
    final String? completedAt,
  }) = _$TerminalSessionStateImpl;

  factory _TerminalSessionState.fromJson(Map<String, dynamic> json) =
      _$TerminalSessionStateImpl.fromJson;

  /// Terminal configuration
  @override
  TerminalConfig get config;

  /// Current status
  @override
  TerminalStatus get status;

  /// Process exit code (null if still running)
  @override
  int? get exitCode;

  /// Error message if failed
  @override
  String? get errorMessage;

  /// Start timestamp
  @override
  String? get startedAt;

  /// End timestamp
  @override
  String? get completedAt;

  /// Create a copy of TerminalSessionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TerminalSessionStateImplCopyWith<_$TerminalSessionStateImpl>
  get copyWith => throw _privateConstructorUsedError;
}
