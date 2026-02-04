// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

RepoConfig _$RepoConfigFromJson(Map<String, dynamic> json) {
  return _RepoConfig.fromJson(json);
}

/// @nodoc
mixin _$RepoConfig {
  String get path => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  RepoType get type => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'descriptionUpdated')
  String? get descriptionUpdated => throw _privateConstructorUsedError;
  @JsonKey(name: 'criticalFiles')
  List<String>? get criticalFiles => throw _privateConstructorUsedError;
  @JsonKey(name: 'testCommand')
  String? get testCommand => throw _privateConstructorUsedError;
  @JsonKey(name: 'buildCommand')
  String? get buildCommand => throw _privateConstructorUsedError;
  @JsonKey(name: 'readonly')
  bool get readonly => throw _privateConstructorUsedError;

  /// Serializes this RepoConfig to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RepoConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RepoConfigCopyWith<RepoConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RepoConfigCopyWith<$Res> {
  factory $RepoConfigCopyWith(
    RepoConfig value,
    $Res Function(RepoConfig) then,
  ) = _$RepoConfigCopyWithImpl<$Res, RepoConfig>;
  @useResult
  $Res call({
    String path,
    List<String> tags,
    RepoType type,
    String description,
    @JsonKey(name: 'descriptionUpdated') String? descriptionUpdated,
    @JsonKey(name: 'criticalFiles') List<String>? criticalFiles,
    @JsonKey(name: 'testCommand') String? testCommand,
    @JsonKey(name: 'buildCommand') String? buildCommand,
    @JsonKey(name: 'readonly') bool readonly,
  });
}

