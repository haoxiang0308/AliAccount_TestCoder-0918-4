import tensorflow as tf
import numpy as np

# Generate sample data for linear regression
np.random.seed(42)
X = np.random.randn(20, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(20, 1).astype(np.float32)

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=10, verbose=0)

# Get the learned weights
weights, bias = model.layers[0].get_weights()
print(f"Learned Weight: {weights[0][0]:.3f}")
print(f"Learned Bias: {bias[0]:.3f}")

print("Simple linear regression model completed successfully!")
