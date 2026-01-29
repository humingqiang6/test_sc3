import tensorflow as tf
import numpy as np

# Generate sample data for linear regression: y = 2x + 1 + noise
np.random.seed(42)
X_train = np.random.randn(100, 1).astype(np.float32)
y_train = 2 * X_train + 1 + np.random.randn(100, 1).astype(np.float32) * 0.1

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer=tf.keras.optimizers.SGD(learning_rate=0.1),
    loss='mse',
    metrics=['mae']
)

# Display model summary
model.summary()

# Train the model
history = model.fit(
    X_train, y_train,
    epochs=100,
    verbose=0
)

# Make predictions
X_test = np.array([[0.0], [1.0], [2.0]], dtype=np.float32)
predictions = model.predict(X_test)

print("\nPredictions:")
for i, pred in enumerate(predictions):
    print(f"  x={X_test[i][0]:.1f} -> y={pred[0]:.2f}")

# Save the model
model.save('linear_regression_model.h5')
print("\nModel saved to 'linear_regression_model.h5'")
