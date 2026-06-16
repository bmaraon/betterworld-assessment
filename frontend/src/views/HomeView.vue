<script setup>
import { onMounted, ref } from 'vue';
import api from '../api/client';

const health = ref(null);
const error = ref(null);
const loading = ref(true);

onMounted(async () => {
    try {
        const { data } = await api.get('/health');
        health.value = data;
    } catch (err) {
        error.value = err.response?.data?.message ?? err.message;
    } finally {
        loading.value = false;
    }
});
</script>

<template>
    <section class="card">
        <p class="eyebrow">Vue SPA</p>
        <h1>Betterworld Assessment</h1>
        <p class="lede">
            This UI is served by Vue. Laravel on the same host handles
            <code>/api/*</code> as the API gateway.
        </p>

        <div v-if="loading" class="status">Checking API health...</div>

        <div v-else-if="error" class="status error">
            API unavailable: {{ error }}
        </div>

        <div v-else class="status success">
            API health: {{ health.status }} ({{ health.service }})
        </div>
    </section>
</template>
