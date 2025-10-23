import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)

# Generate synthetic data for linear regression
num_samples = 1000
X = np.random.randn(num_samples, 1)
true_slope = 2.5
true_intercept = -1.3
noise = 0.5 * np.random.randn(num_samples, 1)
y = true_slope * X + true_intercept + noise

# Create a TensorFlow model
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

# Get the learned parameters
learned_weights = model.get_weights()
learned_slope = learned_weights[0][0][0]
learned_intercept = learned_weights[1][0]
print(f"\nLearned slope: {learned_slope:.3f}")
print(f"True slope: {true_slope}")
print(f"Learned intercept: {learned_intercept:.3f}")
print(f"True intercept: {true_intercept}")

# Make predictions
predictions = model.predict(X)

# Plot the results
plt.figure(figsize=(10, 6))
plt.scatter(X, y, alpha=0.5, label='Data')
plt.plot(X, predictions, color='red', label='Fitted line', linewidth=2)
plt.xlabel('X')
plt.ylabel('y')
plt.title('Linear Regression with TensorFlow')
plt.legend()
plt.grid(True, alpha=0.3)
plt.show()

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f"\nFinal loss (MSE): {loss:.3f}")
print(f"Final MAE: {mae:.3f}")

# Save the model
model.save('linear_regression_trained_model.h5')
print("\nModel saved as 'linear_regression_trained_model.h5'")