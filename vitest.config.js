
/// <reference types="vitest" />

import { defineConfig } from "vite";

/*
  Basic Vitest configuration for Clarinet projects.
  The Clarinet SDK may have import issues, so we'll use a simpler setup for now.
*/

export default defineConfig({
  test: {
    environment: "node", // using node environment instead of clarinet for now
    pool: "forks",
    poolOptions: {
      threads: { singleThread: true },
      forks: { singleFork: true },
    },
    setupFiles: [
      // custom setup files can be added here
    ],
  },
});

