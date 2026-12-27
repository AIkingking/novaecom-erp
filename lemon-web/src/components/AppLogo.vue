<template>
  <svg :width="size" :height="size" viewBox="0 0 32 32" aria-hidden="true">
    <defs>
      <linearGradient :id="`${gid}-bg`" x1="0" y1="0" x2="1" y2="1">
        <stop offset="0" stop-color="#1e40af" />
        <stop offset="0.55" stop-color="#2563eb" />
        <stop offset="1" stop-color="#06b6d4" />
      </linearGradient>
      <linearGradient :id="`${gid}-star`" x1="0" y1="0" x2="1" y2="1">
        <stop offset="0" stop-color="#ffffff" />
        <stop offset="1" stop-color="#dbeafe" />
      </linearGradient>
    </defs>
    <rect width="32" height="32" rx="8" :fill="`url(#${gid}-bg)`" />
    <!-- 星轨：环绕北极星的两段弧线，寓意全球航线 -->
    <path d="M5.5 19.5A11 11 0 0 1 24 9.2" fill="none" stroke="#93c5fd" stroke-width="1.15" stroke-linecap="round" opacity="0.75" />
    <path d="M26.5 12.5A11 11 0 0 1 8 22.8" fill="none" stroke="#a5f3fc" stroke-width="1.15" stroke-linecap="round" opacity="0.75" />
    <!-- 北极星 / 罗盘指针 -->
    <path d="M16 5.8l2.5 7.7 7.7 2.5-7.7 2.5L16 26.2l-2.5-7.7L5.8 16l7.7-2.5z" :fill="`url(#${gid}-star)`" />
    <circle cx="16" cy="16" r="2.1" fill="#1d4ed8" />
    <!-- 伴星 -->
    <circle cx="25.2" cy="7.4" r="1.2" fill="#e0f2fe" />
  </svg>
</template>

<script setup>
import { useId } from 'vue'

defineProps({ size: { type: Number, default: 32 } })

// 同一页面可能有多个 Logo（其中一个被隐藏时共享的渐变会失效），每个实例使用独立的渐变 id
const gid = `app-logo-${useId()}`
</script>
