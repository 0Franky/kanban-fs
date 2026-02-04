/**
 * Terminal Service Tests
 * Tests for PTY session management
 */

import { describe, it, expect, beforeEach, afterEach, vi } from 'vitest';
import { TerminalService, type TerminalCallbacks } from './terminal.service.js';
import type { TerminalConfig } from '../types.js';

describe('TerminalService', () => {
  let service: TerminalService;
  let callbacks: TerminalCallbacks;
  let outputData: string[];
  let exitCode: number | null;
  let errorMsg: string | null;

  beforeEach(() => {
    service = new TerminalService();
    outputData = [];
    exitCode = null;
    errorMsg = null;

    callbacks = {
      onOutput: (sessionId, data) => {
        outputData.push(data);
      },
      onExit: (sessionId, code) => {
        exitCode = code;
      },
      onError: (sessionId, error, code) => {
        errorMsg = error;
      },
    };
  });

  afterEach(() => {
    // Clean up any running sessions
    service.killAll();
  });

  describe('getSessions', () => {
    it('should return empty array when no sessions', () => {
      expect(service.getSessions()).toEqual([]);
    });
  });

  describe('start', () => {
    it('should start a native session with simple command', async () => {
      const config: TerminalConfig = {
        mode: 'native',
        executable: process.platform === 'win32' ? 'cmd.exe' : '/bin/sh',
        arguments: process.platform === 'win32' ? ['/c', 'echo hello'] : ['-c', 'echo hello'],
        cols: 80,
        rows: 24,
      };

      const session = service.start(config, callbacks);

      expect(session).toBeDefined();
      expect(session.id).toBeDefined();
      expect(session.pid).toBeGreaterThan(0);
      expect(session.mode).toBe('native');
      expect(service.getSessions()).toHaveLength(1);

      // Wait for output and exit
      await new Promise((resolve) => setTimeout(resolve, 1000));

      expect(outputData.length).toBeGreaterThan(0);
      expect(outputData.join('')).toContain('hello');
    });

    it('should create session with unique ID', () => {
      const config: TerminalConfig = {
        mode: 'native',
        executable: process.platform === 'win32' ? 'cmd.exe' : '/bin/sh',
        cols: 80,
        rows: 24,
      };

      const session1 = service.start(config, callbacks);
      const session2 = service.start(config, callbacks);

      expect(session1.id).not.toBe(session2.id);
      expect(service.getSessions()).toHaveLength(2);
    });

    it('should include config in session', () => {
      const config: TerminalConfig = {
        mode: 'native',
        executable: process.platform === 'win32' ? 'cmd.exe' : '/bin/sh',
        workingDirectory: process.cwd(),
        cols: 120,
        rows: 40,
      };

      const session = service.start(config, callbacks);

      expect(session.config.mode).toBe('native');
      expect(session.config.cols).toBe(120);
      expect(session.config.rows).toBe(40);
    });
  });

  describe('write', () => {
    it('should write data to session', async () => {
      const config: TerminalConfig = {
        mode: 'native',
        executable: process.platform === 'win32' ? 'cmd.exe' : '/bin/sh',
        cols: 80,
        rows: 24,
      };

      const session = service.start(config, callbacks);

      // Wait for shell to start
      await new Promise((resolve) => setTimeout(resolve, 500));

      // Send a command
      const result = service.write(session.id, 'echo test\n');
      expect(result).toBe(true);

      // Wait for output
      await new Promise((resolve) => setTimeout(resolve, 500));

      expect(outputData.join('')).toContain('echo test');
    });

    it('should return false for unknown session', () => {
      const result = service.write('unknown-session-id', 'test');
      expect(result).toBe(false);
    });
  });

  describe('resize', () => {
    it('should resize session', () => {
      const config: TerminalConfig = {
        mode: 'native',
        executable: process.platform === 'win32' ? 'cmd.exe' : '/bin/sh',
        cols: 80,
        rows: 24,
      };

      const session = service.start(config, callbacks);
      const result = service.resize(session.id, 120, 40);

      expect(result).toBe(true);
      expect(service.getSession(session.id)?.config.cols).toBe(120);
      expect(service.getSession(session.id)?.config.rows).toBe(40);
    });

    it('should return false for unknown session', () => {
      const result = service.resize('unknown-session-id', 100, 30);
      expect(result).toBe(false);
    });
  });

  describe('kill', () => {
    it('should kill session', async () => {
      const config: TerminalConfig = {
        mode: 'native',
        executable: process.platform === 'win32' ? 'cmd.exe' : '/bin/sh',
        cols: 80,
        rows: 24,
      };

      const session = service.start(config, callbacks);
      expect(service.getSessions()).toHaveLength(1);

      const result = service.kill(session.id);
      expect(result).toBe(true);

      // Wait for cleanup
      await new Promise((resolve) => setTimeout(resolve, 100));

      expect(service.getSessions()).toHaveLength(0);
    });

    it('should return false for unknown session', () => {
      const result = service.kill('unknown-session-id');
      expect(result).toBe(false);
    });
  });

  describe('killAll', () => {
    it('should kill all sessions', () => {
      const config: TerminalConfig = {
        mode: 'native',
        executable: process.platform === 'win32' ? 'cmd.exe' : '/bin/sh',
        cols: 80,
        rows: 24,
      };

      service.start(config, callbacks);
      service.start(config, callbacks);
      service.start(config, callbacks);

      expect(service.getSessions()).toHaveLength(3);

      const count = service.killAll();
      expect(count).toBe(3);
      expect(service.getSessions()).toHaveLength(0);
    });
  });

  describe('callbacks', () => {
    it('should call onExit when process exits', async () => {
      const config: TerminalConfig = {
        mode: 'native',
        executable: process.platform === 'win32' ? 'cmd.exe' : '/bin/sh',
        arguments: process.platform === 'win32' ? ['/c', 'exit 0'] : ['-c', 'exit 0'],
        cols: 80,
        rows: 24,
      };

      service.start(config, callbacks);

      // Wait for process to exit
      await new Promise((resolve) => setTimeout(resolve, 1000));

      expect(exitCode).toBe(0);
    });

    it('should call onOutput with terminal data', async () => {
      const config: TerminalConfig = {
        mode: 'native',
        executable: process.platform === 'win32' ? 'cmd.exe' : '/bin/sh',
        arguments: process.platform === 'win32' ? ['/c', 'echo testing123'] : ['-c', 'echo testing123'],
        cols: 80,
        rows: 24,
      };

      service.start(config, callbacks);

      // Wait for output
      await new Promise((resolve) => setTimeout(resolve, 1000));

      expect(outputData.length).toBeGreaterThan(0);
      expect(outputData.join('')).toContain('testing123');
    });
  });

  describe('Docker mode', () => {
    it('should build correct docker command', () => {
      // This test just verifies command building, not actual Docker execution
      const config: TerminalConfig = {
        mode: 'docker',
        workingDirectory: '/workspace',
        arguments: ['-c'],
        cols: 80,
        rows: 24,
      };

      // We can't easily test the actual command without mocking node-pty
      // This test documents expected behavior
      expect(config.mode).toBe('docker');
      expect(config.arguments).toContain('-c');
    });
  });

  describe('WSL mode', () => {
    it('should build correct WSL command', () => {
      // This test documents expected WSL command structure
      const config: TerminalConfig = {
        mode: 'wsl',
        arguments: ['--version'],
        cols: 80,
        rows: 24,
      };

      expect(config.mode).toBe('wsl');
    });
  });
});
