import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)

# Generate synthetic data for linear regression
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
true_weight = 2.5
true_bias = 0.5
noise = 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
y = true_weight * X + true_bias + noise

print(f"Generated {num_samples} samples for linear regression")
print(f"True weight: {true_weight}, True bias: {true_bias}")

# Create the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Display model summary
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(
    X, y,
    epochs=100,
    batch_size=32,
    validation_split=0.2,
    verbose=1
)

# Get the learned parameters
learned_weight, learned_bias = model.layers[0].get_weights()
print(f"\nLearned weight: {learned_weight[0][0]:.3f}")
print(f"Learned bias: {learned_bias[0]:.3f}")
print(f"True weight: {true_weight:.3f}")
print(f"True bias: {true_bias:.3f}")

# Evaluate the model
test_loss, test_mae = model.evaluate(X, y, verbose=0)
print(f"\nFinal loss: {test_loss:.4f}")
print(f"Final MAE: {test_mae:.4f}")

# Make predictions
predictions = model.predict(X[:5])
print(f"\nFirst 5 predictions: {predictions.flatten()}")
print(f"First 5 true values: {y[:5].flatten()}")

# Plot the results
plt.figure(figsize=(12, 4))

# Plot training history
plt.subplot(1, 2, 1)
plt.plot(history.history['loss'], label='Training Loss')
plt.plot(history.history['val_loss'], label='Validation Loss')
plt.title('Model Loss During Training')
plt.xlabel('Epoch')
plt.ylabel('Loss')
plt.legend()

# Plot predictions vs true values
plt.subplot(1, 2, 2)
plt.scatter(X, y, alpha=0.5, label='True Data')
plt.scatter(X, model.predict(X), alpha=0.5, label='Predictions')
plt.title('True Values vs Predictions')
plt.xlabel('X')
plt.ylabel('y')
plt.legend()

plt.tight_layout()
plt.show()

print("\nLinear regression model successfully built and trained!")