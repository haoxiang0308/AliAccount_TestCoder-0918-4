import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(5,))  # Input shape of 5, 10 neurons in the dense layer
])

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Print model summary
model.summary()

# Example of how to use the model
# Generate dummy data for testing
x_test = np.random.random((10, 5))
predictions = model.predict(x_test)
print("Sample predictions shape:", predictions.shape)

# Save the model in Keras format
model.save('my_model.keras')
print("Model saved successfully!")