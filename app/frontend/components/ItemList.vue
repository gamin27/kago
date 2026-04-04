<template>
  <div style="background: #f5f4f0; display: flex; flex-direction: column; height: 100dvh;">
    <div style="flex: 1; overflow-y: auto; max-width: 560px; width: 100%; margin: 0 auto; padding: max(32px, env(safe-area-inset-top)) 20px 20px; box-sizing: border-box;">

      <h1 style="font-size: 22px; font-weight: 700; color: #3b3a8f; margin: 0 0 24px;">
        買い物リスト
      </h1>

      <p v-if="loading" style="color: #b89a3a;">読み込み中...</p>
      <div v-else>
        <div style="background: #fff; border-radius: 12px; box-shadow: 0 1px 4px rgba(0,0,0,0.08); overflow: hidden;">
          <ul style="list-style: none; margin: 0; padding: 0;">
            <li
              v-for="item in result?.items?.filter((i: any) => !i.hidden)"
              :key="item.id"
              style="border-bottom: 1px solid #f0ede6;"
            >
              <label style="display: flex; align-items: center; gap: 12px; padding: 14px 16px; cursor: pointer;">
                <input
                  type="checkbox"
                  :checked="item.status !== 'pending'"
                  :disabled="item.status !== 'pending'"
                  @change="buy(item.id)"
                  style="width: 18px; height: 18px; accent-color: #c9982a; cursor: pointer; flex-shrink: 0;"
                >
                <span :style="item.status !== 'pending'
                  ? 'text-decoration: line-through; color: #bbb; font-size: 16px;'
                  : 'color: #333; font-size: 16px;'">
                  {{ item.product.name }}
                </span>
              </label>
            </li>
          </ul>
        </div>

        <button
          @click="hideCompleted"
          style="margin-top: 16px; background: none; border: none; color: #b89a3a; font-size: 14px; cursor: pointer; padding: 0;"
        >
          完了済みを削除
        </button>
      </div>
    </div>

    <footer style="background: #fff; border-top: 1px solid #ede9df; padding: 12px 16px; padding-bottom: max(12px, env(safe-area-inset-bottom)); flex-shrink: 0;">
    <form @submit.prevent="addItem" style="display: flex; gap: 8px; max-width: 560px; margin: 0 auto;">
      <div style="flex: 1; position: relative;">
        <input
          v-model="newItemName"
          placeholder="商品名を入力"
          required
          autocomplete="off"
          style="width: 100%; height: 44px; padding: 0 12px; font-size: 16px; box-sizing: border-box; border: 1.5px solid #d0c9b8; border-radius: 8px; outline: none; color: #333;"
          @focus="(e) => { (e.target as HTMLInputElement).style.borderColor = '#3b3a8f'; showSuggestions = true }"
          @blur="(e) => { (e.target as HTMLInputElement).style.borderColor = '#d0c9b8'; hideSuggestions() }"
          @input="onInput"
        >
        <ul
          v-if="showSuggestions && suggestions.length"
          style="position: absolute; bottom: 100%; left: 0; right: 0; background: #fff; border: 1.5px solid #3b3a8f; border-radius: 8px; list-style: none; margin: 0 0 4px; padding: 4px 0; max-height: 200px; overflow-y: auto; box-shadow: 0 -2px 8px rgba(0,0,0,0.08);"
        >
          <li
            v-for="p in suggestions"
            :key="p.id"
            @mousedown.prevent="selectSuggestion(p.name)"
            style="padding: 10px 14px; cursor: pointer; font-size: 16px; color: #333;"
          >
            {{ p.name }}
          </li>
        </ul>
      </div>
      <button
        type="submit"
        :disabled="adding"
        style="height: 44px; padding: 0 20px; font-size: 16px; font-weight: 600; white-space: nowrap; background: #c9982a; color: #fff; border: none; border-radius: 8px; cursor: pointer;"
      >
        {{ adding ? '...' : '追加' }}
      </button>
    </form>
    </footer>
  </div>
</template>

<script setup lang="ts">
import { ref, watch, computed } from 'vue'
import { useRouter } from 'vue-router'
import { useQuery, useMutation } from '@vue/apollo-composable'
import { ITEMS_QUERY, CREATE_ITEM_MUTATION, BUY_ITEM_MUTATION, ARCHIVE_ITEM_MUTATION, HIDE_COMPLETED_ITEMS_MUTATION, PRODUCTS_QUERY } from '../graphql/queries'

const router = useRouter()
const { result, loading, error } = useQuery(ITEMS_QUERY)

watch(error, (e) => {
  if (e) router.push('/login')
})

const newItemName = ref('')
const searchQuery = ref('')
const showSuggestions = ref(false)

const { result: productsResult } = useQuery(
  PRODUCTS_QUERY,
  () => ({ query: searchQuery.value }),
  () => ({ enabled: searchQuery.value.length > 0 }),
)

const suggestions = computed(() => productsResult.value?.products ?? [])

function onInput(e: Event) {
  searchQuery.value = (e.target as HTMLInputElement).value
  showSuggestions.value = true
}

function selectSuggestion(name: string) {
  newItemName.value = name
  showSuggestions.value = false
}

function hideSuggestions() {
  setTimeout(() => { showSuggestions.value = false }, 150)
}

const { mutate: createItem, loading: adding } = useMutation(CREATE_ITEM_MUTATION, {
  refetchQueries: [{ query: ITEMS_QUERY }],
})

async function addItem() {
  await createItem({ productName: newItemName.value })
  newItemName.value = ''
  window.scrollTo({ top: 0, behavior: 'instant' })
}

const { mutate: buyItem } = useMutation(BUY_ITEM_MUTATION, {
  refetchQueries: [{ query: ITEMS_QUERY }],
})
const { mutate: archiveItem } = useMutation(ARCHIVE_ITEM_MUTATION, {
  refetchQueries: [{ query: ITEMS_QUERY }],
})

function buy(id: string) { buyItem({ id }) }
function archive(id: string) { archiveItem({ id }) }

const { mutate: hideCompletedItems } = useMutation(HIDE_COMPLETED_ITEMS_MUTATION, {
  refetchQueries: [{ query: ITEMS_QUERY }],
})
function hideCompleted() { hideCompletedItems() }
</script>
