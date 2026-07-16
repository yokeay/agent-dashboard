<script setup lang="ts">
import { ref, onMounted } from 'vue';

const backendStatus = ref<'loading' | 'ok' | 'error'>('loading');
const apiVersion = ref('');

onMounted(async () => {
  try {
    const res = await fetch('/api/health');
    const data = await res.json();
    apiVersion.value = data.version;
    backendStatus.value = 'ok';
  } catch {
    backendStatus.value = 'error';
  }
});
</script>

<template>
  <div class="flex h-full flex-col">
    <header class="flex items-center justify-between border-b px-6 py-4 dark:border-gray-800">
      <h1 class="text-xl font-semibold">Agent Dashboard</h1>
      <div class="flex items-center gap-3 text-sm">
        <span
          class="inline-flex items-center gap-1.5 rounded-full px-3 py-1 text-xs font-medium"
          :class="{
            'bg-green-100 text-green-700 dark:bg-green-900/30 dark:text-green-400': backendStatus === 'ok',
            'bg-red-100 text-red-700 dark:bg-red-900/30 dark:text-red-400': backendStatus === 'error',
            'bg-gray-100 text-gray-500': backendStatus === 'loading',
          }"
        >
          <span
            class="h-1.5 w-1.5 rounded-full"
            :class="{
              'bg-green-500': backendStatus === 'ok',
              'bg-red-500': backendStatus === 'error',
              'bg-gray-400 animate-pulse': backendStatus === 'loading',
            }"
          />
          {{ backendStatus === 'ok' ? 'Connected' : backendStatus === 'error' ? 'Disconnected' : 'Connecting...' }}
        </span>
        <span class="text-gray-400">v{{ apiVersion || '0.1.0' }}</span>
      </div>
    </header>

    <main class="flex-1 p-6">
      <div class="grid grid-cols-1 gap-6 md:grid-cols-2 lg:grid-cols-4">
        <div class="rounded-xl border p-5 dark:border-gray-800">
          <p class="text-sm text-gray-500">Total Agents</p>
          <p class="mt-2 text-3xl font-bold">--</p>
        </div>
        <div class="rounded-xl border p-5 dark:border-gray-800">
          <p class="text-sm text-gray-500">Active</p>
          <p class="mt-2 text-3xl font-bold">--</p>
        </div>
        <div class="rounded-xl border p-5 dark:border-gray-800">
          <p class="text-sm text-gray-500">Idle</p>
          <p class="mt-2 text-3xl font-bold">--</p>
        </div>
        <div class="rounded-xl border p-5 dark:border-gray-800">
          <p class="text-sm text-gray-500">Errors</p>
          <p class="mt-2 text-3xl font-bold">--</p>
        </div>
      </div>
    </main>
  </div>
</template>
