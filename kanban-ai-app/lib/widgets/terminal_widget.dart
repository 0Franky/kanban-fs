import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:xterm/xterm.dart';
import '../models/terminal_config.dart';
import '../providers/terminal_provider.dart';
import '../services/terminal_service.dart';
import '../theme/app_theme.dart';

/// Widget that displays an interactive terminal with toolbar controls.
/// Use this widget anywhere you need to run Claude interactively.
class TerminalWidget extends ConsumerStatefulWidget {
  /// Unique session ID for this terminal
  final String sessionId;

  /// Terminal configuration (required to start)
  final TerminalConfig? config;

  /// Whether to auto-start when widget is mounted
  final bool autoStart;

  /// Callback when terminal status changes
  final void Function(TerminalStatus status)? onStatusChanged;

  /// Callback when terminal completes
  final void Function(int exitCode)? onCompleted;

  /// Whether to show the toolbar
  final bool showToolbar;

  /// Whether to show the input field
  final bool showInputField;

  /// Custom height (null = expand to fill)
  final double? height;

  const TerminalWidget({
    super.key,
    required this.sessionId,
    this.config,
    this.autoStart = false,
    this.onStatusChanged,
    this.onCompleted,
    this.showToolbar = true,
    this.showInputField = true,
    this.height,
  });

  @override
  ConsumerState<TerminalWidget> createState() => _TerminalWidgetState();
}

class _TerminalWidgetState extends ConsumerState<TerminalWidget> {
  final _inputController = TextEditingController();
  final _inputFocusNode = FocusNode();
  TerminalService? _service;
  TerminalSessionState? _currentState;

