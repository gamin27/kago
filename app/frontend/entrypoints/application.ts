import { createApp } from 'vue'
import { ApolloClient, InMemoryCache, createHttpLink } from '@apollo/client/core'
import { DefaultApolloClient } from '@vue/apollo-composable'
import { createRouter, createWebHistory } from 'vue-router'
import App from '../App.vue'
import { routes } from '../router'

const httpLink = createHttpLink({
  uri: '/graphql',
  credentials: 'include',
})

const apolloClient = new ApolloClient({
  link: httpLink,
  cache: new InMemoryCache(),
})

const router = createRouter({
  history: createWebHistory(),
  routes,
})

const app = createApp(App)

app.provide(DefaultApolloClient, apolloClient)
app.use(router)
app.mount('#app')
