// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'template.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ProblemTemplate _$ProblemTemplateFromJson(Map<String, dynamic> json) {
  return _ProblemTemplate.fromJson(json);
}

/// @nodoc
mixin _$ProblemTemplate {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  TemplateCategory get category => throw _privateConstructorUsedError;
  ProblemType get defaultType => throw _privateConstructorUsedError;
  @JsonKey(name: 'specTemplate')
  ProblemSpecTemplate get specTemplate => throw _privateConstructorUsedError;
  List<String> get suggestedRepos => throw _privateConstructorUsedError;
  List<String> get suggestedTags => throw _privateConstructorUsedError;
  Complexity get defaultComplexity => throw _privateConstructorUsedError;
  bool get isBuiltIn => throw _privateConstructorUsedError;
  String? get created => throw _privateConstructorUsedError;
  String? get updated => throw _privateConstructorUsedError;

  /// Serializes this ProblemTemplate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProblemTemplate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProblemTemplateCopyWith<ProblemTemplate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProblemTemplateCopyWith<$Res> {
  factory $ProblemTemplateCopyWith(
    ProblemTemplate value,
    $Res Function(ProblemTemplate) then,
  ) = _$ProblemTemplateCopyWithImpl<$Res, ProblemTemplate>;
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    TemplateCategory category,
    ProblemType defaultType,
    @JsonKey(name: 'specTemplate') ProblemSpecTemplate specTemplate,
    List<String> suggestedRepos,
    List<String> suggestedTags,
    Complexity defaultComplexity,
    bool isBuiltIn,
    String? created,
    String? updated,
  });

  $ProblemSpecTemplateCopyWith<$Res> get specTemplate;
}