  @override
  void initState() {
    super.initState();
    // Delay initialization to avoid modifying provider during build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initTerminal();
    });
  }

  Future<void> _initTerminal() async {
    final manager = ref.read(terminalManagerProvider.notifier);
    _service = manager.getOrCreate(widget.sessionId);

    // Listen to state changes
    _service!.stateStream.listen((state) {
      if (mounted) {
        setState(() => _currentState = state);
        widget.onStatusChanged?.call(state.status);

        if (state.status == TerminalStatus.completed ||
            state.status == TerminalStatus.failed ||
            state.status == TerminalStatus.killed) {
          widget.onCompleted?.call(state.exitCode ?? -1);
        }
      }
    });

    // Auto-start if configured
    if (widget.autoStart && widget.config != null) {
      await _startTerminal();
    }
  }

  Future<void> _startTerminal() async {
    if (widget.config == null) return;

    try {
      final manager = ref.read(terminalManagerProvider.notifier);
      _service = await manager.startSession(widget.config!);
      setState(() {});
    } catch (e) {
      _showError('Failed to start terminal: $e');
    }
  }

  Future<void> _stopTerminal() async {
    // await _service?.stop();
  }

  Future<void> _killTerminal() async {
    // await _service?.kill();
  }

  Future<void> _sendInput(String input) async {
    if (_service == null || !_service!.isRunning) return;
    // await _service!.sendInput('$input\n');
    _inputController.clear();
  }

  Future<void> _interrupt() async {
    // await _service?.interrupt();
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  void dispose() {
    _inputController.dispose();
    _inputFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final status = _currentState?.status ?? TerminalStatus.idle;
    final isRunning = status == TerminalStatus.running;
    final isStarting = status == TerminalStatus.starting;

    Widget terminalContent = _service != null
        ? TerminalView(
            _service!.terminal,
            autofocus: false,
            hardwareKeyboardOnly: true,  // Bypass text input system to avoid Windows PlatformException
            backgroundOpacity: 1.0,
            textStyle: TerminalStyle(
              fontSize: 14,
              fontFamily: 'JetBrains Mono, Consolas, monospace',
            ),
            theme: _buildTerminalTheme(context),
          )
        : const Center(
            child: Text(
              'Terminal not initialized',
              style: TextStyle(color: Colors.grey),
            ),
          );

    if (widget.height != null) {
      terminalContent = SizedBox(
        height: widget.height,
        child: terminalContent,
      );
    } else {
      terminalContent = Expanded(child: terminalContent);
    }

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: _getStatusBorderColor(status),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Toolbar
          if (widget.showToolbar) _buildToolbar(status, isRunning, isStarting),

          // Terminal view
          terminalContent,

          // Input field
          if (widget.showInputField && isRunning) _buildInputField(),
        ],
      ),
    );
  }

  Widget _buildToolbar(TerminalStatus status, bool isRunning, bool isStarting) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF2D2D2D),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(7)),
      ),
      child: Row(
        children: [
          // Status indicator
          _buildStatusIndicator(status),
          const SizedBox(width: 12),

          // Session ID
          Text(
            widget.sessionId,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontFamily: 'monospace',
            ),
          ),

          const Spacer(),

          // Control buttons
          if (!isRunning && !isStarting && widget.config != null)
            _buildIconButton(
              icon: Icons.play_arrow,
              tooltip: 'Start',
              onPressed: _startTerminal,
              color: Colors.green,
            ),

          if (isRunning) ...[
            _buildIconButton(
              icon: Icons.stop,
              tooltip: 'Interrupt (Ctrl+C)',
              onPressed: _interrupt,
              color: Colors.orange,
            ),
            const SizedBox(width: 4),
            _buildIconButton(
              icon: Icons.close,
              tooltip: 'Kill',
              onPressed: _killTerminal,
              color: Colors.red,
            ),
          ],

          if (isStarting)
            const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
        ],
      ),
    );
  }

  Widget _buildStatusIndicator(TerminalStatus status) {
    final color = _getStatusColor(status);
    final icon = _getStatusIcon(status);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: status == TerminalStatus.running
                ? [BoxShadow(color: color.withOpacity(0.5), blurRadius: 6)]
                : null,
          ),
        ),
        const SizedBox(width: 6),
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Text(
          _getStatusText(status),
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildIconButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback onPressed,
    Color? color,
  }) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Icon(icon, size: 20, color: color ?? Colors.white70),
        ),
      ),
    );
  }

  Widget _buildInputField() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: const BoxDecoration(
        color: Color(0xFF2D2D2D),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(7)),
      ),
      child: Row(
        children: [
          const Text(
            '›',
            style: TextStyle(
              color: Colors.green,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _inputController,
              focusNode: _inputFocusNode,
              style: const TextStyle(
                color: Colors.white,
                fontFamily: 'monospace',
                fontSize: 14,
              ),
              decoration: const InputDecoration(
                hintText: 'Type additional input...',
                hintStyle: TextStyle(color: Colors.white38),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
              onSubmitted: _sendInput,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send, size: 18),
            color: Colors.blue,
            onPressed: () => _sendInput(_inputController.text),
            tooltip: 'Send',
          ),
        ],
      ),
    );
  }

  TerminalTheme _buildTerminalTheme(BuildContext context) {
    return TerminalTheme(
      cursor: const Color(0xFFAEAFAD),
      selection: const Color(0xFF264F78),
      foreground: const Color(0xFFCCCCCC),
      background: const Color(0xFF1E1E1E),
      black: const Color(0xFF000000),
      red: const Color(0xFFCD3131),
      green: const Color(0xFF0DBC79),
      yellow: const Color(0xFFE5E510),
      blue: const Color(0xFF2472C8),
      magenta: const Color(0xFFBC3FBC),
      cyan: const Color(0xFF11A8CD),
      white: const Color(0xFFE5E5E5),
      brightBlack: const Color(0xFF666666),
      brightRed: const Color(0xFFF14C4C),
      brightGreen: const Color(0xFF23D18B),
      brightYellow: const Color(0xFFF5F543),
      brightBlue: const Color(0xFF3B8EEA),
      brightMagenta: const Color(0xFFD670D6),
      brightCyan: const Color(0xFF29B8DB),
      brightWhite: const Color(0xFFFFFFFF),
      searchHitBackground: const Color(0xFFFFFF00),
      searchHitBackgroundCurrent: const Color(0xFFFF6600),
      searchHitForeground: const Color(0xFF000000),
    );
  }

  Color _getStatusColor(TerminalStatus status) {
    switch (status) {
      case TerminalStatus.idle:
        return Colors.grey;
      case TerminalStatus.starting:
        return Colors.blue;
      case TerminalStatus.running:
        return Colors.green;
      case TerminalStatus.completed:
        return Colors.teal;
      case TerminalStatus.failed:
        return Colors.red;
      case TerminalStatus.killed:
        return Colors.orange;
    }
  }

  Color _getStatusBorderColor(TerminalStatus status) {
    switch (status) {
      case TerminalStatus.running:
        return Colors.green.withOpacity(0.5);
      case TerminalStatus.failed:
        return Colors.red.withOpacity(0.5);
      case TerminalStatus.completed:
        return Colors.teal.withOpacity(0.5);
      default:
        return Colors.grey.withOpacity(0.3);
    }
  }

  IconData _getStatusIcon(TerminalStatus status) {
    switch (status) {
      case TerminalStatus.idle:
        return Icons.terminal;
      case TerminalStatus.starting:
        return Icons.hourglass_empty;
      case TerminalStatus.running:
        return Icons.play_circle;
      case TerminalStatus.completed:
        return Icons.check_circle;
      case TerminalStatus.failed:
        return Icons.error;
      case TerminalStatus.killed:
        return Icons.cancel;
    }
  }

  String _getStatusText(TerminalStatus status) {
    switch (status) {
      case TerminalStatus.idle:
        return 'Idle';
      case TerminalStatus.starting:
        return 'Starting...';
      case TerminalStatus.running:
        return 'Running';
      case TerminalStatus.completed:
        return 'Completed';
      case TerminalStatus.failed:
        return 'Failed';
      case TerminalStatus.killed:
        return 'Killed';
    }
  }
}

