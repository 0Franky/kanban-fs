import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban_ai/models/models.dart';

void main() {
  group('TemplateCategory', () {
    test('should have all expected values', () {
      expect(TemplateCategory.values, contains(TemplateCategory.authentication));
      expect(TemplateCategory.values, contains(TemplateCategory.database));
      expect(TemplateCategory.values, contains(TemplateCategory.integration));
      expect(TemplateCategory.values, contains(TemplateCategory.performance));
      expect(TemplateCategory.values, contains(TemplateCategory.security));
      expect(TemplateCategory.values, contains(TemplateCategory.uiUx));
      expect(TemplateCategory.values, contains(TemplateCategory.api));
      expect(TemplateCategory.values, contains(TemplateCategory.testing));
      expect(TemplateCategory.values, contains(TemplateCategory.refactoring));
      expect(TemplateCategory.values, contains(TemplateCategory.custom));
    });
  });

  group('ProblemSpecTemplate', () {
    test('should create with default values', () {
      const template = ProblemSpecTemplate();

      expect(template.whatPlaceholder, isEmpty);
      expect(template.expectedPlaceholder, isEmpty);
      expect(template.actualPlaceholder, isEmpty);
      expect(template.acceptanceTemplates, isEmpty);
      expect(template.constraintTemplates, isEmpty);
    });

    test('should create with all fields', () {
      const template = ProblemSpecTemplate(
        whatPlaceholder: 'What is the issue?',
        expectedPlaceholder: 'Expected behavior',
        actualPlaceholder: 'Actual behavior',
        acceptanceTemplates: ['Criteria 1', 'Criteria 2'],
        constraintTemplates: ['Constraint 1'],
      );

      expect(template.whatPlaceholder, 'What is the issue?');
      expect(template.expectedPlaceholder, 'Expected behavior');
      expect(template.actualPlaceholder, 'Actual behavior');
      expect(template.acceptanceTemplates, hasLength(2));
      expect(template.constraintTemplates, hasLength(1));
    });

    test('should serialize to JSON and back', () {
      const template = ProblemSpecTemplate(
        whatPlaceholder: 'What is broken?',
        expectedPlaceholder: 'Should work',
        actualPlaceholder: 'Does not work',
        acceptanceTemplates: ['Fix it', 'Test it'],
        constraintTemplates: ['No breaking changes'],
      );

      final json = template.toJson();
      final restored = ProblemSpecTemplate.fromJson(json);

      expect(restored.whatPlaceholder, template.whatPlaceholder);
      expect(restored.expectedPlaceholder, template.expectedPlaceholder);
      expect(restored.actualPlaceholder, template.actualPlaceholder);
      expect(restored.acceptanceTemplates, template.acceptanceTemplates);
      expect(restored.constraintTemplates, template.constraintTemplates);
    });
  });

  group('ProblemTemplate', () {
    test('should create with required fields', () {
      const template = ProblemTemplate(
        id: 'tpl_test',
        name: 'Test Template',
        description: 'A test template',
        specTemplate: ProblemSpecTemplate(),
      );

      expect(template.id, 'tpl_test');
      expect(template.name, 'Test Template');
      expect(template.description, 'A test template');
      expect(template.category, TemplateCategory.custom);
      expect(template.defaultType, ProblemType.bugFix);
      expect(template.defaultComplexity, Complexity.m);
      expect(template.isBuiltIn, false);
    });

    test('should create with all fields', () {
      const template = ProblemTemplate(
        id: 'tpl_full',
        name: 'Full Template',
        description: 'Template with all fields',
        category: TemplateCategory.authentication,
        defaultType: ProblemType.newImplementation,
        specTemplate: ProblemSpecTemplate(
          whatPlaceholder: 'What?',
          expectedPlaceholder: 'Expected',
        ),
        suggestedRepos: ['repo1', 'repo2'],
        suggestedTags: ['auth', 'security'],
        defaultComplexity: Complexity.l,
        isBuiltIn: true,
        created: '2026-01-19T10:00:00Z',
        updated: '2026-01-19T11:00:00Z',
      );

      expect(template.category, TemplateCategory.authentication);
      expect(template.defaultType, ProblemType.newImplementation);
      expect(template.suggestedRepos, ['repo1', 'repo2']);
      expect(template.suggestedTags, ['auth', 'security']);
      expect(template.defaultComplexity, Complexity.l);
      expect(template.isBuiltIn, true);
    });

    test('should serialize to JSON and back', () {
      const template = ProblemTemplate(
        id: 'tpl_json',
        name: 'JSON Template',
        description: 'Test JSON serialization',
        category: TemplateCategory.database,
        specTemplate: ProblemSpecTemplate(
          whatPlaceholder: 'Database issue',
        ),
        suggestedTags: ['db', 'migration'],
      );

      // Use jsonEncode/jsonDecode for proper round-trip (nested objects need full serialization)
      final jsonString = jsonEncode(template.toJson());
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      final restored = ProblemTemplate.fromJson(jsonMap);

      expect(restored.id, template.id);
      expect(restored.name, template.name);
      expect(restored.description, template.description);
      expect(restored.category, template.category);
      expect(restored.suggestedTags, template.suggestedTags);
    });

    test('should support copyWith', () {
      const original = ProblemTemplate(
        id: 'tpl_copy',
        name: 'Original',
        description: 'Original description',
        specTemplate: ProblemSpecTemplate(),
      );

      final modified = original.copyWith(
        name: 'Modified',
        category: TemplateCategory.api,
      );

      expect(modified.id, original.id);
      expect(modified.name, 'Modified');
      expect(modified.description, original.description);
      expect(modified.category, TemplateCategory.api);
    });
  });

  group('TemplateStore', () {
    test('should create with empty list', () {
      const store = TemplateStore();
      expect(store.templates, isEmpty);
    });

    test('should create with templates', () {
      const store = TemplateStore(templates: [
        ProblemTemplate(
          id: 'tpl_1',
          name: 'Template 1',
          description: 'First template',
          specTemplate: ProblemSpecTemplate(),
        ),
        ProblemTemplate(
          id: 'tpl_2',
          name: 'Template 2',
          description: 'Second template',
          specTemplate: ProblemSpecTemplate(),
        ),
      ]);

      expect(store.templates, hasLength(2));
    });

    test('should serialize to JSON and back', () {
      const store = TemplateStore(templates: [
        ProblemTemplate(
          id: 'tpl_store',
          name: 'Store Template',
          description: 'Template in store',
          specTemplate: ProblemSpecTemplate(),
        ),
      ]);

      // Use jsonEncode/jsonDecode for proper round-trip (nested objects need full serialization)
      final jsonString = jsonEncode(store.toJson());
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      final restored = TemplateStore.fromJson(jsonMap);

      expect(restored.templates, hasLength(1));
      expect(restored.templates[0].id, 'tpl_store');
    });
  });

  group('BuiltInTemplates', () {
    test('should have templates', () {
      expect(BuiltInTemplates.templates, isNotEmpty);
    });

    test('should have authentication templates', () {
      final authTemplates = BuiltInTemplates.byCategory(TemplateCategory.authentication);
      expect(authTemplates, isNotEmpty);
    });

    test('should have database templates', () {
      final dbTemplates = BuiltInTemplates.byCategory(TemplateCategory.database);
      expect(dbTemplates, isNotEmpty);
    });

    test('should have API templates', () {
      final apiTemplates = BuiltInTemplates.byCategory(TemplateCategory.api);
      expect(apiTemplates, isNotEmpty);
    });

    test('should have security templates', () {
      final secTemplates = BuiltInTemplates.byCategory(TemplateCategory.security);
      expect(secTemplates, isNotEmpty);
    });

    test('should find template by id', () {
      final template = BuiltInTemplates.findById('tpl_auth_login');
      expect(template, isNotNull);
      expect(template!.name, 'Login Issues');
    });

    test('should return null for unknown id', () {
      final template = BuiltInTemplates.findById('nonexistent');
      expect(template, isNull);
    });

    test('all templates should be marked as built-in', () {
      for (final template in BuiltInTemplates.templates) {
        expect(template.isBuiltIn, isTrue,
            reason: 'Template ${template.id} should be marked as built-in');
      }
    });

    test('all templates should have unique ids', () {
      final ids = BuiltInTemplates.templates.map((t) => t.id).toSet();
      expect(ids.length, BuiltInTemplates.templates.length,
          reason: 'All template ids should be unique');
    });

    test('all templates should have non-empty spec templates', () {
      for (final template in BuiltInTemplates.templates) {
        // At least whatPlaceholder should be set for all templates
        expect(
          template.specTemplate.whatPlaceholder.isNotEmpty ||
              template.specTemplate.acceptanceTemplates.isNotEmpty,
          isTrue,
          reason: 'Template ${template.id} should have spec template content',
        );
      }
    });

    test('templates should cover various problem types', () {
      final bugFixTemplates = BuiltInTemplates.templates
          .where((t) => t.defaultType == ProblemType.bugFix);
      final newImplTemplates = BuiltInTemplates.templates
          .where((t) => t.defaultType == ProblemType.newImplementation);

      expect(bugFixTemplates, isNotEmpty, reason: 'Should have bug fix templates');
      expect(newImplTemplates, isNotEmpty, reason: 'Should have new implementation templates');
    });
  });
}
