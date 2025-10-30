// Exemplo de propriedade computada em Vue para filtrar uma lista
// e salvar em um arquivo com nome aleatório

import { ref, computed } from 'vue'

// Função que cria o estado e a propriedade computada
function createFilteredList(items) {
  // Referência para o termo de busca
  const searchTerm = ref('')
  
  // Propriedade computada para filtrar a lista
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
    
    // Em ambiente Node.js, podemos salvar o arquivo diretamente
    // Mas em um navegador, precisamos criar um link de download
    if (typeof window !== 'undefined') {
      // Ambiente navegador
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
    } else {
      // Ambiente Node.js - salvar arquivo no sistema
      const fs = require('fs')
      fs.writeFileSync(randomFileName, jsonData)
      console.log(`Arquivo salvo como: ${randomFileName}`)
    }
  }
  
  return {
    searchTerm,
    filteredList,
    saveToFile
  }
}

// Exemplo de uso
const items = ref([
  { id: 1, name: 'Maçã', category: 'fruta' },
  { id: 2, name: 'Carro', category: 'veículo' },
  { id: 3, name: 'Laranja', category: 'fruta' },
  { id: 4, name: 'Bicicleta', category: 'veículo' },
  { id: 5, name: 'Banana', category: 'fruta' },
  { id: 6, name: 'Casa', category: 'imóvel' },
  { id: 7, name: 'Pera', category: 'fruta' }
])

const { searchTerm, filteredList, saveToFile } = createFilteredList(items)

// Exemplo de uso
console.log('Lista completa:', items.value)
console.log('Lista filtrada (sem filtro):', filteredList.value)

// Aplicar filtro
searchTerm.value = 'fruta'
console.log('Lista filtrada (com filtro "fruta"):', filteredList.value)

// Salvar em arquivo
// saveToFile() // Descomente para salvar o arquivo

export { createFilteredList }