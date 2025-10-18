<template>
  <div class="container">
    <h1>Vue Custom Focus Directive</h1>
    <p>Below is an input that will automatically be focused when the component mounts:</p>
    <input v-focus type="text" placeholder="Auto-focused input" />
    <br><br>
    <p>Below is an input with a focus directive that activates on click of the button:</p>
    <input v-focus-on-click type="text" placeholder="Click button to focus" ref="focusableInput" />
    <br><br>
    <button @click="triggerFocus">Click to Focus Input</button>
  </div>
</template>

<script>
export default {
  name: 'VueFocusDirective',
  directives: {
    // Custom directive to focus element on mount
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // Custom directive to focus element when triggered
    focusOnClick: {
      mounted(el, binding, vnode) {
        // Store a reference to the element for later use
        vnode.ctx.directiveElement = el;
      }
    }
  },
  methods: {
    triggerFocus() {
      // Focus the input when button is clicked
      this.$refs.focusableInput.focus();
    }
  }
}
</script>

<style scoped>
.container {
  padding: 20px;
  max-width: 500px;
  margin: 0 auto;
  font-family: Arial, sans-serif;
}
input {
  padding: 10px;
  font-size: 16px;
  border: 2px solid #ddd;
  border-radius: 4px;
  width: 100%;
  box-sizing: border-box;
}
input:focus {
  outline: 2px solid #007bff;
  border-color: #007bff;
}
button {
  padding: 10px 20px;
  font-size: 16px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  margin-top: 10px;
}
button:hover {
  background-color: #0056b3;
}
</style>