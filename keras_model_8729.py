import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(8,))  # Example: 8 input features, 10 neurons in dense layer
])

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Print model summary
model.summary()

# Example of how to use the model
import numpy as np
# Generate dummy data for demonstration
x_train = np.random.random((100, 8))  # 100 samples, 8 features
y_train = np.random.randint(0, 10, (100,))  # 100 labels (0-9)

# Train the model (just for demonstration)
# model.fit(x_train, y_train, epochs=5, batch_size=32)

print("Keras model with one dense layer created successfully!")