/// @nodoc
class _$RepoConfigCopyWithImpl<$Res, $Val extends RepoConfig>
    implements $RepoConfigCopyWith<$Res> {
  _$RepoConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RepoConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? path = null,
    Object? tags = null,
    Object? type = null,
    Object? description = null,
    Object? descriptionUpdated = freezed,
    Object? criticalFiles = freezed,
    Object? testCommand = freezed,
    Object? buildCommand = freezed,
    Object? readonly = null,
  }) {
    return _then(
      _value.copyWith(
            path: null == path
                ? _value.path
                : path // ignore: cast_nullable_to_non_nullable
                      as String,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as RepoType,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            descriptionUpdated: freezed == descriptionUpdated
                ? _value.descriptionUpdated
                : descriptionUpdated // ignore: cast_nullable_to_non_nullable
                      as String?,
            criticalFiles: freezed == criticalFiles
                ? _value.criticalFiles
                : criticalFiles // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            testCommand: freezed == testCommand
                ? _value.testCommand
                : testCommand // ignore: cast_nullable_to_non_nullable
                      as String?,
            buildCommand: freezed == buildCommand
                ? _value.buildCommand
                : buildCommand // ignore: cast_nullable_to_non_nullable
                      as String?,
            readonly: null == readonly
                ? _value.readonly
                : readonly // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RepoConfigImplCopyWith<$Res>
    implements $RepoConfigCopyWith<$Res> {
  factory _$$RepoConfigImplCopyWith(
    _$RepoConfigImpl value,
    $Res Function(_$RepoConfigImpl) then,
  ) = __$$RepoConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String path,
    List<String> tags,
    RepoType type,
    String description,
    @JsonKey(name: 'descriptionUpdated') String? descriptionUpdated,
    @JsonKey(name: 'criticalFiles') List<String>? criticalFiles,
    @JsonKey(name: 'testCommand') String? testCommand,
    @JsonKey(name: 'buildCommand') String? buildCommand,
    @JsonKey(name: 'readonly') bool readonly,
  });
}

/// @nodoc
class __$$RepoConfigImplCopyWithImpl<$Res>
    extends _$RepoConfigCopyWithImpl<$Res, _$RepoConfigImpl>
    implements _$$RepoConfigImplCopyWith<$Res> {
  __$$RepoConfigImplCopyWithImpl(
    _$RepoConfigImpl _value,
    $Res Function(_$RepoConfigImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RepoConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? path = null,
    Object? tags = null,
    Object? type = null,
    Object? description = null,
    Object? descriptionUpdated = freezed,
    Object? criticalFiles = freezed,
    Object? testCommand = freezed,
    Object? buildCommand = freezed,
    Object? readonly = null,
  }) {
    return _then(
      _$RepoConfigImpl(
        path: null == path
            ? _value.path
            : path // ignore: cast_nullable_to_non_nullable
                  as String,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as RepoType,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        descriptionUpdated: freezed == descriptionUpdated
            ? _value.descriptionUpdated
            : descriptionUpdated // ignore: cast_nullable_to_non_nullable
                  as String?,
        criticalFiles: freezed == criticalFiles
            ? _value._criticalFiles
            : criticalFiles // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        testCommand: freezed == testCommand
            ? _value.testCommand
            : testCommand // ignore: cast_nullable_to_non_nullable
                  as String?,
        buildCommand: freezed == buildCommand
            ? _value.buildCommand
            : buildCommand // ignore: cast_nullable_to_non_nullable
                  as String?,
        readonly: null == readonly
            ? _value.readonly
            : readonly // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RepoConfigImpl implements _RepoConfig {
  const _$RepoConfigImpl({
    required this.path,
    final List<String> tags = const [],
    this.type = RepoType.service,
    this.description = '',
    @JsonKey(name: 'descriptionUpdated') this.descriptionUpdated,
    @JsonKey(name: 'criticalFiles') final List<String>? criticalFiles,
    @JsonKey(name: 'testCommand') this.testCommand,
    @JsonKey(name: 'buildCommand') this.buildCommand,
    @JsonKey(name: 'readonly') this.readonly = false,
  }) : _tags = tags,
       _criticalFiles = criticalFiles;

  factory _$RepoConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$RepoConfigImplFromJson(json);

  @override
  final String path;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  @JsonKey()
  final RepoType type;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey(name: 'descriptionUpdated')
  final String? descriptionUpdated;
  final List<String>? _criticalFiles;
  @override
  @JsonKey(name: 'criticalFiles')
  List<String>? get criticalFiles {
    final value = _criticalFiles;
    if (value == null) return null;
    if (_criticalFiles is EqualUnmodifiableListView) return _criticalFiles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'testCommand')
  final String? testCommand;
  @override
  @JsonKey(name: 'buildCommand')
  final String? buildCommand;
  @override
  @JsonKey(name: 'readonly')
  final bool readonly;

  @override
  String toString() {
    return 'RepoConfig(path: $path, tags: $tags, type: $type, description: $description, descriptionUpdated: $descriptionUpdated, criticalFiles: $criticalFiles, testCommand: $testCommand, buildCommand: $buildCommand, readonly: $readonly)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RepoConfigImpl &&
            (identical(other.path, path) || other.path == path) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.descriptionUpdated, descriptionUpdated) ||
                other.descriptionUpdated == descriptionUpdated) &&
            const DeepCollectionEquality().equals(
              other._criticalFiles,
              _criticalFiles,
            ) &&
            (identical(other.testCommand, testCommand) ||
                other.testCommand == testCommand) &&
            (identical(other.buildCommand, buildCommand) ||
                other.buildCommand == buildCommand) &&
            (identical(other.readonly, readonly) ||
                other.readonly == readonly));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    path,
    const DeepCollectionEquality().hash(_tags),
    type,
    description,
    descriptionUpdated,
    const DeepCollectionEquality().hash(_criticalFiles),
    testCommand,
    buildCommand,
    readonly,
  );

  /// Create a copy of RepoConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RepoConfigImplCopyWith<_$RepoConfigImpl> get copyWith =>
      __$$RepoConfigImplCopyWithImpl<_$RepoConfigImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RepoConfigImplToJson(this);
  }
}

abstract class _RepoConfig implements RepoConfig {
  const factory _RepoConfig({
    required final String path,
    final List<String> tags,
    final RepoType type,
    final String description,
    @JsonKey(name: 'descriptionUpdated') final String? descriptionUpdated,
    @JsonKey(name: 'criticalFiles') final List<String>? criticalFiles,
    @JsonKey(name: 'testCommand') final String? testCommand,
    @JsonKey(name: 'buildCommand') final String? buildCommand,
    @JsonKey(name: 'readonly') final bool readonly,
  }) = _$RepoConfigImpl;

  factory _RepoConfig.fromJson(Map<String, dynamic> json) =
      _$RepoConfigImpl.fromJson;

  @override
  String get path;
  @override
  List<String> get tags;
  @override
  RepoType get type;
  @override
  String get description;
  @override
  @JsonKey(name: 'descriptionUpdated')
  String? get descriptionUpdated;
  @override
  @JsonKey(name: 'criticalFiles')
  List<String>? get criticalFiles;
  @override
  @JsonKey(name: 'testCommand')
  String? get testCommand;
  @override
  @JsonKey(name: 'buildCommand')
  String? get buildCommand;
  @override
  @JsonKey(name: 'readonly')
  bool get readonly;

  /// Create a copy of RepoConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RepoConfigImplCopyWith<_$RepoConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExecutionConfig _$ExecutionConfigFromJson(Map<String, dynamic> json) {
  return _ExecutionConfig.fromJson(json);
}

