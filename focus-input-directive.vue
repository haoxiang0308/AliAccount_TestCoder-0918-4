<template>
  <div>
    <h2>Vue Custom Focus Directive Example</h2>
    <input v-focus type="text" placeholder="This input will be focused on mount" />
    <br><br>
    <input type="text" placeholder="This input won't be focused automatically" />
    <br><br>
    <input v-focus-on-demand type="text" placeholder="This input will be focused on button click" ref="focusInput" />
    <br><br>
    <button @click="focusInputField">Focus Input</button>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  directives: {
    // Custom directive for auto-focus on mount
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // Custom directive for focus on demand
    focusOnDemand: {
      mounted(el) {
        // We'll focus when the directive is bound to the element
        // But in a real scenario, you might want to trigger it differently
      },
      updated(el) {
        // Focus when the directive is updated
      }
    }
  },
  methods: {
    focusInputField() {
      // This method will focus the input when the button is clicked
      this.$refs.focusInput.focus();
    }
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
button {
  padding: 8px 16px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}
button:hover {
  background-color: #0056b3;
}
</style>