<template>
  <div class="focus-demo">
    <h2>Vue 自定义指令 - 聚焦输入框示例</h2>
    
    <!-- 使用 v-focus 指令 -->
    <input v-focus type="text" placeholder="输入框自动聚焦" />
    
    <br><br>
    
    <button @click="toggleFocus">切换聚焦状态</button>
    
    <br><br>
    
    <input v-model="message" type="text" placeholder="普通输入框" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  data() {
    return {
      message: ''
    }
  },
  directives: {
    // 自定义聚焦指令
    focus: {
      // 当绑定元素插入到 DOM 中时触发
      inserted(el) {
        el.focus()
      },
      // 当指令所在的组件更新时触发（但可能子组件尚未更新）
      update(el, binding) {
        if (binding.value) {
          el.focus()
        }
      }
    }
  },
  methods: {
    toggleFocus() {
      const input = this.$el.querySelector('input[type="text"]')
      if (input) {
        input.focus()
      }
    }
  }
}
</script>

<style scoped>
.focus-demo {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 8px;
  margin: 10px 0;
  font-size: 14px;
  border: 1px solid #ccc;
  border-radius: 4px;
}

button {
  padding: 8px 16px;
  font-size: 14px;
  cursor: pointer;
  background-color: #4CAF50;
  color: white;
  border: none;
  border-radius: 4px;
}

button:hover {
  background-color: #45a049;
}
</style>