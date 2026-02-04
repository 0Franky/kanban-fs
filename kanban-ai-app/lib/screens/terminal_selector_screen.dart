import 'package:flutter/material.dart';
import 'terminal_test_screen.dart';
import 'terminal_process_test_screen.dart';
import 'terminal_pty_test_screen.dart';
import 'terminal_stream_screen.dart';

/// Screen to select between different terminal implementations for testing
class TerminalSelectorScreen extends StatelessWidget {
  const TerminalSelectorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terminal Implementation Tester'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.terminal, size: 48, color: Colors.blue),
              const SizedBox(height: 16),
              const Text(
                'Select Terminal Implementation',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Test different approaches to run Claude Code CLI',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 32),

              // Option 0: WebSocket Stream (RECOMMENDED)
              _buildOption(
                context,
                title: 'WebSocket Stream (Recommended)',
                subtitle: 'PTY on MCP server via WebSocket',
                description: 'PTY runs on Node.js MCP server, avoids ConPTY issues.\n'
                    'Requires MCP server running: npm run start:http',
                icon: Icons.cloud_sync,
                color: Colors.teal,
                recommended: true,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TerminalStreamScreen()),
                ),
              ),
              const SizedBox(height: 16),

              // Option 1: flutter_pty
              _buildOption(
                context,
                title: 'flutter_pty',
                subtitle: 'ConPTY via flutter_pty package',
                description: 'Full terminal emulation with ConPTY.\n'
                    'Known issue: crashes with Claude on Windows.',
                icon: Icons.terminal,
                color: Colors.blue,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TerminalTestScreen()),
                ),
              ),
              const SizedBox(height: 16),

              // Option 2: pty package
              _buildOption(
                context,
                title: 'pty package',
                subtitle: 'Alternative PTY implementation',
                description: 'Uses pty: ^0.1.1 from pub.dev.\n'
                    'Different implementation, might work better.',
                icon: Icons.code,
                color: Colors.purple,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TerminalPtyTestScreen()),
                ),
              ),
              const SizedBox(height: 16),

              // Option 3: dart:io Process
              _buildOption(
                context,
                title: 'dart:io Process',
                subtitle: 'Simple stdin/stdout pipes',
                description: 'No PTY, just pipes.\n'
                    'Claude needs TTY, so this won\'t work interactively.',
                icon: Icons.settings_input_component,
                color: Colors.orange,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TerminalProcessTestScreen()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOption(
    BuildContext context, {
    required String title,
    required String subtitle,
    required String description,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
    bool recommended = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: 500),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(recommended ? 0.15 : 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withOpacity(recommended ? 0.6 : 0.3),
            width: recommended ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      if (recommended) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: color,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'BEST',
                            style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ],
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(color: color, fontWeight: FontWeight.w500, fontSize: 13),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: color, size: 18),
          ],
        ),
      ),
    );
  }
}
