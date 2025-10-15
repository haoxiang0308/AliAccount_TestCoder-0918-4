import tensorflow as tf
from tensorflow import keras

# Create a simple Sequential model
model = keras.Sequential([
    keras.layers.Dense(1, input_shape=(1,), activation='linear')  # Single dense layer
])

# Compile the model
model.compile(optimizer='adam', loss='mean_squared_error')

# Print the model summary
model.summary()

# Optionally, save the model in Keras format (not just the code)
# model.save('my_model.keras')

print("Model created and compiled successfully.")