<script setup lang="ts">
import { ref } from 'vue';

const wasmResult = ref('');

async function loadWasm() {
  try {
    const wasm = await import('../../public/wasm/agent_dashboard_wasm.js');
    await wasm.default();
    const greeting = wasm.greet('Agent');
    const stats = wasm.compute_stats(10, 5, 3);
    wasmResult.value = `${greeting}\nStats: ${stats}`;
  } catch (e) {
    wasmResult.value = 'WASM 模块尚未构建，请运行 pnpm wasm:build';
  }
}
</script>

<template>
  <main class="mx-auto flex max-w-4xl flex-1 flex-col items-center justify-center px-6 text-center">
    <h1 class="text-hero mb-4 text-5xl font-bold tracking-tight">Agent Dashboard</h1>
    <p class="mb-8 text-xl text-gray-500 dark:text-gray-400">
      Rust 后端 + Vue3 前端 + WASM 一体化的 Agent 监控看板
    </p>
    <div class="flex gap-4">
      <a
        href="/dashboard"
        class="rounded-lg bg-gray-900 px-6 py-3 font-medium text-white transition hover:bg-gray-700 dark:bg-white dark:text-gray-900 dark:hover:bg-gray-200"
      >
        进入看板
      </a>
      <button
        @click="loadWasm"
        class="rounded-lg border border-gray-300 px-6 py-3 font-medium transition hover:bg-gray-100 dark:border-gray-700 dark:hover:bg-gray-800"
      >
        测试 WASM
      </button>
    </div>
    <pre v-if="wasmResult" class="mt-6 rounded-lg bg-gray-100 p-4 text-left text-sm dark:bg-gray-800">{{ wasmResult }}</pre>
  </main>
</template>
