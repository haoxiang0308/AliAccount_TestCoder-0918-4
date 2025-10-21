<template>
  <div>
    <h2>Vue 自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动获得焦点" />
    <br><br>
    <input v-focus-on-demand type="text" placeholder="点击按钮聚焦这个输入框" />
    <br><br>
    <button @click="focusInput">聚焦上面的输入框</button>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  directives: {
    // 自定义聚焦指令
    focus: {
      // 指令的定义
      mounted(el) {
        el.focus();
      }
    },
    // 可按需触发的聚焦指令
    focusOnDemand: {
      mounted(el, binding) {
        // 将元素存储在组件实例上，以便稍后可以访问
        if (binding.instance) {
          binding.instance.focusElement = el;
        }
      }
    }
  },
  methods: {
    focusInput() {
      // 使用可按需触发的聚焦指令
      if (this.focusElement) {
        this.focusElement.focus();
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
button {
  padding: 8px 12px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}
button:hover {
  background-color: #0069d9;
}
</style>