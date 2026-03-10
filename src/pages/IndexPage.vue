<template>
  <q-page class="column q-pa-lg q-gutter-md">
    <q-card flat bordered>
      <q-card-section>
        <div class="text-subtitle1">API test</div>
        <div class="text-caption">Base URL: {{ apiBaseUrl || '(not set)' }}</div>
        <div class="text-body2 q-mt-sm">{{ apiTestMessage }}</div>
      </q-card-section>
    </q-card>

    <example-component
      title="Example component"
      active
      :todos="todos"
      :meta="meta"
    ></example-component>
  </q-page>
</template>

<script setup lang="ts">
import { onMounted, ref } from 'vue';
import type { Todo, Meta } from 'components/models';
import ExampleComponent from 'components/ExampleComponent.vue';
import { api } from 'boot/axios';

const todos = ref<Todo[]>([
  {
    id: 1,
    content: 'ct1'
  },
  {
    id: 2,
    content: 'ct2'
  },
  {
    id: 3,
    content: 'ct3'
  },
  {
    id: 4,
    content: 'ct4'
  },
  {
    id: 5,
    content: 'ct5'
  }
]);

const meta = ref<Meta>({
  totalCount: 1200
});

const apiBaseUrl = import.meta.env.VITE_BASE_URL;
const apiTestMessage = ref('Calling API...');

onMounted(async () => {
  try {
    const response = await api.get('/docs.jsonld');
    apiTestMessage.value = `API OK (HTTP ${response.status})`;
    const responseData = await api.get('/greetings');
    console.log(responseData.data);
  } catch (error) {
    apiTestMessage.value = `API error: ${String(error)}`;
  }
});
</script>
