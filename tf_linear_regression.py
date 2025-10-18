import tensorflow as tf
import numpy as np
import os

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)

# Generate synthetic data for linear regression
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
true_weights = 2.5
true_bias = 0.5
noise = 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
y = true_weights * X + true_bias + noise

# Define the model using Keras Sequential API
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,), activation=None)  # Linear layer without activation
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Print model summary
print("Model Summary:")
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

# Get the learned weights and bias
learned_weights, learned_bias = model.layers[0].get_weights()
print(f"\nLearned weights: {learned_weights[0][0]:.4f}")
print(f"Learned bias: {learned_bias[0]:.4f}")
print(f"True weights: {true_weights}")
print(f"True bias: {true_bias}")

# Evaluate the model
print("\nEvaluating the model...")
loss, mae = model.evaluate(X, y, verbose=0)
print(f"Final loss (MSE): {loss:.4f}")
print(f"Final MAE: {mae:.4f}")

# Make predictions
print("\nMaking predictions...")
sample_X = np.array([[0.0], [1.0], [-1.0]], dtype=np.float32)
predictions = model.predict(sample_X, verbose=0)
print("Sample inputs and predictions:")
for i in range(len(sample_X)):
    print(f"X: {sample_X[i][0]:.2f} -> Prediction: {predictions[i][0]:.4f}, True: {true_weights * sample_X[i][0] + true_bias:.4f}")