import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)  # y = 2x + 1 + noise
    return X, y

# Create the model
def create_model():
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,))
    ])
    model.compile(optimizer='adam', loss='mean_squared_error', metrics=['mae'])
    return model

# Generate data
X_train, y_train = generate_data(1000)
X_test, y_test = generate_data(200)

# Create and train the model
model = create_model()
print("Training the model...")
model.fit(X_train, y_train, epochs=50, verbose=1, validation_split=0.2)

# Evaluate the model
print("\nEvaluating the model...")
loss, mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss (MSE): {loss}")
print(f"Test MAE: {mae}")

# Make a prediction
sample_prediction = model.predict(X_test[:5])
print(f"\nSample predictions: {sample_prediction.flatten()}")
print(f"Actual values: {y_test[:5].flatten()}")

print("\nModel trained successfully!")