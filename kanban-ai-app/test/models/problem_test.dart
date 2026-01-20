import 'package:flutter_test/flutter_test.dart';
import 'package:kanban_ai/models/problem.dart';

void main() {
  group('ProblemSpec', () {
    test('creates with required fields', () {
      const spec = ProblemSpec(
        what: 'Test what',
        expected: 'Test expected',
        actual: 'Test actual',
      );

      expect(spec.what, 'Test what');
      expect(spec.expected, 'Test expected');
      expect(spec.actual, 'Test actual');
      expect(spec.acceptance, isEmpty);
      expect(spec.constraints, isEmpty);
    });

    test('creates with all fields', () {
      const spec = ProblemSpec(
        what: 'Test what',
        expected: 'Test expected',
        actual: 'Test actual',
        acceptance: ['Acceptance 1', 'Acceptance 2'],
        constraints: ['Constraint 1'],
      );

      expect(spec.acceptance, hasLength(2));
      expect(spec.constraints, hasLength(1));
    });

    test('serializes to JSON', () {
      const spec = ProblemSpec(
        what: 'Test what',
        expected: 'Test expected',
        actual: 'Test actual',
        acceptance: ['Acceptance 1'],
        constraints: ['Constraint 1'],
      );

      final json = spec.toJson();

      expect(json['what'], 'Test what');
      expect(json['expected'], 'Test expected');
      expect(json['actual'], 'Test actual');
      expect(json['acceptance'], ['Acceptance 1']);
      expect(json['constraints'], ['Constraint 1']);
    });

    test('deserializes from JSON', () {
      final json = {
        'what': 'Test what',
        'expected': 'Test expected',
        'actual': 'Test actual',
        'acceptance': ['Acceptance 1'],
        'constraints': ['Constraint 1'],
      };

      final spec = ProblemSpec.fromJson(json);

      expect(spec.what, 'Test what');
      expect(spec.expected, 'Test expected');
      expect(spec.actual, 'Test actual');
      expect(spec.acceptance, ['Acceptance 1']);
      expect(spec.constraints, ['Constraint 1']);
    });
  });

  group('FileReference', () {
    test('creates with required fields', () {
      const ref = FileReference(
        repo: 'backend',
        path: 'src/test.ts',
        reason: 'Test reason',
      );

      expect(ref.repo, 'backend');
      expect(ref.path, 'src/test.ts');
      expect(ref.reason, 'Test reason');
    });

    test('serializes to JSON', () {
      const ref = FileReference(
        repo: 'backend',
        path: 'src/test.ts',
        reason: 'Test reason',
      );

      final json = ref.toJson();

      expect(json['repo'], 'backend');
      expect(json['path'], 'src/test.ts');
      expect(json['reason'], 'Test reason');
    });

    test('deserializes from JSON', () {
      final json = {
        'repo': 'backend',
        'path': 'src/test.ts',
        'reason': 'Test reason',
      };

      final ref = FileReference.fromJson(json);

      expect(ref.repo, 'backend');
      expect(ref.path, 'src/test.ts');
      expect(ref.reason, 'Test reason');
    });
  });

  group('ProblemMetadata', () {
    test('creates with defaults', () {
      const metadata = ProblemMetadata();

      expect(metadata.estimatedComplexity, Complexity.m);
      expect(metadata.riskScore, 5);
      expect(metadata.tags, isEmpty);
    });

    test('creates with custom values', () {
      const metadata = ProblemMetadata(
        estimatedComplexity: Complexity.xl,
        riskScore: 8,
        tags: ['auth', 'security'],
      );

      expect(metadata.estimatedComplexity, Complexity.xl);
      expect(metadata.riskScore, 8);
      expect(metadata.tags, ['auth', 'security']);
    });

    test('serializes complexity as uppercase', () {
      const metadata = ProblemMetadata(
        estimatedComplexity: Complexity.xl,
      );

      final json = metadata.toJson();

      expect(json['estimatedComplexity'], 'XL');
    });

    test('deserializes complexity from uppercase', () {
      final json = {
        'estimatedComplexity': 'XL',
        'riskScore': 7,
        'tags': ['test'],
      };

      final metadata = ProblemMetadata.fromJson(json);

      expect(metadata.estimatedComplexity, Complexity.xl);
    });
  });

  group('RiskWarning', () {
    test('creates with required fields', () {
      const warning = RiskWarning(
        type: RiskType.regressionRisk,
        severity: Severity.high,
        reason: 'Test reason',
        suggestion: 'Test suggestion',
      );

      expect(warning.type, RiskType.regressionRisk);
      expect(warning.severity, Severity.high);
      expect(warning.reason, 'Test reason');
      expect(warning.suggestion, 'Test suggestion');
      expect(warning.file, isNull);
      expect(warning.affectedRepos, isNull);
    });

    test('serializes risk type as snake_case', () {
      const warning = RiskWarning(
        type: RiskType.coreDependencyChange,
        severity: Severity.critical,
        reason: 'Test',
        suggestion: 'Test',
      );

      final json = warning.toJson();

      expect(json['type'], 'core_dependency_change');
    });

    test('deserializes risk type from snake_case', () {
      final json = {
        'type': 'core_dependency_change',
        'severity': 'critical',
        'reason': 'Test',
        'suggestion': 'Test',
      };

      final warning = RiskWarning.fromJson(json);

      expect(warning.type, RiskType.coreDependencyChange);
      expect(warning.severity, Severity.critical);
    });
  });

  group('Problem', () {
    test('creates with required fields', () {
      final problem = Problem(
        id: 'P001',
        title: 'Test Problem',
        created: '2026-01-19T00:00:00Z',
        status: ProblemStatus.draft,
        spec: const ProblemSpec(
          what: 'Test what',
          expected: 'Test expected',
          actual: 'Test actual',
        ),
        metadata: const ProblemMetadata(),
      );

      expect(problem.id, 'P001');
      expect(problem.title, 'Test Problem');
      expect(problem.status, ProblemStatus.draft);
      expect(problem.repos, isEmpty);
      expect(problem.docs, isEmpty);
      expect(problem.attachments, isEmpty);
      expect(problem.issues, isEmpty);
      expect(problem.riskWarnings, isEmpty);
    });

    test('creates with all fields', () {
      final problem = Problem(
        id: 'P001',
        title: 'Test Problem',
        created: '2026-01-19T00:00:00Z',
        updated: '2026-01-19T01:00:00Z',
        status: ProblemStatus.inProgress,
        spec: const ProblemSpec(
          what: 'Test what',
          expected: 'Test expected',
          actual: 'Test actual',
        ),
        repos: ['backend', 'frontend'],
        docs: ['docs/README.md'],
        attachments: ['screenshot.png'],
        analysis: const ProblemAnalysis(
          rootCauses: ['Cause 1'],
          suggestedApproach: 'Test approach',
        ),
        issues: ['I001', 'I002'],
        metadata: const ProblemMetadata(
          estimatedComplexity: Complexity.l,
          riskScore: 7,
        ),
        riskWarnings: const [
          RiskWarning(
            type: RiskType.securitySensitive,
            severity: Severity.high,
            reason: 'Test',
            suggestion: 'Test',
          ),
        ],
      );

      expect(problem.repos, hasLength(2));
      expect(problem.docs, hasLength(1));
      expect(problem.issues, hasLength(2));
      expect(problem.analysis?.rootCauses, hasLength(1));
      expect(problem.riskWarnings, hasLength(1));
    });

    test('serializes status as snake_case', () {
      final problem = Problem(
        id: 'P001',
        title: 'Test',
        created: '2026-01-19T00:00:00Z',
        status: ProblemStatus.inProgress,
        spec: const ProblemSpec(
          what: 'Test',
          expected: 'Test',
          actual: 'Test',
        ),
        metadata: const ProblemMetadata(),
      );

      final json = problem.toJson();

      expect(json['status'], 'in_progress');
    });

    test('deserializes from JSON', () {
      final json = {
        'id': 'P001',
        'title': 'Test Problem',
        'created': '2026-01-19T00:00:00Z',
        'status': 'issues_created',
        'spec': {
          'what': 'Test what',
          'expected': 'Test expected',
          'actual': 'Test actual',
        },
        'repos': ['backend'],
        'docs': [],
        'attachments': [],
        'issues': ['I001'],
        'metadata': {
          'estimatedComplexity': 'M',
          'riskScore': 5,
          'tags': [],
        },
        'riskWarnings': [],
      };

      final problem = Problem.fromJson(json);

      expect(problem.id, 'P001');
      expect(problem.status, ProblemStatus.issuesCreated);
      expect(problem.repos, ['backend']);
      expect(problem.issues, ['I001']);
    });

    test('supports copyWith', () {
      final problem = Problem(
        id: 'P001',
        title: 'Test',
        created: '2026-01-19T00:00:00Z',
        status: ProblemStatus.draft,
        spec: const ProblemSpec(
          what: 'Test',
          expected: 'Test',
          actual: 'Test',
        ),
        metadata: const ProblemMetadata(),
      );

      final updated = problem.copyWith(
        status: ProblemStatus.resolved,
        title: 'Updated Title',
      );

      expect(updated.id, 'P001');
      expect(updated.status, ProblemStatus.resolved);
      expect(updated.title, 'Updated Title');
    });
  });

  group('ProblemStatus enum', () {
    test('contains all expected values', () {
      expect(ProblemStatus.values, contains(ProblemStatus.draft));
      expect(ProblemStatus.values, contains(ProblemStatus.analyzing));
      expect(ProblemStatus.values, contains(ProblemStatus.issuesCreated));
      expect(ProblemStatus.values, contains(ProblemStatus.inProgress));
      expect(ProblemStatus.values, contains(ProblemStatus.resolved));
      expect(ProblemStatus.values, contains(ProblemStatus.closed));
    });
  });

  group('Complexity enum', () {
    test('contains all expected values', () {
      expect(Complexity.values, contains(Complexity.xs));
      expect(Complexity.values, contains(Complexity.s));
      expect(Complexity.values, contains(Complexity.m));
      expect(Complexity.values, contains(Complexity.l));
      expect(Complexity.values, contains(Complexity.xl));
    });
  });

  group('Severity enum', () {
    test('contains all expected values', () {
      expect(Severity.values, contains(Severity.low));
      expect(Severity.values, contains(Severity.medium));
      expect(Severity.values, contains(Severity.high));
      expect(Severity.values, contains(Severity.critical));
    });
  });

  group('RiskType enum', () {
    test('contains all expected values', () {
      expect(RiskType.values, contains(RiskType.regressionRisk));
      expect(RiskType.values, contains(RiskType.serviceRewrite));
      expect(RiskType.values, contains(RiskType.coreDependencyChange));
      expect(RiskType.values, contains(RiskType.lowTestCoverage));
      expect(RiskType.values, contains(RiskType.breakingApiChange));
      expect(RiskType.values, contains(RiskType.securitySensitive));
      expect(RiskType.values, contains(RiskType.performanceCritical));
      expect(RiskType.values, contains(RiskType.multiRepoImpact));
      expect(RiskType.values, contains(RiskType.databaseSchemaChange));
      expect(RiskType.values, contains(RiskType.externalApiDependency));
    });
  });
}