/// @nodoc
mixin _$ExecutionConfig {
  /// Enable YOLO mode (skip permissions)
  @JsonKey(name: 'yoloMode')
  bool get yoloMode => throw _privateConstructorUsedError;

  /// Run Claude in Docker sandbox
  @JsonKey(name: 'useDocker')
  bool get useDocker => throw _privateConstructorUsedError;

  /// Docker image to use (when useDocker is true)
  @JsonKey(name: 'dockerImage')
  String get dockerImage => throw _privateConstructorUsedError;

  /// Path to MCP config file
  @JsonKey(name: 'mcpConfigPath')
  String? get mcpConfigPath => throw _privateConstructorUsedError;

  /// Network mode for Docker (none, host, bridge)
  @JsonKey(name: 'networkMode')
  String get networkMode => throw _privateConstructorUsedError;

  /// Timeout in seconds (0 = no timeout)
  @JsonKey(name: 'timeoutSeconds')
  int get timeoutSeconds => throw _privateConstructorUsedError;

  /// Serializes this ExecutionConfig to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExecutionConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExecutionConfigCopyWith<ExecutionConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExecutionConfigCopyWith<$Res> {
  factory $ExecutionConfigCopyWith(
    ExecutionConfig value,
    $Res Function(ExecutionConfig) then,
  ) = _$ExecutionConfigCopyWithImpl<$Res, ExecutionConfig>;
  @useResult
  $Res call({
    @JsonKey(name: 'yoloMode') bool yoloMode,
    @JsonKey(name: 'useDocker') bool useDocker,
    @JsonKey(name: 'dockerImage') String dockerImage,
    @JsonKey(name: 'mcpConfigPath') String? mcpConfigPath,
    @JsonKey(name: 'networkMode') String networkMode,
    @JsonKey(name: 'timeoutSeconds') int timeoutSeconds,
  });
}

/// @nodoc
class _$ExecutionConfigCopyWithImpl<$Res, $Val extends ExecutionConfig>
    implements $ExecutionConfigCopyWith<$Res> {
  _$ExecutionConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExecutionConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? yoloMode = null,
    Object? useDocker = null,
    Object? dockerImage = null,
    Object? mcpConfigPath = freezed,
    Object? networkMode = null,
    Object? timeoutSeconds = null,
  }) {
    return _then(
      _value.copyWith(
            yoloMode: null == yoloMode
                ? _value.yoloMode
                : yoloMode // ignore: cast_nullable_to_non_nullable
                      as bool,
            useDocker: null == useDocker
                ? _value.useDocker
                : useDocker // ignore: cast_nullable_to_non_nullable
                      as bool,
            dockerImage: null == dockerImage
                ? _value.dockerImage
                : dockerImage // ignore: cast_nullable_to_non_nullable
                      as String,
            mcpConfigPath: freezed == mcpConfigPath
                ? _value.mcpConfigPath
                : mcpConfigPath // ignore: cast_nullable_to_non_nullable
                      as String?,
            networkMode: null == networkMode
                ? _value.networkMode
                : networkMode // ignore: cast_nullable_to_non_nullable
                      as String,
            timeoutSeconds: null == timeoutSeconds
                ? _value.timeoutSeconds
                : timeoutSeconds // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExecutionConfigImplCopyWith<$Res>
    implements $ExecutionConfigCopyWith<$Res> {
  factory _$$ExecutionConfigImplCopyWith(
    _$ExecutionConfigImpl value,
    $Res Function(_$ExecutionConfigImpl) then,
  ) = __$$ExecutionConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'yoloMode') bool yoloMode,
    @JsonKey(name: 'useDocker') bool useDocker,
    @JsonKey(name: 'dockerImage') String dockerImage,
    @JsonKey(name: 'mcpConfigPath') String? mcpConfigPath,
    @JsonKey(name: 'networkMode') String networkMode,
    @JsonKey(name: 'timeoutSeconds') int timeoutSeconds,
  });
}

