import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Generate synthetic data for linear regression
np.random.seed(42)
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam', loss='mean_squared_error', metrics=['mae'])

# Train the model
print('Training the model...')
history = model.fit(X, y, epochs=50, verbose=0)

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f'Final loss: {loss:.4f}, MAE: {mae:.4f}')

# Print model summary
print('Model Summary:')
model.summary()

# Optional: Plot training history
# plt.plot(history.history['loss'])
# plt.title('Model Loss')
# plt.xlabel('Epoch')
# plt.ylabel('Loss')
# plt.show()
