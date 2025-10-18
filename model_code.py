import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import random
import string

# Generate a random filename
def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"model_{random_string}.py"

# Create a simple Keras model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(784,)),  # Example: 784 input features, 10 neurons
])

# Print model summary
model.summary()

# The model code that would be in the final file
model_code_content = '''import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Keras model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(784,)),
])

model.summary()
'''

# Generate random filename and save the model code
random_filename = generate_random_filename()
with open(random_filename, 'w') as f:
    f.write(model_code_content)

print(f"Keras model saved to {random_filename}")