/// @nodoc
class __$$ExecutionConfigImplCopyWithImpl<$Res>
    extends _$ExecutionConfigCopyWithImpl<$Res, _$ExecutionConfigImpl>
    implements _$$ExecutionConfigImplCopyWith<$Res> {
  __$$ExecutionConfigImplCopyWithImpl(
    _$ExecutionConfigImpl _value,
    $Res Function(_$ExecutionConfigImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExecutionConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? yoloMode = null,
    Object? useDocker = null,
    Object? dockerImage = null,
    Object? mcpConfigPath = freezed,
    Object? networkMode = null,
    Object? timeoutSeconds = null,
  }) {
    return _then(
      _$ExecutionConfigImpl(
        yoloMode: null == yoloMode
            ? _value.yoloMode
            : yoloMode // ignore: cast_nullable_to_non_nullable
                  as bool,
        useDocker: null == useDocker
            ? _value.useDocker
            : useDocker // ignore: cast_nullable_to_non_nullable
                  as bool,
        dockerImage: null == dockerImage
            ? _value.dockerImage
            : dockerImage // ignore: cast_nullable_to_non_nullable
                  as String,
        mcpConfigPath: freezed == mcpConfigPath
            ? _value.mcpConfigPath
            : mcpConfigPath // ignore: cast_nullable_to_non_nullable
                  as String?,
        networkMode: null == networkMode
            ? _value.networkMode
            : networkMode // ignore: cast_nullable_to_non_nullable
                  as String,
        timeoutSeconds: null == timeoutSeconds
            ? _value.timeoutSeconds
            : timeoutSeconds // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExecutionConfigImpl implements _ExecutionConfig {
  const _$ExecutionConfigImpl({
    @JsonKey(name: 'yoloMode') this.yoloMode = false,
    @JsonKey(name: 'useDocker') this.useDocker = false,
    @JsonKey(name: 'dockerImage')
    this.dockerImage = 'anthropic/claude-code:latest',
    @JsonKey(name: 'mcpConfigPath') this.mcpConfigPath,
    @JsonKey(name: 'networkMode') this.networkMode = 'none',
    @JsonKey(name: 'timeoutSeconds') this.timeoutSeconds = 0,
  });

  factory _$ExecutionConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExecutionConfigImplFromJson(json);

  /// Enable YOLO mode (skip permissions)
  @override
  @JsonKey(name: 'yoloMode')
  final bool yoloMode;

  /// Run Claude in Docker sandbox
  @override
  @JsonKey(name: 'useDocker')
  final bool useDocker;

  /// Docker image to use (when useDocker is true)
  @override
  @JsonKey(name: 'dockerImage')
  final String dockerImage;

  /// Path to MCP config file
  @override
  @JsonKey(name: 'mcpConfigPath')
  final String? mcpConfigPath;

  /// Network mode for Docker (none, host, bridge)
  @override
  @JsonKey(name: 'networkMode')
  final String networkMode;

  /// Timeout in seconds (0 = no timeout)
  @override
  @JsonKey(name: 'timeoutSeconds')
  final int timeoutSeconds;

  @override
  String toString() {
    return 'ExecutionConfig(yoloMode: $yoloMode, useDocker: $useDocker, dockerImage: $dockerImage, mcpConfigPath: $mcpConfigPath, networkMode: $networkMode, timeoutSeconds: $timeoutSeconds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExecutionConfigImpl &&
            (identical(other.yoloMode, yoloMode) ||
                other.yoloMode == yoloMode) &&
            (identical(other.useDocker, useDocker) ||
                other.useDocker == useDocker) &&
            (identical(other.dockerImage, dockerImage) ||
                other.dockerImage == dockerImage) &&
            (identical(other.mcpConfigPath, mcpConfigPath) ||
                other.mcpConfigPath == mcpConfigPath) &&
            (identical(other.networkMode, networkMode) ||
                other.networkMode == networkMode) &&
            (identical(other.timeoutSeconds, timeoutSeconds) ||
                other.timeoutSeconds == timeoutSeconds));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    yoloMode,
    useDocker,
    dockerImage,
    mcpConfigPath,
    networkMode,
    timeoutSeconds,
  );

  /// Create a copy of ExecutionConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExecutionConfigImplCopyWith<_$ExecutionConfigImpl> get copyWith =>
      __$$ExecutionConfigImplCopyWithImpl<_$ExecutionConfigImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ExecutionConfigImplToJson(this);
  }
}

abstract class _ExecutionConfig implements ExecutionConfig {
  const factory _ExecutionConfig({
    @JsonKey(name: 'yoloMode') final bool yoloMode,
    @JsonKey(name: 'useDocker') final bool useDocker,
    @JsonKey(name: 'dockerImage') final String dockerImage,
    @JsonKey(name: 'mcpConfigPath') final String? mcpConfigPath,
    @JsonKey(name: 'networkMode') final String networkMode,
    @JsonKey(name: 'timeoutSeconds') final int timeoutSeconds,
  }) = _$ExecutionConfigImpl;

  factory _ExecutionConfig.fromJson(Map<String, dynamic> json) =
      _$ExecutionConfigImpl.fromJson;

  /// Enable YOLO mode (skip permissions)
  @override
  @JsonKey(name: 'yoloMode')
  bool get yoloMode;

  /// Run Claude in Docker sandbox
  @override
  @JsonKey(name: 'useDocker')
  bool get useDocker;

  /// Docker image to use (when useDocker is true)
  @override
  @JsonKey(name: 'dockerImage')
  String get dockerImage;

  /// Path to MCP config file
  @override
  @JsonKey(name: 'mcpConfigPath')
  String? get mcpConfigPath;

  /// Network mode for Docker (none, host, bridge)
  @override
  @JsonKey(name: 'networkMode')
  String get networkMode;

  /// Timeout in seconds (0 = no timeout)
  @override
  @JsonKey(name: 'timeoutSeconds')
  int get timeoutSeconds;

  /// Create a copy of ExecutionConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExecutionConfigImplCopyWith<_$ExecutionConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CheckpointConfig _$CheckpointConfigFromJson(Map<String, dynamic> json) {
  return _CheckpointConfig.fromJson(json);
}

/// @nodoc
mixin _$CheckpointConfig {
  String get stage => throw _privateConstructorUsedError;
  @JsonKey(name: 'requireApproval')
  bool get requireApproval => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get trigger => throw _privateConstructorUsedError;
  @JsonKey(name: 'showWarning')
  bool get showWarning => throw _privateConstructorUsedError;
  String? get condition => throw _privateConstructorUsedError;
  List<String>? get roles => throw _privateConstructorUsedError;

  /// Serializes this CheckpointConfig to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CheckpointConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CheckpointConfigCopyWith<CheckpointConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckpointConfigCopyWith<$Res> {
  factory $CheckpointConfigCopyWith(
    CheckpointConfig value,
    $Res Function(CheckpointConfig) then,
  ) = _$CheckpointConfigCopyWithImpl<$Res, CheckpointConfig>;
  @useResult
  $Res call({
    String stage,
    @JsonKey(name: 'requireApproval') bool requireApproval,
    String? description,
    String? trigger,
    @JsonKey(name: 'showWarning') bool showWarning,
    String? condition,
    List<String>? roles,
  });
}

/// @nodoc
class _$CheckpointConfigCopyWithImpl<$Res, $Val extends CheckpointConfig>
    implements $CheckpointConfigCopyWith<$Res> {
  _$CheckpointConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CheckpointConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? stage = null,
    Object? requireApproval = null,
    Object? description = freezed,
    Object? trigger = freezed,
    Object? showWarning = null,
    Object? condition = freezed,
    Object? roles = freezed,
  }) {
    return _then(
      _value.copyWith(
            stage: null == stage
                ? _value.stage
                : stage // ignore: cast_nullable_to_non_nullable
                      as String,
            requireApproval: null == requireApproval
                ? _value.requireApproval
                : requireApproval // ignore: cast_nullable_to_non_nullable
                      as bool,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            trigger: freezed == trigger
                ? _value.trigger
                : trigger // ignore: cast_nullable_to_non_nullable
                      as String?,
            showWarning: null == showWarning
                ? _value.showWarning
                : showWarning // ignore: cast_nullable_to_non_nullable
                      as bool,
            condition: freezed == condition
                ? _value.condition
                : condition // ignore: cast_nullable_to_non_nullable
                      as String?,
            roles: freezed == roles
                ? _value.roles
                : roles // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CheckpointConfigImplCopyWith<$Res>
    implements $CheckpointConfigCopyWith<$Res> {
  factory _$$CheckpointConfigImplCopyWith(
    _$CheckpointConfigImpl value,
    $Res Function(_$CheckpointConfigImpl) then,
  ) = __$$CheckpointConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String stage,
    @JsonKey(name: 'requireApproval') bool requireApproval,
    String? description,
    String? trigger,
    @JsonKey(name: 'showWarning') bool showWarning,
    String? condition,
    List<String>? roles,
  });
}

/// @nodoc
class __$$CheckpointConfigImplCopyWithImpl<$Res>
    extends _$CheckpointConfigCopyWithImpl<$Res, _$CheckpointConfigImpl>
    implements _$$CheckpointConfigImplCopyWith<$Res> {
  __$$CheckpointConfigImplCopyWithImpl(
    _$CheckpointConfigImpl _value,
    $Res Function(_$CheckpointConfigImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CheckpointConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? stage = null,
    Object? requireApproval = null,
    Object? description = freezed,
    Object? trigger = freezed,
    Object? showWarning = null,
    Object? condition = freezed,
    Object? roles = freezed,
  }) {
    return _then(
      _$CheckpointConfigImpl(
        stage: null == stage
            ? _value.stage
            : stage // ignore: cast_nullable_to_non_nullable
                  as String,
        requireApproval: null == requireApproval
            ? _value.requireApproval
            : requireApproval // ignore: cast_nullable_to_non_nullable
                  as bool,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        trigger: freezed == trigger
            ? _value.trigger
            : trigger // ignore: cast_nullable_to_non_nullable
                  as String?,
        showWarning: null == showWarning
            ? _value.showWarning
            : showWarning // ignore: cast_nullable_to_non_nullable
                  as bool,
        condition: freezed == condition
            ? _value.condition
            : condition // ignore: cast_nullable_to_non_nullable
                  as String?,
        roles: freezed == roles
            ? _value._roles
            : roles // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CheckpointConfigImpl implements _CheckpointConfig {
  const _$CheckpointConfigImpl({
    required this.stage,
    @JsonKey(name: 'requireApproval') this.requireApproval = false,
    this.description,
    this.trigger,
    @JsonKey(name: 'showWarning') this.showWarning = false,
    this.condition,
    final List<String>? roles,
  }) : _roles = roles;

  factory _$CheckpointConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$CheckpointConfigImplFromJson(json);

  @override
  final String stage;
  @override
  @JsonKey(name: 'requireApproval')
  final bool requireApproval;
  @override
  final String? description;
  @override
  final String? trigger;
  @override
  @JsonKey(name: 'showWarning')
  final bool showWarning;
  @override
  final String? condition;
  final List<String>? _roles;
  @override
  List<String>? get roles {
    final value = _roles;
    if (value == null) return null;
    if (_roles is EqualUnmodifiableListView) return _roles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'CheckpointConfig(stage: $stage, requireApproval: $requireApproval, description: $description, trigger: $trigger, showWarning: $showWarning, condition: $condition, roles: $roles)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckpointConfigImpl &&
            (identical(other.stage, stage) || other.stage == stage) &&
            (identical(other.requireApproval, requireApproval) ||
                other.requireApproval == requireApproval) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.trigger, trigger) || other.trigger == trigger) &&
            (identical(other.showWarning, showWarning) ||
                other.showWarning == showWarning) &&
            (identical(other.condition, condition) ||
                other.condition == condition) &&
            const DeepCollectionEquality().equals(other._roles, _roles));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    stage,
    requireApproval,
    description,
    trigger,
    showWarning,
    condition,
    const DeepCollectionEquality().hash(_roles),
  );

  /// Create a copy of CheckpointConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckpointConfigImplCopyWith<_$CheckpointConfigImpl> get copyWith =>
      __$$CheckpointConfigImplCopyWithImpl<_$CheckpointConfigImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CheckpointConfigImplToJson(this);
  }
}

