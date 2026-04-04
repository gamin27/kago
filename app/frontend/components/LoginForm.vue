<template>
  <div style="max-width: 400px; margin: 100px auto; padding: 24px;">
    <h1>ログイン</h1>
    <p v-if="error" style="color: red;">{{ error }}</p>
    <form @submit.prevent="login">
      <div>
        <label>メール</label><br>
        <input v-model="email" type="email" required style="width: 100%; margin: 4px 0 12px;">
      </div>
      <div>
        <label>パスワード</label><br>
        <input v-model="password" type="password" required style="width: 100%; margin: 4px 0 12px;">
      </div>
      <button type="submit" :disabled="loading">
        {{ loading ? '...' : 'ログイン' }}
      </button>
    </form>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { useRouter } from 'vue-router'

const router = useRouter()
const email = ref('')
const password = ref('')
const loading = ref(false)
const error = ref('')

async function login() {
  loading.value = true
  error.value = ''
  try {
    const res = await fetch('/users/sign_in', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json', 'Accept': 'application/json' },
      credentials: 'include',
      body: JSON.stringify({ user: { email: email.value, password: password.value } }),
    })
    if (res.ok) {
      router.push('/')
    } else {
      error.value = 'メールアドレスまたはパスワードが違います'
    }
  } catch {
    error.value = 'ネットワークエラー'
  } finally {
    loading.value = false
  }
}
</script>
