<template>
  <div>
    <h1>Vue Focus Directive Example</h1>
    <input v-focus type="text" placeholder="This input will be automatically focused" />
    <br><br>
    <input type="text" placeholder="This input will not be focused automatically" />
    <br><br>
    <input v-focus-delay="1000" type="text" placeholder="This input will be focused after 1 second" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 带延迟的聚焦指令
    'focus-delay': {
      mounted(el, binding) {
        setTimeout(() => {
          el.focus();
        }, binding.value || 0);
      }
    }
  },
  mounted() {
    // 组件挂载后，第一个输入框会被自动聚焦
    console.log('Component mounted, focus directive executed');
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>