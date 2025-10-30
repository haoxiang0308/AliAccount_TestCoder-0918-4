<template>
  <div>
    <h2>Filtro de Lista com Propriedade Computada</h2>
    
    <input v-model="searchTerm" placeholder="Filtrar itens..." />
    
    <ul>
      <li v-for="item in filteredList" :key="item.id">
        {{ item.name }} - {{ item.category }}
      </li>
    </ul>
    
    <button @click="saveToFile">Salvar Lista Filtrada em Arquivo</button>
  </div>
</template>

<script>
import { ref, computed } from 'vue'

export default {
  name: 'ComputedFilterExample',
  setup() {
    // Dados de exemplo
    const items = ref([
      { id: 1, name: 'Maçã', category: 'fruta' },
      { id: 2, name: 'Carro', category: 'veículo' },
      { id: 3, name: 'Laranja', category: 'fruta' },
      { id: 4, name: 'Bicicleta', category: 'veículo' },
      { id: 5, name: 'Banana', category: 'fruta' },
      { id: 6, name: 'Casa', category: 'imóvel' },
      { id: 7, name: 'Pera', category: 'fruta' }
    ])
    
    // Propriedade computada para filtrar a lista
    const searchTerm = ref('')
    const filteredList = computed(() => {
      if (!searchTerm.value) {
        return items.value
      }
      
      return items.value.filter(item => 
        item.name.toLowerCase().includes(searchTerm.value.toLowerCase()) ||
        item.category.toLowerCase().includes(searchTerm.value.toLowerCase())
      )
    })
    
    // Função para salvar a lista filtrada em um arquivo com nome aleatório
    const saveToFile = () => {
      // Gerar nome de arquivo aleatório
      const randomFileName = `filtered-list-${Math.random().toString(36).substring(2, 10)}.json`
      
      // Converter a lista filtrada para JSON
      const jsonData = JSON.stringify(filteredList.value, null, 2)
      
      // Criar blob e link para download
      const blob = new Blob([jsonData], { type: 'application/json' })
      const url = URL.createObjectURL(blob)
      const a = document.createElement('a')
      a.href = url
      a.download = randomFileName
      document.body.appendChild(a)
      a.click()
      
      // Limpar recursos
      setTimeout(() => {
        document.body.removeChild(a)
        URL.revokeObjectURL(url)
      }, 0)
    }
    
    return {
      searchTerm,
      filteredList,
      saveToFile
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
}

input {
  margin-bottom: 20px;
  padding: 8px;
  width: 300px;
}

ul {
  list-style-type: none;
  padding: 0;
}

li {
  padding: 8px;
  margin: 4px 0;
  background-color: #f0f0f0;
  border-radius: 4px;
}

button {
  margin-top: 20px;
  padding: 10px 15px;
  background-color: #42b883;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

button:hover {
  background-color: #369870;
}
</style>