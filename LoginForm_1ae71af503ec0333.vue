<template>
  <div class="login-container">
    <form @submit.prevent="handleSubmit" class="login-form">
      <h2>Login</h2>
      
      <div class="form-group">
        <label for="email">Email:</label>
        <input
          id="email"
          type="email"
          v-model="email"
          required
          placeholder="Enter your email"
          class="form-input"
        />
      </div>
      
      <div class="form-group">
        <label for="password">Password:</label>
        <input
          id="password"
          type="password"
          v-model="password"
          required
          placeholder="Enter your password"
          class="form-input"
        />
      </div>
      
      <div class="form-group">
        <button type="submit" :disabled="isSubmitting" class="login-button">
          {{ isSubmitting ? 'Logging in...' : 'Login' }}
        </button>
      </div>
      
      <div class="form-group">
        <p v-if="error" class="error-message">{{ error }}</p>
      </div>
    </form>
  </div>
</template>

<script>
export default {
  name: 'LoginForm',
  data() {
    return {
      email: '',
      password: '',
      isSubmitting: false,
      error: ''
    }
  },
  methods: {
    async handleSubmit() {
      this.isSubmitting = true;
      this.error = '';
      
      try {
        // Simulate login API call
        await new Promise(resolve => setTimeout(resolve, 1000));
        
        // Basic validation
        if (this.email === 'admin@example.com' && this.password === 'password') {
          console.log('Login successful');
          // In a real app, you would handle authentication here
          this.$emit('login-success', { email: this.email });
        } else {
          this.error = 'Invalid email or password';
        }
      } catch (err) {
        this.error = 'An error occurred during login';
      } finally {
        this.isSubmitting = false;
      }
    }
  }
}
</script>

<style scoped>
.login-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background-color: #f5f5f5;
}

.login-form {
  background: white;
  padding: 2rem;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 400px;
}

.form-group {
  margin-bottom: 1rem;
}

label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: bold;
  color: #333;
}

.form-input {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 1rem;
  box-sizing: border-box;
}

.form-input:focus {
  outline: none;
  border-color: #007bff;
  box-shadow: 0 0 0 2px rgba(0, 123, 255, 0.25);
}

.login-button {
  width: 100%;
  padding: 0.75rem;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  font-size: 1rem;
  cursor: pointer;
  transition: background-color 0.2s;
}

.login-button:hover:not(:disabled) {
  background-color: #0069d9;
}

.login-button:disabled {
  background-color: #6c757d;
  cursor: not-allowed;
}

.error-message {
  color: #dc3545;
  text-align: center;
  margin: 0;
}
</style>