/// Collapsible terminal panel that can be expanded/minimized
class CollapsibleTerminalPanel extends ConsumerStatefulWidget {
  final String sessionId;
  final TerminalConfig? config;
  final bool autoStart;
  final String title;
  final bool initiallyExpanded;
  final void Function(TerminalStatus status)? onStatusChanged;

  const CollapsibleTerminalPanel({
    super.key,
    required this.sessionId,
    this.config,
    this.autoStart = false,
    this.title = 'Terminal',
    this.initiallyExpanded = false,
    this.onStatusChanged,
  });

  @override
  ConsumerState<CollapsibleTerminalPanel> createState() =>
      _CollapsibleTerminalPanelState();
}

class _CollapsibleTerminalPanelState
    extends ConsumerState<CollapsibleTerminalPanel> {
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
  }

  @override
  Widget build(BuildContext context) {
    final isRunning = ref.watch(terminalRunningProvider(widget.sessionId));

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      child: Column(
        children: [
          // Header bar (always visible)
          InkWell(
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: _isExpanded
                    ? const BorderRadius.vertical(top: Radius.circular(8))
                    : BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    _isExpanded
                        ? Icons.keyboard_arrow_down
                        : Icons.keyboard_arrow_right,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.terminal,
                    size: 18,
                    color: isRunning ? Colors.green : null,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    widget.title,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  if (isRunning) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'RUNNING',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),

          // Terminal content (collapsible)
          if (_isExpanded)
            Container(
              height: 400,
              decoration: BoxDecoration(
                borderRadius:
                    const BorderRadius.vertical(bottom: Radius.circular(8)),
              ),
              clipBehavior: Clip.antiAlias,
              child: TerminalWidget(
                sessionId: widget.sessionId,
                config: widget.config,
                autoStart: widget.autoStart,
                onStatusChanged: widget.onStatusChanged,
                showToolbar: true,
                showInputField: true,
              ),
            ),
        ],
      ),
    );
  }
}
