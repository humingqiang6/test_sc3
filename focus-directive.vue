<template>
  <div>
    <h2>Vue Focus Directive Example</h2>
    <input v-focus type="text" placeholder="This input will be focused on mount" />
    <br><br>
    <input type="text" placeholder="This input won't be focused" />
    <br><br>
    <input v-focus-delay="1000" type="text" placeholder="This input will be focused after 1 second" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  directives: {
    // Basic focus directive
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // Focus directive with delay option
    focusDelay: {
      mounted(el, binding) {
        setTimeout(() => {
          el.focus();
        }, binding.value || 0);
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
</style>