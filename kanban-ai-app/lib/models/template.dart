import 'package:freezed_annotation/freezed_annotation.dart';
import 'problem.dart';

part 'template.freezed.dart';
part 'template.g.dart';

/// Template category
enum TemplateCategory {
  @JsonValue('authentication')
  authentication,
  @JsonValue('database')
  database,
  @JsonValue('integration')
  integration,
  @JsonValue('performance')
  performance,
  @JsonValue('security')
  security,
  @JsonValue('ui_ux')
  uiUx,
  @JsonValue('api')
  api,
  @JsonValue('testing')
  testing,
  @JsonValue('refactoring')
  refactoring,
  @JsonValue('custom')
  custom,
}

/// Problem template for quick creation
@freezed
class ProblemTemplate with _$ProblemTemplate {
  const factory ProblemTemplate({
    required String id,
    required String name,
    required String description,
    @Default(TemplateCategory.custom) TemplateCategory category,
    @Default(ProblemType.bugFix) ProblemType defaultType,
    @JsonKey(name: 'specTemplate') required ProblemSpecTemplate specTemplate,
    @Default([]) List<String> suggestedRepos,
    @Default([]) List<String> suggestedTags,
    @Default(Complexity.m) Complexity defaultComplexity,
    @Default(false) bool isBuiltIn,
    String? created,
    String? updated,
  }) = _ProblemTemplate;

  factory ProblemTemplate.fromJson(Map<String, dynamic> json) =>
      _$ProblemTemplateFromJson(json);
}

/// Template for problem spec fields (with placeholders)
@freezed
class ProblemSpecTemplate with _$ProblemSpecTemplate {
  const factory ProblemSpecTemplate({
    @Default('') String whatPlaceholder,
    @Default('') String expectedPlaceholder,
    @Default('') String actualPlaceholder,
    @Default([]) List<String> acceptanceTemplates,
    @Default([]) List<String> constraintTemplates,
  }) = _ProblemSpecTemplate;

  factory ProblemSpecTemplate.fromJson(Map<String, dynamic> json) =>
      _$ProblemSpecTemplateFromJson(json);
}

/// Store for templates
@freezed
class TemplateStore with _$TemplateStore {
  const factory TemplateStore({
    @Default([]) List<ProblemTemplate> templates,
  }) = _TemplateStore;

  factory TemplateStore.fromJson(Map<String, dynamic> json) =>
      _$TemplateStoreFromJson(json);
}

