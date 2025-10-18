<template>
  <div class="app">
    <h1>Vue Input Focus Directive Demo</h1>
    
    <div class="demo-section">
      <h3>Auto Focus on Mount:</h3>
      <input v-auto-focus type="text" placeholder="This input gets focused automatically" />
    </div>
    
    <div class="demo-section">
      <h3>Focus with Options:</h3>
      <input v-focus-with-delay="300" type="text" placeholder="This input gets focused after 300ms delay" />
    </div>
    
    <div class="demo-section">
      <h3>Focus Conditionally:</h3>
      <input v-focus-if="shouldFocus" type="text" placeholder="This input gets focused based on condition" />
      <button @click="toggleFocus">Toggle Focus Condition</button>
    </div>
  </div>
</template>

<script>
export default {
  name: 'InputFocusDirective',
  data() {
    return {
      shouldFocus: false
    }
  },
  directives: {
    // Directive to automatically focus element on mount
    autoFocus: {
      mounted(el) {
        setTimeout(() => {
          el.focus();
        }, 0);
      }
    },
    // Directive to focus element with a delay
    focusWithDelay: {
      mounted(el, binding) {
        const delay = parseInt(binding.value) || 0;
        setTimeout(() => {
          el.focus();
        }, delay);
      }
    },
    // Directive to focus element conditionally
    focusIf: {
      mounted(el, binding) {
        if (binding.value) {
          el.focus();
        }
      },
      updated(el, binding) {
        if (binding.value) {
          el.focus();
        }
      }
    }
  },
  methods: {
    toggleFocus() {
      this.shouldFocus = !this.shouldFocus;
    }
  }
}
</script>

<style>
.app {
  padding: 20px;
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  max-width: 600px;
  margin: 0 auto;
}

.demo-section {
  margin-bottom: 30px;
  padding: 15px;
  border: 1px solid #e0e0e0;
  border-radius: 8px;
  background-color: #f9f9f9;
}

h3 {
  margin-top: 0;
  color: #333;
}

input {
  width: 100%;
  padding: 10px;
  font-size: 16px;
  border: 1px solid #ccc;
  border-radius: 4px;
  box-sizing: border-box;
}

input:focus {
  outline: none;
  border-color: #007bff;
  box-shadow: 0 0 0 2px rgba(0, 123, 255, 0.25);
}

button {
  margin-top: 10px;
  padding: 8px 16px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 14px;
}

button:hover {
  background-color: #0069d9;
}
</style>