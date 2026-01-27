<template>
  <div class="filtered-list">
    <h2>Lista de Itens Filtrados</h2>
    
    <!-- Campo de busca -->
    <input 
      v-model="searchTerm" 
      type="text" 
      placeholder="Buscar itens..."
      class="search-input"
    />
    
    <!-- Lista original -->
    <div class="original-list">
      <h3>Lista Original ({{ items.length }} itens)</h3>
      <ul>
        <li v-for="(item, index) in items" :key="index">
          {{ item }}
        </li>
      </ul>
    </div>
    
    <!-- Lista filtrada -->
    <div class="filtered-list-result">
      <h3>Lista Filtrada ({{ filteredItems.length }} itens)</h3>
      <ul>
        <li v-for="(item, index) in filteredItems" :key="`filtered-${index}`">
          {{ item }}
        </li>
      </ul>
    </div>
  </div>
</template>

<script>
export default {
  name: 'FilteredListComponent',
  
  data() {
    return {
      // Lista de itens original
      items: [
        'Maçã',
        'Banana',
        'Laranja',
        'Uva',
        'Morango',
        'Pera',
        'Kiwi',
        'Manga',
        'Abacaxi',
        'Cereja'
      ],
      // Termo de busca
      searchTerm: ''
    }
  },
  
  // Propriedade computada para filtrar a lista
  computed: {
    filteredItems() {
      if (!this.searchTerm) {
        return this.items;
      }
      
      const term = this.searchTerm.toLowerCase();
      return this.items.filter(item => 
        item.toLowerCase().includes(term)
      );
    }
  }
}
</script>

<style scoped>
.filtered-list {
  max-width: 600px;
  margin: 50px auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

h2 {
  color: #333;
  text-align: center;
}

h3 {
  color: #555;
  margin-top: 0;
}

.search-input {
  width: 100%;
  padding: 12px;
  font-size: 16px;
  margin-bottom: 20px;
  border: 2px solid #ddd;
  border-radius: 4px;
  box-sizing: border-box;
}

.search-input:focus {
  outline: none;
  border-color: #4CAF50;
}

.original-list,
.filtered-list-result {
  background-color: #f9f9f9;
  padding: 15px;
  border-radius: 8px;
  border: 1px solid #ddd;
}

ul {
  list-style-type: none;
  padding: 0;
}

li {
  padding: 10px;
  margin: 5px 0;
  background-color: #fff;
  border-left: 3px solid #4CAF50;
  transition: all 0.3s ease;
}

li:hover {
  background-color: #e8f5e9;
  transform: translateX(5px);
}
</style>