/// Built-in templates
class BuiltInTemplates {
  static const List<ProblemTemplate> templates = [
    // Authentication templates
    ProblemTemplate(
      id: 'tpl_auth_login',
      name: 'Login Issues',
      description: 'User cannot login or authentication fails',
      category: TemplateCategory.authentication,
      defaultType: ProblemType.bugFix,
      specTemplate: ProblemSpecTemplate(
        whatPlaceholder: 'Users are unable to login to the application...',
        expectedPlaceholder: 'Users should be able to login successfully with valid credentials',
        actualPlaceholder: 'Login fails with error: [describe error]',
        acceptanceTemplates: [
          'Users can login with valid credentials',
          'Appropriate error messages shown for invalid credentials',
          'Session is created and persisted correctly',
        ],
        constraintTemplates: [
          'Must not break existing authentication flow',
          'Security requirements must be maintained',
        ],
      ),
      suggestedTags: ['auth', 'login', 'security'],
      isBuiltIn: true,
    ),
    ProblemTemplate(
      id: 'tpl_auth_token',
      name: 'Token Refresh',
      description: 'JWT/Token refresh not working correctly',
      category: TemplateCategory.authentication,
      defaultType: ProblemType.bugFix,
      specTemplate: ProblemSpecTemplate(
        whatPlaceholder: 'Token refresh mechanism is not working as expected...',
        expectedPlaceholder: 'When token expires, it should automatically refresh without user intervention',
        actualPlaceholder: 'Token refresh fails causing: [describe impact]',
        acceptanceTemplates: [
          'Token refresh works seamlessly',
          'No 401 errors during active sessions',
          'Refresh token rotation implemented correctly',
        ],
        constraintTemplates: [
          'Backward compatible with existing clients',
          'No security vulnerabilities introduced',
        ],
      ),
      suggestedTags: ['auth', 'jwt', 'token', 'security'],
      isBuiltIn: true,
    ),

    // Database templates
    ProblemTemplate(
      id: 'tpl_db_migration',
      name: 'Database Migration',
      description: 'Schema migration with zero downtime',
      category: TemplateCategory.database,
      defaultType: ProblemType.newImplementation,
      specTemplate: ProblemSpecTemplate(
        whatPlaceholder: 'Need to migrate database schema for: [describe changes]',
        expectedPlaceholder: 'Migration completes without downtime or data loss',
        actualPlaceholder: '',
        acceptanceTemplates: [
          'Migration runs without downtime',
          'All existing data preserved',
          'Rollback plan tested and working',
          'Performance unchanged after migration',
        ],
        constraintTemplates: [
          'Zero downtime required',
          'Must be reversible',
          'Production data must not be affected',
        ],
      ),
      suggestedTags: ['database', 'migration', 'schema'],
      defaultComplexity: Complexity.l,
      isBuiltIn: true,
    ),
    ProblemTemplate(
      id: 'tpl_db_performance',
      name: 'Query Optimization',
      description: 'Database query performance issues',
      category: TemplateCategory.database,
      defaultType: ProblemType.bugFix,
      specTemplate: ProblemSpecTemplate(
        whatPlaceholder: 'Database queries are slow in: [describe area]',
        expectedPlaceholder: 'Query should complete in under [X]ms',
        actualPlaceholder: 'Query takes [X]ms currently',
        acceptanceTemplates: [
          'Query performance improved to target',
          'No regression in other queries',
          'Indexes added where beneficial',
        ],
        constraintTemplates: [
          'Must not change query results',
          'Index additions must be considered for write performance',
        ],
      ),
      suggestedTags: ['database', 'performance', 'optimization'],
      isBuiltIn: true,
    ),

    // API templates
    ProblemTemplate(
      id: 'tpl_api_endpoint',
      name: 'New API Endpoint',
      description: 'Create a new REST API endpoint',
      category: TemplateCategory.api,
      defaultType: ProblemType.newImplementation,
      specTemplate: ProblemSpecTemplate(
        whatPlaceholder: 'Need to create endpoint for: [describe functionality]',
        expectedPlaceholder: 'Endpoint responds with correct data in expected format',
        actualPlaceholder: '',
        acceptanceTemplates: [
          'Endpoint returns expected response format',
          'Input validation implemented',
          'Error handling covers all cases',
          'API documentation updated',
          'Tests written and passing',
        ],
        constraintTemplates: [
          'Follow existing API conventions',
          'Authentication required if sensitive',
          'Rate limiting applied',
        ],
      ),
      suggestedTags: ['api', 'endpoint', 'backend'],
      isBuiltIn: true,
    ),
    ProblemTemplate(
      id: 'tpl_api_integration',
      name: 'Third-Party API Integration',
      description: 'Integrate with external API service',
      category: TemplateCategory.integration,
      defaultType: ProblemType.newImplementation,
      specTemplate: ProblemSpecTemplate(
        whatPlaceholder: 'Need to integrate with [API name] for: [functionality]',
        expectedPlaceholder: 'Integration works reliably with proper error handling',
        actualPlaceholder: '',
        acceptanceTemplates: [
          'API calls succeed with valid responses',
          'Error handling for API failures',
          'Rate limiting respected',
          'Credentials securely stored',
          'Retry logic implemented',
        ],
        constraintTemplates: [
          'API credentials must not be exposed',
          'Must handle API downtime gracefully',
          'Rate limits must be respected',
        ],
      ),
      suggestedTags: ['api', 'integration', 'external'],
      defaultComplexity: Complexity.l,
      isBuiltIn: true,
    ),

    // Performance templates
    ProblemTemplate(
      id: 'tpl_perf_load',
      name: 'Load Time Optimization',
      description: 'Page/component load time is too slow',
      category: TemplateCategory.performance,
      defaultType: ProblemType.bugFix,
      specTemplate: ProblemSpecTemplate(
        whatPlaceholder: '[Page/Component] loads too slowly...',
        expectedPlaceholder: 'Load time should be under [X]ms',
        actualPlaceholder: 'Current load time is [X]ms',
        acceptanceTemplates: [
          'Load time reduced to target',
          'No functionality regression',
          'User experience improved',
        ],
        constraintTemplates: [
          'Must not remove required features',
          'Must work on target device specs',
        ],
      ),
      suggestedTags: ['performance', 'optimization', 'load-time'],
      isBuiltIn: true,
    ),

    // UI/UX templates
    ProblemTemplate(
      id: 'tpl_ui_component',
      name: 'New UI Component',
      description: 'Create a new reusable UI component',
      category: TemplateCategory.uiUx,
      defaultType: ProblemType.newImplementation,
      specTemplate: ProblemSpecTemplate(
        whatPlaceholder: 'Need to create [component name] component for: [purpose]',
        expectedPlaceholder: 'Component renders correctly with all required features',
        actualPlaceholder: '',
        acceptanceTemplates: [
          'Component renders correctly in all states',
          'Responsive design implemented',
          'Accessibility requirements met',
          'Component documented',
          'Unit tests written',
        ],
        constraintTemplates: [
          'Follow design system guidelines',
          'Must be accessible (WCAG 2.1 AA)',
          'Support required browsers/devices',
        ],
      ),
      suggestedTags: ['ui', 'component', 'frontend'],
      isBuiltIn: true,
    ),
    ProblemTemplate(
      id: 'tpl_ui_bug',
      name: 'UI Bug Fix',
      description: 'Fix visual or interaction bug',
      category: TemplateCategory.uiUx,
      defaultType: ProblemType.bugFix,
      specTemplate: ProblemSpecTemplate(
        whatPlaceholder: 'UI issue in [component/page]: [description]',
        expectedPlaceholder: '[Component/page] should display/behave correctly',
        actualPlaceholder: '[Describe the visual/interaction bug]',
        acceptanceTemplates: [
          'Bug is fixed',
          'No visual regression in other areas',
          'Works across supported browsers/devices',
        ],
        constraintTemplates: [
          'Must not change existing functionality',
        ],
      ),
      suggestedTags: ['ui', 'bug', 'frontend'],
      isBuiltIn: true,
    ),

    // Security templates
    ProblemTemplate(
      id: 'tpl_security_vulnerability',
      name: 'Security Vulnerability',
      description: 'Fix identified security vulnerability',
      category: TemplateCategory.security,
      defaultType: ProblemType.bugFix,
      specTemplate: ProblemSpecTemplate(
        whatPlaceholder: 'Security vulnerability identified: [description]',
        expectedPlaceholder: 'System should be secure against this vulnerability',
        actualPlaceholder: 'Current state allows: [describe vulnerability impact]',
        acceptanceTemplates: [
          'Vulnerability is patched',
          'Security tests pass',
          'No new vulnerabilities introduced',
          'Incident documented',
        ],
        constraintTemplates: [
          'Must not break existing functionality',
          'Must follow security best practices',
          'Require security review before deployment',
        ],
      ),
      suggestedTags: ['security', 'vulnerability', 'priority'],
      defaultComplexity: Complexity.l,
      isBuiltIn: true,
    ),

    // Testing templates
    ProblemTemplate(
      id: 'tpl_test_coverage',
      name: 'Improve Test Coverage',
      description: 'Add tests to improve coverage',
      category: TemplateCategory.testing,
      defaultType: ProblemType.newImplementation,
      specTemplate: ProblemSpecTemplate(
        whatPlaceholder: 'Need to improve test coverage for: [area/module]',
        expectedPlaceholder: 'Test coverage should reach [X]%',
        actualPlaceholder: 'Current coverage is [X]%',
        acceptanceTemplates: [
          'Target coverage achieved',
          'All critical paths tested',
          'Tests are meaningful (not just coverage)',
          'CI pipeline updated',
        ],
        constraintTemplates: [
          'Tests should be fast and reliable',
          'No flaky tests',
        ],
      ),
      suggestedTags: ['testing', 'coverage', 'quality'],
      isBuiltIn: true,
    ),

    // Refactoring templates
    ProblemTemplate(
      id: 'tpl_refactor_code',
      name: 'Code Refactoring',
      description: 'Refactor code for better maintainability',
      category: TemplateCategory.refactoring,
      defaultType: ProblemType.newImplementation,
      specTemplate: ProblemSpecTemplate(
        whatPlaceholder: 'Code in [area] needs refactoring due to: [reason]',
        expectedPlaceholder: 'Code is cleaner, more maintainable, and follows best practices',
        actualPlaceholder: 'Current code has issues: [describe problems]',
        acceptanceTemplates: [
          'Code follows project conventions',
          'All existing tests pass',
          'No functionality changes',
          'Code review approved',
        ],
        constraintTemplates: [
          'Must not change behavior',
          'Must not reduce test coverage',
          'Breaking changes require documentation',
        ],
      ),
      suggestedTags: ['refactoring', 'maintenance', 'tech-debt'],
      isBuiltIn: true,
    ),
  ];

  static ProblemTemplate? findById(String id) {
    try {
      return templates.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }

  static List<ProblemTemplate> byCategory(TemplateCategory category) {
    return templates.where((t) => t.category == category).toList();
  }
}
