import { defineConfig } from 'vitest/config';
import path from 'path';

export default defineConfig({
  test: {
    name: 'frontend',
    environment: 'jsdom',
    globals: true,
    setupFiles: ['../tests/setup-frontend.ts'],
    include: [
      'client/**/*.{test,spec}.ts',
      'client/**/*.{test,spec}.tsx',
    ],
    coverage: {
      provider: 'v8',
      reporter: ['text', 'html', 'lcov'],
      reportsDirectory: './coverage/frontend',
      include: [
        'client/lib/**/*.{ts,tsx}',
      ],
      exclude: [
        'client/**/*.test.{ts,tsx}',
        'client/vite-env.d.ts',
        'client/components/**',
        'client/pages/**',
        'client/hooks/**',
        'client/lib/supabase.ts',
        'client/App.tsx',
      ],
      thresholds: {
        global: {
          branches: 100,
          functions: 100,
          lines: 100,
          statements: 100,
        },
      },
    },
  },
  resolve: {
    alias: {
      '@': path.resolve(__dirname, './'),
      '@shared': path.resolve(__dirname, '../shared'),
    },
  },
});