/// @nodoc
class _$ProblemTemplateCopyWithImpl<$Res, $Val extends ProblemTemplate>
    implements $ProblemTemplateCopyWith<$Res> {
  _$ProblemTemplateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProblemTemplate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? category = null,
    Object? defaultType = null,
    Object? specTemplate = null,
    Object? suggestedRepos = null,
    Object? suggestedTags = null,
    Object? defaultComplexity = null,
    Object? isBuiltIn = null,
    Object? created = freezed,
    Object? updated = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as TemplateCategory,
            defaultType: null == defaultType
                ? _value.defaultType
                : defaultType // ignore: cast_nullable_to_non_nullable
                      as ProblemType,
            specTemplate: null == specTemplate
                ? _value.specTemplate
                : specTemplate // ignore: cast_nullable_to_non_nullable
                      as ProblemSpecTemplate,
            suggestedRepos: null == suggestedRepos
                ? _value.suggestedRepos
                : suggestedRepos // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            suggestedTags: null == suggestedTags
                ? _value.suggestedTags
                : suggestedTags // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            defaultComplexity: null == defaultComplexity
                ? _value.defaultComplexity
                : defaultComplexity // ignore: cast_nullable_to_non_nullable
                      as Complexity,
            isBuiltIn: null == isBuiltIn
                ? _value.isBuiltIn
                : isBuiltIn // ignore: cast_nullable_to_non_nullable
                      as bool,
            created: freezed == created
                ? _value.created
                : created // ignore: cast_nullable_to_non_nullable
                      as String?,
            updated: freezed == updated
                ? _value.updated
                : updated // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of ProblemTemplate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProblemSpecTemplateCopyWith<$Res> get specTemplate {
    return $ProblemSpecTemplateCopyWith<$Res>(_value.specTemplate, (value) {
      return _then(_value.copyWith(specTemplate: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ProblemTemplateImplCopyWith<$Res>
    implements $ProblemTemplateCopyWith<$Res> {
  factory _$$ProblemTemplateImplCopyWith(
    _$ProblemTemplateImpl value,
    $Res Function(_$ProblemTemplateImpl) then,
  ) = __$$ProblemTemplateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    TemplateCategory category,
    ProblemType defaultType,
    @JsonKey(name: 'specTemplate') ProblemSpecTemplate specTemplate,
    List<String> suggestedRepos,
    List<String> suggestedTags,
    Complexity defaultComplexity,
    bool isBuiltIn,
    String? created,
    String? updated,
  });

  @override
  $ProblemSpecTemplateCopyWith<$Res> get specTemplate;
}

/// @nodoc
class __$$ProblemTemplateImplCopyWithImpl<$Res>
    extends _$ProblemTemplateCopyWithImpl<$Res, _$ProblemTemplateImpl>
    implements _$$ProblemTemplateImplCopyWith<$Res> {
  __$$ProblemTemplateImplCopyWithImpl(
    _$ProblemTemplateImpl _value,
    $Res Function(_$ProblemTemplateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProblemTemplate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? category = null,
    Object? defaultType = null,
    Object? specTemplate = null,
    Object? suggestedRepos = null,
    Object? suggestedTags = null,
    Object? defaultComplexity = null,
    Object? isBuiltIn = null,
    Object? created = freezed,
    Object? updated = freezed,
  }) {
    return _then(
      _$ProblemTemplateImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as TemplateCategory,
        defaultType: null == defaultType
            ? _value.defaultType
            : defaultType // ignore: cast_nullable_to_non_nullable
                  as ProblemType,
        specTemplate: null == specTemplate
            ? _value.specTemplate
            : specTemplate // ignore: cast_nullable_to_non_nullable
                  as ProblemSpecTemplate,
        suggestedRepos: null == suggestedRepos
            ? _value._suggestedRepos
            : suggestedRepos // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        suggestedTags: null == suggestedTags
            ? _value._suggestedTags
            : suggestedTags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        defaultComplexity: null == defaultComplexity
            ? _value.defaultComplexity
            : defaultComplexity // ignore: cast_nullable_to_non_nullable
                  as Complexity,
        isBuiltIn: null == isBuiltIn
            ? _value.isBuiltIn
            : isBuiltIn // ignore: cast_nullable_to_non_nullable
                  as bool,
        created: freezed == created
            ? _value.created
            : created // ignore: cast_nullable_to_non_nullable
                  as String?,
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
class _$ProblemTemplateImpl implements _ProblemTemplate {
  const _$ProblemTemplateImpl({
    required this.id,
    required this.name,
    required this.description,
    this.category = TemplateCategory.custom,
    this.defaultType = ProblemType.bugFix,
    @JsonKey(name: 'specTemplate') required this.specTemplate,
    final List<String> suggestedRepos = const [],
    final List<String> suggestedTags = const [],
    this.defaultComplexity = Complexity.m,
    this.isBuiltIn = false,
    this.created,
    this.updated,
  }) : _suggestedRepos = suggestedRepos,
       _suggestedTags = suggestedTags;

  factory _$ProblemTemplateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProblemTemplateImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String description;
  @override
  @JsonKey()
  final TemplateCategory category;
  @override
  @JsonKey()
  final ProblemType defaultType;
  @override
  @JsonKey(name: 'specTemplate')
  final ProblemSpecTemplate specTemplate;
  final List<String> _suggestedRepos;
  @override
  @JsonKey()
  List<String> get suggestedRepos {
    if (_suggestedRepos is EqualUnmodifiableListView) return _suggestedRepos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_suggestedRepos);
  }

  final List<String> _suggestedTags;
  @override
  @JsonKey()
  List<String> get suggestedTags {
    if (_suggestedTags is EqualUnmodifiableListView) return _suggestedTags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_suggestedTags);
  }

  @override
  @JsonKey()
  final Complexity defaultComplexity;
  @override
  @JsonKey()
  final bool isBuiltIn;
  @override
  final String? created;
  @override
  final String? updated;

  @override
  String toString() {
    return 'ProblemTemplate(id: $id, name: $name, description: $description, category: $category, defaultType: $defaultType, specTemplate: $specTemplate, suggestedRepos: $suggestedRepos, suggestedTags: $suggestedTags, defaultComplexity: $defaultComplexity, isBuiltIn: $isBuiltIn, created: $created, updated: $updated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProblemTemplateImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.defaultType, defaultType) ||
                other.defaultType == defaultType) &&
            (identical(other.specTemplate, specTemplate) ||
                other.specTemplate == specTemplate) &&
            const DeepCollectionEquality().equals(
              other._suggestedRepos,
              _suggestedRepos,
            ) &&
            const DeepCollectionEquality().equals(
              other._suggestedTags,
              _suggestedTags,
            ) &&
            (identical(other.defaultComplexity, defaultComplexity) ||
                other.defaultComplexity == defaultComplexity) &&
            (identical(other.isBuiltIn, isBuiltIn) ||
                other.isBuiltIn == isBuiltIn) &&
            (identical(other.created, created) || other.created == created) &&
            (identical(other.updated, updated) || other.updated == updated));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    description,
    category,
    defaultType,
    specTemplate,
    const DeepCollectionEquality().hash(_suggestedRepos),
    const DeepCollectionEquality().hash(_suggestedTags),
    defaultComplexity,
    isBuiltIn,
    created,
    updated,
  );

  /// Create a copy of ProblemTemplate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProblemTemplateImplCopyWith<_$ProblemTemplateImpl> get copyWith =>
      __$$ProblemTemplateImplCopyWithImpl<_$ProblemTemplateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ProblemTemplateImplToJson(this);
  }
}

abstract class _ProblemTemplate implements ProblemTemplate {
  const factory _ProblemTemplate({
    required final String id,
    required final String name,
    required final String description,
    final TemplateCategory category,
    final ProblemType defaultType,
    @JsonKey(name: 'specTemplate')
    required final ProblemSpecTemplate specTemplate,
    final List<String> suggestedRepos,
    final List<String> suggestedTags,
    final Complexity defaultComplexity,
    final bool isBuiltIn,
    final String? created,
    final String? updated,
  }) = _$ProblemTemplateImpl;

  factory _ProblemTemplate.fromJson(Map<String, dynamic> json) =
      _$ProblemTemplateImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get description;
  @override
  TemplateCategory get category;
  @override
  ProblemType get defaultType;
  @override
  @JsonKey(name: 'specTemplate')
  ProblemSpecTemplate get specTemplate;
  @override
  List<String> get suggestedRepos;
  @override
  List<String> get suggestedTags;
  @override
  Complexity get defaultComplexity;
  @override
  bool get isBuiltIn;
  @override
  String? get created;
  @override
  String? get updated;

  /// Create a copy of ProblemTemplate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProblemTemplateImplCopyWith<_$ProblemTemplateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProblemSpecTemplate _$ProblemSpecTemplateFromJson(Map<String, dynamic> json) {
  return _ProblemSpecTemplate.fromJson(json);
}

/// @nodoc
mixin _$ProblemSpecTemplate {
  String get whatPlaceholder => throw _privateConstructorUsedError;
  String get expectedPlaceholder => throw _privateConstructorUsedError;
  String get actualPlaceholder => throw _privateConstructorUsedError;
  List<String> get acceptanceTemplates => throw _privateConstructorUsedError;
  List<String> get constraintTemplates => throw _privateConstructorUsedError;

  /// Serializes this ProblemSpecTemplate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProblemSpecTemplate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProblemSpecTemplateCopyWith<ProblemSpecTemplate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProblemSpecTemplateCopyWith<$Res> {
  factory $ProblemSpecTemplateCopyWith(
    ProblemSpecTemplate value,
    $Res Function(ProblemSpecTemplate) then,
  ) = _$ProblemSpecTemplateCopyWithImpl<$Res, ProblemSpecTemplate>;
  @useResult
  $Res call({
    String whatPlaceholder,
    String expectedPlaceholder,
    String actualPlaceholder,
    List<String> acceptanceTemplates,
    List<String> constraintTemplates,
  });
}

/// @nodoc
class _$ProblemSpecTemplateCopyWithImpl<$Res, $Val extends ProblemSpecTemplate>
    implements $ProblemSpecTemplateCopyWith<$Res> {
  _$ProblemSpecTemplateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProblemSpecTemplate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? whatPlaceholder = null,
    Object? expectedPlaceholder = null,
    Object? actualPlaceholder = null,
    Object? acceptanceTemplates = null,
    Object? constraintTemplates = null,
  }) {
    return _then(
      _value.copyWith(
            whatPlaceholder: null == whatPlaceholder
                ? _value.whatPlaceholder
                : whatPlaceholder // ignore: cast_nullable_to_non_nullable
                      as String,
            expectedPlaceholder: null == expectedPlaceholder
                ? _value.expectedPlaceholder
                : expectedPlaceholder // ignore: cast_nullable_to_non_nullable
                      as String,
            actualPlaceholder: null == actualPlaceholder
                ? _value.actualPlaceholder
                : actualPlaceholder // ignore: cast_nullable_to_non_nullable
                      as String,
            acceptanceTemplates: null == acceptanceTemplates
                ? _value.acceptanceTemplates
                : acceptanceTemplates // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            constraintTemplates: null == constraintTemplates
                ? _value.constraintTemplates
                : constraintTemplates // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ProblemSpecTemplateImplCopyWith<$Res>
    implements $ProblemSpecTemplateCopyWith<$Res> {
  factory _$$ProblemSpecTemplateImplCopyWith(
    _$ProblemSpecTemplateImpl value,
    $Res Function(_$ProblemSpecTemplateImpl) then,
  ) = __$$ProblemSpecTemplateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String whatPlaceholder,
    String expectedPlaceholder,
    String actualPlaceholder,
    List<String> acceptanceTemplates,
    List<String> constraintTemplates,
  });
}

/// @nodoc
class __$$ProblemSpecTemplateImplCopyWithImpl<$Res>
    extends _$ProblemSpecTemplateCopyWithImpl<$Res, _$ProblemSpecTemplateImpl>
    implements _$$ProblemSpecTemplateImplCopyWith<$Res> {
  __$$ProblemSpecTemplateImplCopyWithImpl(
    _$ProblemSpecTemplateImpl _value,
    $Res Function(_$ProblemSpecTemplateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProblemSpecTemplate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? whatPlaceholder = null,
    Object? expectedPlaceholder = null,
    Object? actualPlaceholder = null,
    Object? acceptanceTemplates = null,
    Object? constraintTemplates = null,
  }) {
    return _then(
      _$ProblemSpecTemplateImpl(
        whatPlaceholder: null == whatPlaceholder
            ? _value.whatPlaceholder
            : whatPlaceholder // ignore: cast_nullable_to_non_nullable
                  as String,
        expectedPlaceholder: null == expectedPlaceholder
            ? _value.expectedPlaceholder
            : expectedPlaceholder // ignore: cast_nullable_to_non_nullable
                  as String,
        actualPlaceholder: null == actualPlaceholder
            ? _value.actualPlaceholder
            : actualPlaceholder // ignore: cast_nullable_to_non_nullable
                  as String,
        acceptanceTemplates: null == acceptanceTemplates
            ? _value._acceptanceTemplates
            : acceptanceTemplates // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        constraintTemplates: null == constraintTemplates
            ? _value._constraintTemplates
            : constraintTemplates // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProblemSpecTemplateImpl implements _ProblemSpecTemplate {
  const _$ProblemSpecTemplateImpl({
    this.whatPlaceholder = '',
    this.expectedPlaceholder = '',
    this.actualPlaceholder = '',
    final List<String> acceptanceTemplates = const [],
    final List<String> constraintTemplates = const [],
  }) : _acceptanceTemplates = acceptanceTemplates,
       _constraintTemplates = constraintTemplates;

  factory _$ProblemSpecTemplateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProblemSpecTemplateImplFromJson(json);

  @override
  @JsonKey()
  final String whatPlaceholder;
  @override
  @JsonKey()
  final String expectedPlaceholder;
  @override
  @JsonKey()
  final String actualPlaceholder;
  final List<String> _acceptanceTemplates;
  @override
  @JsonKey()
  List<String> get acceptanceTemplates {
    if (_acceptanceTemplates is EqualUnmodifiableListView)
      return _acceptanceTemplates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_acceptanceTemplates);
  }

  final List<String> _constraintTemplates;
  @override
  @JsonKey()
  List<String> get constraintTemplates {
    if (_constraintTemplates is EqualUnmodifiableListView)
      return _constraintTemplates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_constraintTemplates);
  }

  @override
  String toString() {
    return 'ProblemSpecTemplate(whatPlaceholder: $whatPlaceholder, expectedPlaceholder: $expectedPlaceholder, actualPlaceholder: $actualPlaceholder, acceptanceTemplates: $acceptanceTemplates, constraintTemplates: $constraintTemplates)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProblemSpecTemplateImpl &&
            (identical(other.whatPlaceholder, whatPlaceholder) ||
                other.whatPlaceholder == whatPlaceholder) &&
            (identical(other.expectedPlaceholder, expectedPlaceholder) ||
                other.expectedPlaceholder == expectedPlaceholder) &&
            (identical(other.actualPlaceholder, actualPlaceholder) ||
                other.actualPlaceholder == actualPlaceholder) &&
            const DeepCollectionEquality().equals(
              other._acceptanceTemplates,
              _acceptanceTemplates,
            ) &&
            const DeepCollectionEquality().equals(
              other._constraintTemplates,
              _constraintTemplates,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    whatPlaceholder,
    expectedPlaceholder,
    actualPlaceholder,
    const DeepCollectionEquality().hash(_acceptanceTemplates),
    const DeepCollectionEquality().hash(_constraintTemplates),
  );

  /// Create a copy of ProblemSpecTemplate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProblemSpecTemplateImplCopyWith<_$ProblemSpecTemplateImpl> get copyWith =>
      __$$ProblemSpecTemplateImplCopyWithImpl<_$ProblemSpecTemplateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ProblemSpecTemplateImplToJson(this);
  }
}

abstract class _ProblemSpecTemplate implements ProblemSpecTemplate {
  const factory _ProblemSpecTemplate({
    final String whatPlaceholder,
    final String expectedPlaceholder,
    final String actualPlaceholder,
    final List<String> acceptanceTemplates,
    final List<String> constraintTemplates,
  }) = _$ProblemSpecTemplateImpl;

  factory _ProblemSpecTemplate.fromJson(Map<String, dynamic> json) =
      _$ProblemSpecTemplateImpl.fromJson;

  @override
  String get whatPlaceholder;
  @override
  String get expectedPlaceholder;
  @override
  String get actualPlaceholder;
  @override
  List<String> get acceptanceTemplates;
  @override
  List<String> get constraintTemplates;

  /// Create a copy of ProblemSpecTemplate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProblemSpecTemplateImplCopyWith<_$ProblemSpecTemplateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TemplateStore _$TemplateStoreFromJson(Map<String, dynamic> json) {
  return _TemplateStore.fromJson(json);
}

/// @nodoc
mixin _$TemplateStore {
  List<ProblemTemplate> get templates => throw _privateConstructorUsedError;

  /// Serializes this TemplateStore to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TemplateStore
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TemplateStoreCopyWith<TemplateStore> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TemplateStoreCopyWith<$Res> {
  factory $TemplateStoreCopyWith(
    TemplateStore value,
    $Res Function(TemplateStore) then,
  ) = _$TemplateStoreCopyWithImpl<$Res, TemplateStore>;
  @useResult
  $Res call({List<ProblemTemplate> templates});
}

/// @nodoc
class _$TemplateStoreCopyWithImpl<$Res, $Val extends TemplateStore>
    implements $TemplateStoreCopyWith<$Res> {
  _$TemplateStoreCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TemplateStore
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? templates = null}) {
    return _then(
      _value.copyWith(
            templates: null == templates
                ? _value.templates
                : templates // ignore: cast_nullable_to_non_nullable
                      as List<ProblemTemplate>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TemplateStoreImplCopyWith<$Res>
    implements $TemplateStoreCopyWith<$Res> {
  factory _$$TemplateStoreImplCopyWith(
    _$TemplateStoreImpl value,
    $Res Function(_$TemplateStoreImpl) then,
  ) = __$$TemplateStoreImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ProblemTemplate> templates});
}

/// @nodoc
class __$$TemplateStoreImplCopyWithImpl<$Res>
    extends _$TemplateStoreCopyWithImpl<$Res, _$TemplateStoreImpl>
    implements _$$TemplateStoreImplCopyWith<$Res> {
  __$$TemplateStoreImplCopyWithImpl(
    _$TemplateStoreImpl _value,
    $Res Function(_$TemplateStoreImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TemplateStore
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? templates = null}) {
    return _then(
      _$TemplateStoreImpl(
        templates: null == templates
            ? _value._templates
            : templates // ignore: cast_nullable_to_non_nullable
                  as List<ProblemTemplate>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TemplateStoreImpl implements _TemplateStore {
  const _$TemplateStoreImpl({final List<ProblemTemplate> templates = const []})
    : _templates = templates;

  factory _$TemplateStoreImpl.fromJson(Map<String, dynamic> json) =>
      _$$TemplateStoreImplFromJson(json);

  final List<ProblemTemplate> _templates;
  @override
  @JsonKey()
  List<ProblemTemplate> get templates {
    if (_templates is EqualUnmodifiableListView) return _templates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_templates);
  }

  @override
  String toString() {
    return 'TemplateStore(templates: $templates)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TemplateStoreImpl &&
            const DeepCollectionEquality().equals(
              other._templates,
              _templates,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_templates));

  /// Create a copy of TemplateStore
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TemplateStoreImplCopyWith<_$TemplateStoreImpl> get copyWith =>
      __$$TemplateStoreImplCopyWithImpl<_$TemplateStoreImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TemplateStoreImplToJson(this);
  }
}

abstract class _TemplateStore implements TemplateStore {
  const factory _TemplateStore({final List<ProblemTemplate> templates}) =
      _$TemplateStoreImpl;

  factory _TemplateStore.fromJson(Map<String, dynamic> json) =
      _$TemplateStoreImpl.fromJson;

  @override
  List<ProblemTemplate> get templates;

  /// Create a copy of TemplateStore
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TemplateStoreImplCopyWith<_$TemplateStoreImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
