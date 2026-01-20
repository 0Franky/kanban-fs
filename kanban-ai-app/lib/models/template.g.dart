// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'template.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProblemTemplateImpl _$$ProblemTemplateImplFromJson(
  Map<String, dynamic> json,
) => _$ProblemTemplateImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  category:
      $enumDecodeNullable(_$TemplateCategoryEnumMap, json['category']) ??
      TemplateCategory.custom,
  defaultType:
      $enumDecodeNullable(_$ProblemTypeEnumMap, json['defaultType']) ??
      ProblemType.bugFix,
  specTemplate: ProblemSpecTemplate.fromJson(
    json['specTemplate'] as Map<String, dynamic>,
  ),
  suggestedRepos:
      (json['suggestedRepos'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  suggestedTags:
      (json['suggestedTags'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  defaultComplexity:
      $enumDecodeNullable(_$ComplexityEnumMap, json['defaultComplexity']) ??
      Complexity.m,
  isBuiltIn: json['isBuiltIn'] as bool? ?? false,
  created: json['created'] as String?,
  updated: json['updated'] as String?,
);

Map<String, dynamic> _$$ProblemTemplateImplToJson(
  _$ProblemTemplateImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'category': _$TemplateCategoryEnumMap[instance.category]!,
  'defaultType': _$ProblemTypeEnumMap[instance.defaultType]!,
  'specTemplate': instance.specTemplate,
  'suggestedRepos': instance.suggestedRepos,
  'suggestedTags': instance.suggestedTags,
  'defaultComplexity': _$ComplexityEnumMap[instance.defaultComplexity]!,
  'isBuiltIn': instance.isBuiltIn,
  'created': instance.created,
  'updated': instance.updated,
};

const _$TemplateCategoryEnumMap = {
  TemplateCategory.authentication: 'authentication',
  TemplateCategory.database: 'database',
  TemplateCategory.integration: 'integration',
  TemplateCategory.performance: 'performance',
  TemplateCategory.security: 'security',
  TemplateCategory.uiUx: 'ui_ux',
  TemplateCategory.api: 'api',
  TemplateCategory.testing: 'testing',
  TemplateCategory.refactoring: 'refactoring',
  TemplateCategory.custom: 'custom',
};

const _$ProblemTypeEnumMap = {
  ProblemType.newImplementation: 'new_implementation',
  ProblemType.bugFix: 'bug_fix',
};

const _$ComplexityEnumMap = {
  Complexity.xs: 'XS',
  Complexity.s: 'S',
  Complexity.m: 'M',
  Complexity.l: 'L',
  Complexity.xl: 'XL',
};

_$ProblemSpecTemplateImpl _$$ProblemSpecTemplateImplFromJson(
  Map<String, dynamic> json,
) => _$ProblemSpecTemplateImpl(
  whatPlaceholder: json['whatPlaceholder'] as String? ?? '',
  expectedPlaceholder: json['expectedPlaceholder'] as String? ?? '',
  actualPlaceholder: json['actualPlaceholder'] as String? ?? '',
  acceptanceTemplates:
      (json['acceptanceTemplates'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  constraintTemplates:
      (json['constraintTemplates'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ProblemSpecTemplateImplToJson(
  _$ProblemSpecTemplateImpl instance,
) => <String, dynamic>{
  'whatPlaceholder': instance.whatPlaceholder,
  'expectedPlaceholder': instance.expectedPlaceholder,
  'actualPlaceholder': instance.actualPlaceholder,
  'acceptanceTemplates': instance.acceptanceTemplates,
  'constraintTemplates': instance.constraintTemplates,
};

_$TemplateStoreImpl _$$TemplateStoreImplFromJson(Map<String, dynamic> json) =>
    _$TemplateStoreImpl(
      templates:
          (json['templates'] as List<dynamic>?)
              ?.map((e) => ProblemTemplate.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$TemplateStoreImplToJson(_$TemplateStoreImpl instance) =>
    <String, dynamic>{'templates': instance.templates};
