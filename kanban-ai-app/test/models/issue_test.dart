import 'package:flutter_test/flutter_test.dart';
import 'package:kanban_ai/models/issue.dart';
import 'package:kanban_ai/models/problem.dart';

void main() {
  group('IssueContext', () {
    test('creates with defaults', () {
      const context = IssueContext();

      expect(context.filesToRead, isEmpty);
      expect(context.lessonsRelevant, isEmpty);
    });

    test('creates with values', () {
      const context = IssueContext(
        filesToRead: ['src/test.ts', 'src/utils.ts'],
        lessonsRelevant: ['L001', 'L002'],
      );

      expect(context.filesToRead, hasLength(2));
      expect(context.lessonsRelevant, hasLength(2));
    });

    test('serializes to JSON with camelCase keys', () {
      const context = IssueContext(
        filesToRead: ['src/test.ts'],
        lessonsRelevant: ['L001'],
      );

      final json = context.toJson();

      expect(json['filesToRead'], ['src/test.ts']);
      expect(json['lessonsRelevant'], ['L001']);
    });

    test('deserializes from JSON with camelCase keys', () {
      final json = {
        'filesToRead': ['src/test.ts'],
        'lessonsRelevant': ['L001'],
      };

      final context = IssueContext.fromJson(json);

      expect(context.filesToRead, ['src/test.ts']);
      expect(context.lessonsRelevant, ['L001']);
    });
  });

  group('IssueMetadata', () {
    test('creates with defaults', () {
      const metadata = IssueMetadata();

      expect(metadata.complexity, Complexity.m);
      expect(metadata.risk, 5);
      expect(metadata.estimatedFilesChanged, 1);
    });

    test('creates with custom values', () {
      const metadata = IssueMetadata(
        complexity: Complexity.xl,
        risk: 8,
        estimatedFilesChanged: 10,
      );

      expect(metadata.complexity, Complexity.xl);
      expect(metadata.risk, 8);
      expect(metadata.estimatedFilesChanged, 10);
    });

    test('serializes to JSON', () {
      const metadata = IssueMetadata(
        complexity: Complexity.s,
        risk: 3,
        estimatedFilesChanged: 2,
      );

      final json = metadata.toJson();

      expect(json['complexity'], 'S');
      expect(json['risk'], 3);
      expect(json['estimatedFilesChanged'], 2);
    });

    test('deserializes from JSON', () {
      final json = {
        'complexity': 'L',
        'risk': 7,
        'estimatedFilesChanged': 5,
      };

      final metadata = IssueMetadata.fromJson(json);

      expect(metadata.complexity, Complexity.l);
      expect(metadata.risk, 7);
      expect(metadata.estimatedFilesChanged, 5);
    });
  });

  group('Issue', () {
    Issue createTestIssue({
      String id = 'I001',
      String problemId = 'P001',
      IssueStatus status = IssueStatus.pending,
    }) {
      return Issue(
        id: id,
        problemId: problemId,
        title: 'Test Issue',
        status: status,
        repo: 'backend',
        description: 'Test description',
        context: const IssueContext(),
        metadata: const IssueMetadata(),
        created: '2026-01-19T00:00:00Z',
      );
    }

    test('creates with required fields', () {
      final issue = createTestIssue();

      expect(issue.id, 'I001');
      expect(issue.problemId, 'P001');
      expect(issue.title, 'Test Issue');
      expect(issue.status, IssueStatus.pending);
      expect(issue.repo, 'backend');
      expect(issue.targetFiles, isEmpty);
      expect(issue.acceptanceCriteria, isEmpty);
      expect(issue.dependencies, isEmpty);
      expect(issue.dependents, isEmpty);
      expect(issue.order, 0);
      expect(issue.tasks, isEmpty);
      expect(issue.riskWarnings, isEmpty);
    });

    test('creates with all fields', () {
      final issue = Issue(
        id: 'I001',
        problemId: 'P001',
        title: 'Test Issue',
        status: IssueStatus.inProgress,
        repo: 'backend',
        targetFiles: ['src/auth.service.ts'],
        description: 'Test description',
        acceptanceCriteria: ['Tests pass', 'Code reviewed'],
        dependencies: ['I000'],
        dependents: ['I002'],
        order: 1,
        context: const IssueContext(
          filesToRead: ['src/auth.service.ts'],
        ),
        tasks: ['T001', 'T002'],
        metadata: const IssueMetadata(complexity: Complexity.l),
        riskWarnings: const [
          RiskWarning(
            type: RiskType.securitySensitive,
            severity: Severity.high,
            reason: 'Auth modification',
            suggestion: 'Review carefully',
          ),
        ],
        created: '2026-01-19T00:00:00Z',
        updated: '2026-01-19T01:00:00Z',
      );

      expect(issue.targetFiles, hasLength(1));
      expect(issue.acceptanceCriteria, hasLength(2));
      expect(issue.dependencies, hasLength(1));
      expect(issue.dependents, hasLength(1));
      expect(issue.tasks, hasLength(2));
      expect(issue.riskWarnings, hasLength(1));
      expect(issue.updated, isNotNull);
    });

    test('serializes status as snake_case', () {
      final issue = createTestIssue(status: IssueStatus.inProgress);

      final json = issue.toJson();

      expect(json['status'], 'in_progress');
    });

    test('deserializes from JSON', () {
      final json = {
        'id': 'I001',
        'problemId': 'P001',
        'title': 'Test Issue',
        'status': 'in_progress',
        'repo': 'backend',
        'targetFiles': ['src/test.ts'],
        'description': 'Test',
        'acceptanceCriteria': [],
        'dependencies': [],
        'dependents': [],
        'order': 1,
        'context': {
          'filesToRead': [],
          'lessonsRelevant': [],
        },
        'tasks': ['T001'],
        'metadata': {
          'complexity': 'M',
          'risk': 5,
          'estimatedFilesChanged': 1,
        },
        'riskWarnings': [],
        'created': '2026-01-19T00:00:00Z',
      };

      final issue = Issue.fromJson(json);

      expect(issue.id, 'I001');
      expect(issue.problemId, 'P001');
      expect(issue.status, IssueStatus.inProgress);
      expect(issue.targetFiles, ['src/test.ts']);
      expect(issue.tasks, ['T001']);
    });

    test('supports copyWith', () {
      final issue = createTestIssue();

      final updated = issue.copyWith(
        status: IssueStatus.completed,
        tasks: ['T001', 'T002'],
      );

      expect(updated.id, 'I001');
      expect(updated.status, IssueStatus.completed);
      expect(updated.tasks, hasLength(2));
    });
  });

  group('IssueStatus enum', () {
    test('contains all expected values', () {
      expect(IssueStatus.values, contains(IssueStatus.pending));
      expect(IssueStatus.values, contains(IssueStatus.ready));
      expect(IssueStatus.values, contains(IssueStatus.inProgress));
      expect(IssueStatus.values, contains(IssueStatus.completed));
      expect(IssueStatus.values, contains(IssueStatus.failed));
      expect(IssueStatus.values, contains(IssueStatus.blocked));
    });
  });
}
