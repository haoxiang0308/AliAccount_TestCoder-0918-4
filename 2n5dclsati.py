import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(8,))  # Dense layer with 10 units and ReLU activation
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='sparse_categorical_crossentropy',
    metrics=['accuracy']
)

# Display model summary
model.summary()

# Example of how to use the model
# Generate dummy data for demonstration
x_train = np.random.random((100, 8))  # 100 samples, 8 features each
y_train = np.random.randint(0, 10, (100,))  # 100 labels (0-9)

# Train the model briefly
model.fit(x_train, y_train, epochs=1, verbose=1)

# Save the model (optional)
# model.save('my_model.h5')

print("Keras model with one dense layer created successfully!")