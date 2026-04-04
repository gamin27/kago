import type { RouteRecordRaw } from 'vue-router'
import ItemList from '../components/ItemList.vue'
import LoginForm from '../components/LoginForm.vue'

export const routes: RouteRecordRaw[] = [
  { path: '/', component: ItemList },
  { path: '/login', component: LoginForm },
]
