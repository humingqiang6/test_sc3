import tensorflow as tf

# Create a Keras model with one dense layer
model = tf.keras.Sequential([
    tf.keras.layers.Dense(10, activation='relu', input_shape=(5,))
])

# Compile the model
model.compile(optimizer='adam', loss='mse')

print('Model created successfully!')
print(model.summary())
