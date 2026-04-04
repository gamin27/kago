<template>
  <div style="min-height: 100vh; background: #f5f4f0; display: flex; align-items: center; justify-content: center; padding: 24px;">
    <div style="background: #fff; border-radius: 12px; box-shadow: 0 1px 4px rgba(0,0,0,0.08); padding: 32px; width: 100%; max-width: 400px;">
      <h1 style="font-size: 22px; font-weight: 700; color: #3b3a8f; margin: 0 0 24px;">新規登録</h1>

      <p v-if="error" style="color: #c0392b; margin-bottom: 16px; font-size: 14px;">{{ error }}</p>

      <form @submit.prevent="signUp">
        <div style="margin-bottom: 16px;">
          <label style="font-size: 13px; color: #c9982a; font-weight: 600;">名前</label>
          <input
            v-model="name"
            type="text"
            required
            style="display: block; width: 100%; height: 44px; margin-top: 4px; padding: 0 12px; font-size: 16px; box-sizing: border-box; border: 1.5px solid #d0c9b8; border-radius: 8px; outline: none;"
          >
        </div>
        <div style="margin-bottom: 16px;">
          <label style="font-size: 13px; color: #c9982a; font-weight: 600;">メール</label>
          <input
            v-model="email"
            type="email"
            required
            style="display: block; width: 100%; height: 44px; margin-top: 4px; padding: 0 12px; font-size: 16px; box-sizing: border-box; border: 1.5px solid #d0c9b8; border-radius: 8px; outline: none;"
          >
        </div>
        <div style="margin-bottom: 16px;">
          <label style="font-size: 13px; color: #c9982a; font-weight: 600;">パスワード</label>
          <input
            v-model="password"
            type="password"
            required
            style="display: block; width: 100%; height: 44px; margin-top: 4px; padding: 0 12px; font-size: 16px; box-sizing: border-box; border: 1.5px solid #d0c9b8; border-radius: 8px; outline: none;"
          >
        </div>
        <div style="margin-bottom: 24px;">
          <label style="font-size: 13px; color: #c9982a; font-weight: 600;">パスワード（確認）</label>
          <input
            v-model="passwordConfirmation"
            type="password"
            required
            style="display: block; width: 100%; height: 44px; margin-top: 4px; padding: 0 12px; font-size: 16px; box-sizing: border-box; border: 1.5px solid #d0c9b8; border-radius: 8px; outline: none;"
          >
        </div>

        <button
          type="submit"
          :disabled="loading"
          style="width: 100%; height: 44px; background: #c9982a; color: #fff; border: none; border-radius: 8px; font-size: 16px; font-weight: 600; cursor: pointer;"
        >
          {{ loading ? '登録中...' : '登録する' }}
        </button>
      </form>

      <p style="margin-top: 16px; text-align: center; font-size: 14px; color: #999;">
        アカウントをお持ちの方は
        <RouterLink to="/login" style="color: #3b3a8f;">ログイン</RouterLink>
      </p>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { useRouter } from 'vue-router'

const router = useRouter()
const name = ref('')
const email = ref('')
const password = ref('')
const passwordConfirmation = ref('')
const loading = ref(false)
const error = ref('')

async function signUp() {
  loading.value = true
  error.value = ''
  try {
    const res = await fetch('/users', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json', 'Accept': 'application/json' },
      credentials: 'include',
      body: JSON.stringify({
        user: {
          name: name.value,
          email: email.value,
          password: password.value,
          password_confirmation: passwordConfirmation.value,
        },
      }),
    })
    if (res.ok) {
      router.push('/login')
    } else {
      const data = await res.json()
      error.value = data.errors?.join(', ') ?? '登録に失敗しました'
    }
  } catch {
    error.value = 'ネットワークエラー'
  } finally {
    loading.value = false
  }
}
</script>