abstract class _CheckpointConfig implements CheckpointConfig {
  const factory _CheckpointConfig({
    required final String stage,
    @JsonKey(name: 'requireApproval') final bool requireApproval,
    final String? description,
    final String? trigger,
    @JsonKey(name: 'showWarning') final bool showWarning,
    final String? condition,
    final List<String>? roles,
  }) = _$CheckpointConfigImpl;

  factory _CheckpointConfig.fromJson(Map<String, dynamic> json) =
      _$CheckpointConfigImpl.fromJson;

  @override
  String get stage;
  @override
  @JsonKey(name: 'requireApproval')
  bool get requireApproval;
  @override
  String? get description;
  @override
  String? get trigger;
  @override
  @JsonKey(name: 'showWarning')
  bool get showWarning;
  @override
  String? get condition;
  @override
  List<String>? get roles;

  /// Create a copy of CheckpointConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CheckpointConfigImplCopyWith<_$CheckpointConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

KanbanConfig _$KanbanConfigFromJson(Map<String, dynamic> json) {
  return _KanbanConfig.fromJson(json);
}

/// @nodoc
mixin _$KanbanConfig {
  String get version => throw _privateConstructorUsedError;
  @JsonKey(name: 'projectName')
  String get projectName => throw _privateConstructorUsedError;
  Map<String, RepoConfig> get repos => throw _privateConstructorUsedError;
  List<CheckpointConfig> get checkpoints => throw _privateConstructorUsedError;
  @JsonKey(name: 'kanbanColumns')
  List<String> get kanbanColumns => throw _privateConstructorUsedError;
  @JsonKey(name: 'defaultAgent')
  String get defaultAgent => throw _privateConstructorUsedError;

  /// Execution configuration for Claude terminal
  @JsonKey(name: 'execution')
  ExecutionConfig get execution => throw _privateConstructorUsedError;

  /// Serializes this KanbanConfig to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of KanbanConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $KanbanConfigCopyWith<KanbanConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KanbanConfigCopyWith<$Res> {
  factory $KanbanConfigCopyWith(
    KanbanConfig value,
    $Res Function(KanbanConfig) then,
  ) = _$KanbanConfigCopyWithImpl<$Res, KanbanConfig>;
  @useResult
  $Res call({
    String version,
    @JsonKey(name: 'projectName') String projectName,
    Map<String, RepoConfig> repos,
    List<CheckpointConfig> checkpoints,
    @JsonKey(name: 'kanbanColumns') List<String> kanbanColumns,
    @JsonKey(name: 'defaultAgent') String defaultAgent,
    @JsonKey(name: 'execution') ExecutionConfig execution,
  });

  $ExecutionConfigCopyWith<$Res> get execution;
}

/// @nodoc
class _$KanbanConfigCopyWithImpl<$Res, $Val extends KanbanConfig>
    implements $KanbanConfigCopyWith<$Res> {
  _$KanbanConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of KanbanConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? version = null,
    Object? projectName = null,
    Object? repos = null,
    Object? checkpoints = null,
    Object? kanbanColumns = null,
    Object? defaultAgent = null,
    Object? execution = null,
  }) {
    return _then(
      _value.copyWith(
            version: null == version
                ? _value.version
                : version // ignore: cast_nullable_to_non_nullable
                      as String,
            projectName: null == projectName
                ? _value.projectName
                : projectName // ignore: cast_nullable_to_non_nullable
                      as String,
            repos: null == repos
                ? _value.repos
                : repos // ignore: cast_nullable_to_non_nullable
                      as Map<String, RepoConfig>,
            checkpoints: null == checkpoints
                ? _value.checkpoints
                : checkpoints // ignore: cast_nullable_to_non_nullable
                      as List<CheckpointConfig>,
            kanbanColumns: null == kanbanColumns
                ? _value.kanbanColumns
                : kanbanColumns // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            defaultAgent: null == defaultAgent
                ? _value.defaultAgent
                : defaultAgent // ignore: cast_nullable_to_non_nullable
                      as String,
            execution: null == execution
                ? _value.execution
                : execution // ignore: cast_nullable_to_non_nullable
                      as ExecutionConfig,
          )
          as $Val,
    );
  }

  /// Create a copy of KanbanConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ExecutionConfigCopyWith<$Res> get execution {
    return $ExecutionConfigCopyWith<$Res>(_value.execution, (value) {
      return _then(_value.copyWith(execution: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$KanbanConfigImplCopyWith<$Res>
    implements $KanbanConfigCopyWith<$Res> {
  factory _$$KanbanConfigImplCopyWith(
    _$KanbanConfigImpl value,
    $Res Function(_$KanbanConfigImpl) then,
  ) = __$$KanbanConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String version,
    @JsonKey(name: 'projectName') String projectName,
    Map<String, RepoConfig> repos,
    List<CheckpointConfig> checkpoints,
    @JsonKey(name: 'kanbanColumns') List<String> kanbanColumns,
    @JsonKey(name: 'defaultAgent') String defaultAgent,
    @JsonKey(name: 'execution') ExecutionConfig execution,
  });

  @override
  $ExecutionConfigCopyWith<$Res> get execution;
}

/// @nodoc
class __$$KanbanConfigImplCopyWithImpl<$Res>
    extends _$KanbanConfigCopyWithImpl<$Res, _$KanbanConfigImpl>
    implements _$$KanbanConfigImplCopyWith<$Res> {
  __$$KanbanConfigImplCopyWithImpl(
    _$KanbanConfigImpl _value,
    $Res Function(_$KanbanConfigImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of KanbanConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? version = null,
    Object? projectName = null,
    Object? repos = null,
    Object? checkpoints = null,
    Object? kanbanColumns = null,
    Object? defaultAgent = null,
    Object? execution = null,
  }) {
    return _then(
      _$KanbanConfigImpl(
        version: null == version
            ? _value.version
            : version // ignore: cast_nullable_to_non_nullable
                  as String,
        projectName: null == projectName
            ? _value.projectName
            : projectName // ignore: cast_nullable_to_non_nullable
                  as String,
        repos: null == repos
            ? _value._repos
            : repos // ignore: cast_nullable_to_non_nullable
                  as Map<String, RepoConfig>,
        checkpoints: null == checkpoints
            ? _value._checkpoints
            : checkpoints // ignore: cast_nullable_to_non_nullable
                  as List<CheckpointConfig>,
        kanbanColumns: null == kanbanColumns
            ? _value._kanbanColumns
            : kanbanColumns // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        defaultAgent: null == defaultAgent
            ? _value.defaultAgent
            : defaultAgent // ignore: cast_nullable_to_non_nullable
                  as String,
        execution: null == execution
            ? _value.execution
            : execution // ignore: cast_nullable_to_non_nullable
                  as ExecutionConfig,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$KanbanConfigImpl implements _KanbanConfig {
  const _$KanbanConfigImpl({
    this.version = '1.0.0',
    @JsonKey(name: 'projectName') this.projectName = '',
    final Map<String, RepoConfig> repos = const {},
    final List<CheckpointConfig> checkpoints = const [],
    @JsonKey(name: 'kanbanColumns')
    final List<String> kanbanColumns = const [
      'Backlog',
      'Todo',
      'In Progress',
      'Review',
      'Done',
    ],
    @JsonKey(name: 'defaultAgent') this.defaultAgent = 'claude-code',
    @JsonKey(name: 'execution') this.execution = const ExecutionConfig(),
  }) : _repos = repos,
       _checkpoints = checkpoints,
       _kanbanColumns = kanbanColumns;

  factory _$KanbanConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$KanbanConfigImplFromJson(json);

  @override
  @JsonKey()
  final String version;
  @override
  @JsonKey(name: 'projectName')
  final String projectName;
  final Map<String, RepoConfig> _repos;
  @override
  @JsonKey()
  Map<String, RepoConfig> get repos {
    if (_repos is EqualUnmodifiableMapView) return _repos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_repos);
  }

  final List<CheckpointConfig> _checkpoints;
  @override
  @JsonKey()
  List<CheckpointConfig> get checkpoints {
    if (_checkpoints is EqualUnmodifiableListView) return _checkpoints;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_checkpoints);
  }

  final List<String> _kanbanColumns;
  @override
  @JsonKey(name: 'kanbanColumns')
  List<String> get kanbanColumns {
    if (_kanbanColumns is EqualUnmodifiableListView) return _kanbanColumns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_kanbanColumns);
  }

  @override
  @JsonKey(name: 'defaultAgent')
  final String defaultAgent;

  /// Execution configuration for Claude terminal
  @override
  @JsonKey(name: 'execution')
  final ExecutionConfig execution;

  @override
  String toString() {
    return 'KanbanConfig(version: $version, projectName: $projectName, repos: $repos, checkpoints: $checkpoints, kanbanColumns: $kanbanColumns, defaultAgent: $defaultAgent, execution: $execution)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KanbanConfigImpl &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName) &&
            const DeepCollectionEquality().equals(other._repos, _repos) &&
            const DeepCollectionEquality().equals(
              other._checkpoints,
              _checkpoints,
            ) &&
            const DeepCollectionEquality().equals(
              other._kanbanColumns,
              _kanbanColumns,
            ) &&
            (identical(other.defaultAgent, defaultAgent) ||
                other.defaultAgent == defaultAgent) &&
            (identical(other.execution, execution) ||
                other.execution == execution));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    version,
    projectName,
    const DeepCollectionEquality().hash(_repos),
    const DeepCollectionEquality().hash(_checkpoints),
    const DeepCollectionEquality().hash(_kanbanColumns),
    defaultAgent,
    execution,
  );

  /// Create a copy of KanbanConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$KanbanConfigImplCopyWith<_$KanbanConfigImpl> get copyWith =>
      __$$KanbanConfigImplCopyWithImpl<_$KanbanConfigImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$KanbanConfigImplToJson(this);
  }
}

abstract class _KanbanConfig implements KanbanConfig {
  const factory _KanbanConfig({
    final String version,
    @JsonKey(name: 'projectName') final String projectName,
    final Map<String, RepoConfig> repos,
    final List<CheckpointConfig> checkpoints,
    @JsonKey(name: 'kanbanColumns') final List<String> kanbanColumns,
    @JsonKey(name: 'defaultAgent') final String defaultAgent,
    @JsonKey(name: 'execution') final ExecutionConfig execution,
  }) = _$KanbanConfigImpl;

  factory _KanbanConfig.fromJson(Map<String, dynamic> json) =
      _$KanbanConfigImpl.fromJson;

  @override
  String get version;
  @override
  @JsonKey(name: 'projectName')
  String get projectName;
  @override
  Map<String, RepoConfig> get repos;
  @override
  List<CheckpointConfig> get checkpoints;
  @override
  @JsonKey(name: 'kanbanColumns')
  List<String> get kanbanColumns;
  @override
  @JsonKey(name: 'defaultAgent')
  String get defaultAgent;

  /// Execution configuration for Claude terminal
  @override
  @JsonKey(name: 'execution')
  ExecutionConfig get execution;

  /// Create a copy of KanbanConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$KanbanConfigImplCopyWith<_$KanbanConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
