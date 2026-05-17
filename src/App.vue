<template>
  <v-app>
    <v-navigation-drawer permanent app>
      <v-list-item title="СТО Администратор" subtitle="Управление СУБД"></v-list-item>
      <v-divider></v-divider>
      <v-list density="compact" nav>
        <v-list-item
          v-for="item in menuItems"
          :key="item.value"
          :prepend-icon="item.icon"
          :title="item.title"
          :value="item.value"
          :active="activeTab === item.value"
          @click="switchTab(item.value)"
        ></v-list-item>
      </v-list>
    </v-navigation-drawer>

    <v-app-bar app elevation="1">
      <v-app-bar-title>{{ currentTabTitle }}</v-app-bar-title>
      <v-spacer></v-spacer>
      <v-btn icon="mdi-refresh" @click="loadData" :loading="isLoading"></v-btn>
    </v-app-bar>

    <v-main>
      <v-container fluid>
        <v-alert v-if="errorMessage" type="error" :text="errorMessage" class="ma-4"></v-alert>

        <v-card :loading="isLoading" v-else>
          <v-table v-if="!isLoading && tableData.length > 0">
            <thead>
              <tr>
                <th v-for="(_, key) in tableData[0]" :key="key" class="text-left">
                  {{ key }}
                </th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(row, index) in tableData" :key="index">
                <td v-for="(value, key) in row" :key="key">{{ value }}</td>
              </tr>
            </tbody>
          </v-table>

          <v-alert
            v-else-if="!isLoading"
            type="info"
            text="Таблица пуста. Убедитесь, что в sto_dump.sql есть команды INSERT INTO"
            class="ma-4"
          ></v-alert>
        </v-card>
      </v-container>
    </v-main>
  </v-app>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { PGlite } from '@electric-sql/pglite'

const activeTab = ref('client')
const isLoading = ref(true)
const errorMessage = ref('')
const tableData = ref<Record<string, unknown>[]>([])

const menuItems = [
  { title: 'Клиенты', value: 'client', icon: 'mdi-account-group' },
  { title: 'Сотрудники', value: 'employee', icon: 'mdi-card-account-details' },
  { title: 'Услуги', value: 'service', icon: 'mdi-wrench' },
  { title: 'Автомобили', value: 'car', icon: 'mdi-car' },
  { title: 'Заказ-наряды', value: 'repair_order', icon: 'mdi-clipboard-text' },
  { title: 'Детали заказов', value: 'order_details', icon: 'mdi-file-tree' },
]

const currentTabTitle = computed(() => {
  return menuItems.find((item) => item.value === activeTab.value)?.title || ''
})

let db: PGlite | null = null

const initDB = async () => {
  isLoading.value = true
  errorMessage.value = ''
  try {
    db = new PGlite('idb://sto-database-v7-final')

    const checkTables = await db.query(`
      SELECT count(*) as cnt
      FROM information_schema.tables
      WHERE table_schema = 'public'
      AND table_type = 'BASE TABLE';
    `)

    const firstRow = checkTables.rows[0] as Record<string, unknown>

    if (Number(firstRow.cnt) === 0) {
      const response = await fetch('/sto_dump.sql')
      if (!response.ok) {
        throw new Error('Файл sto_dump.sql не найден в папке public!')
      }
      const sqlDump = await response.text()
      await db.exec(sqlDump)
    }

    await loadData()
  } catch (error: unknown) {
    if (error instanceof Error) {
      errorMessage.value = `Ошибка инициализации: ${error.message}`
    } else {
      errorMessage.value = 'Неизвестная ошибка при работе с БД'
    }
    console.error(error)
  } finally {
    isLoading.value = false
  }
}

const loadData = async () => {
  if (!db) return
  isLoading.value = true
  try {
    const result = await db.query(`SELECT * FROM ${activeTab.value};`)
    tableData.value = result.rows as Record<string, unknown>[]
  } catch (error: unknown) {
    if (error instanceof Error) {
      errorMessage.value = `Ошибка SQL: ${error.message}`
    }
    tableData.value = []
    console.error(error)
  } finally {
    isLoading.value = false
  }
}

const switchTab = (tabValue: string) => {
  activeTab.value = tabValue
  errorMessage.value = ''
  loadData()
}

onMounted(() => {
  initDB()
})
</script>
