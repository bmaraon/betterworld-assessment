<script setup>
import { RouterLink, RouterView } from 'vue-router';
</script>

<template>
    <div class="layout">
        <header class="header">
            <RouterLink to="/" class="brand">Betterworld</RouterLink>
            <nav class="nav">
                <RouterLink to="/">Home</RouterLink>
            </nav>
        </header>

        <main class="main">
            <RouterView />
        </main>
    </div>
</template>
