import type { RouteRecordRaw } from 'vue-router'
import ItemList from '../components/ItemList.vue'
import LoginForm from '../components/LoginForm.vue'
import SignUpForm from '../components/SignUpForm.vue'

export const routes: RouteRecordRaw[] = [
  { path: '/', component: ItemList },
  { path: '/login', component: LoginForm },
  { path: '/sign_up', component: SignUpForm },
]
