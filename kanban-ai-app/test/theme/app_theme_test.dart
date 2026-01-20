import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kanban_ai/theme/app_theme.dart';

void main() {
  // Initialize Flutter bindings for google_fonts
  TestWidgetsFlutterBinding.ensureInitialized();

  // Disable runtime font fetching for tests
  GoogleFonts.config.allowRuntimeFetching = false;

  group('AppTheme', () {
    group('Color constants', () {
      test('primary color is indigo', () {
        expect(AppTheme.primaryColor, const Color(0xFF6366F1));
      });

      test('secondary color is purple', () {
        expect(AppTheme.secondaryColor, const Color(0xFF8B5CF6));
      });

      test('success color is emerald', () {
        expect(AppTheme.successColor, const Color(0xFF10B981));
      });

      test('error color is red', () {
        expect(AppTheme.errorColor, const Color(0xFFEF4444));
      });

      test('warning color is amber', () {
        expect(AppTheme.warningColor, const Color(0xFFF59E0B));
      });
    });

    group('getStatusColor', () {
      test('returns pending color for pending', () {
        expect(AppTheme.getStatusColor('pending'), AppTheme.statusPending);
      });

      test('returns pending color for draft', () {
        expect(AppTheme.getStatusColor('draft'), AppTheme.statusPending);
      });

      test('returns in_progress color for in_progress', () {
        expect(AppTheme.getStatusColor('in_progress'), AppTheme.statusInProgress);
      });

      test('returns in_progress color for inprogress', () {
        expect(AppTheme.getStatusColor('inprogress'), AppTheme.statusInProgress);
      });

      test('returns in_progress color for running', () {
        expect(AppTheme.getStatusColor('running'), AppTheme.statusInProgress);
      });

      test('returns in_progress color for analyzing', () {
        expect(AppTheme.getStatusColor('analyzing'), AppTheme.statusInProgress);
      });

      test('returns completed color for completed', () {
        expect(AppTheme.getStatusColor('completed'), AppTheme.statusCompleted);
      });

      test('returns completed color for resolved', () {
        expect(AppTheme.getStatusColor('resolved'), AppTheme.statusCompleted);
      });

      test('returns completed color for done', () {
        expect(AppTheme.getStatusColor('done'), AppTheme.statusCompleted);
      });

      test('returns failed color for failed', () {
        expect(AppTheme.getStatusColor('failed'), AppTheme.statusFailed);
      });

      test('returns failed color for rolled_back', () {
        expect(AppTheme.getStatusColor('rolled_back'), AppTheme.statusFailed);
      });

      test('returns blocked color for blocked', () {
        expect(AppTheme.getStatusColor('blocked'), AppTheme.statusBlocked);
      });

      test('returns blocked color for waiting_approval', () {
        expect(AppTheme.getStatusColor('waiting_approval'), AppTheme.statusBlocked);
      });

      test('returns pending color for unknown status', () {
        expect(AppTheme.getStatusColor('unknown'), AppTheme.statusPending);
      });

      test('is case insensitive', () {
        expect(AppTheme.getStatusColor('PENDING'), AppTheme.statusPending);
        expect(AppTheme.getStatusColor('Completed'), AppTheme.statusCompleted);
        expect(AppTheme.getStatusColor('IN_PROGRESS'), AppTheme.statusInProgress);
      });
    });

    group('getSeverityColor', () {
      test('returns low color for low', () {
        expect(AppTheme.getSeverityColor('low'), AppTheme.severityLow);
      });

      test('returns medium color for medium', () {
        expect(AppTheme.getSeverityColor('medium'), AppTheme.severityMedium);
      });

      test('returns high color for high', () {
        expect(AppTheme.getSeverityColor('high'), AppTheme.severityHigh);
      });

      test('returns critical color for critical', () {
        expect(AppTheme.getSeverityColor('critical'), AppTheme.severityCritical);
      });

      test('returns medium color for unknown severity', () {
        expect(AppTheme.getSeverityColor('unknown'), AppTheme.severityMedium);
      });

      test('is case insensitive', () {
        expect(AppTheme.getSeverityColor('LOW'), AppTheme.severityLow);
        expect(AppTheme.getSeverityColor('High'), AppTheme.severityHigh);
      });
    });

    group('getComplexityColor', () {
      test('returns low (green) for XS', () {
        expect(AppTheme.getComplexityColor('XS'), AppTheme.severityLow);
      });

      test('returns green for S', () {
        expect(AppTheme.getComplexityColor('S'), const Color(0xFF22C55E));
      });

      test('returns medium (amber) for M', () {
        expect(AppTheme.getComplexityColor('M'), AppTheme.severityMedium);
      });

      test('returns high (orange) for L', () {
        expect(AppTheme.getComplexityColor('L'), AppTheme.severityHigh);
      });

      test('returns critical (red) for XL', () {
        expect(AppTheme.getComplexityColor('XL'), AppTheme.severityCritical);
      });

      test('returns medium for unknown complexity', () {
        expect(AppTheme.getComplexityColor('XXL'), AppTheme.severityMedium);
      });

      test('is case insensitive', () {
        expect(AppTheme.getComplexityColor('xs'), AppTheme.severityLow);
        expect(AppTheme.getComplexityColor('Xl'), AppTheme.severityCritical);
      });
    });

    // Note: darkTheme tests are skipped because google_fonts requires
    // bundled fonts or network access which is not available in unit tests.
    // The theme is tested implicitly through widget tests and app execution.
    group('darkTheme', () {
      test('color constants are defined', () {
        // Test that background colors are defined
        expect(AppTheme.bgPrimary, const Color(0xFF0F172A));
        expect(AppTheme.bgSecondary, const Color(0xFF1E293B));
        expect(AppTheme.bgTertiary, const Color(0xFF334155));
        expect(AppTheme.bgCard, const Color(0xFF1E293B));
      });

      test('text colors are defined', () {
        expect(AppTheme.textPrimary, const Color(0xFFF8FAFC));
        expect(AppTheme.textSecondary, const Color(0xFF94A3B8));
        expect(AppTheme.textMuted, const Color(0xFF64748B));
      });

      test('status colors are defined', () {
        expect(AppTheme.statusPending, const Color(0xFF94A3B8));
        expect(AppTheme.statusInProgress, const Color(0xFF3B82F6));
        expect(AppTheme.statusCompleted, const Color(0xFF10B981));
        expect(AppTheme.statusFailed, const Color(0xFFEF4444));
        expect(AppTheme.statusBlocked, const Color(0xFFF59E0B));
      });

      test('severity colors are defined', () {
        expect(AppTheme.severityLow, const Color(0xFF10B981));
        expect(AppTheme.severityMedium, const Color(0xFFF59E0B));
        expect(AppTheme.severityHigh, const Color(0xFFF97316));
        expect(AppTheme.severityCritical, const Color(0xFFEF4444));
      });
    });
  });
}
