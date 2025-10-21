import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np
import os

# Set environment variable to avoid threading issues
os.environ['TF_NUM_INTEROP_THREADS'] = '1'
os.environ['TF_NUM_THREADS'] = '1'

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(8,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Print model summary
print("Model Summary:")
model.summary()

print("Keras model with one dense layer created successfully!")