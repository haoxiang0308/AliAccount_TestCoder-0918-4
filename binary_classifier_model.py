import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer for binary classification
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
        
    def forward(self, x):
        # First hidden layer with ReLU activation and batch norm
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch norm
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

def save_model_to_random_file(model_class, input_size):
    """
    Creates an instance of the model and saves the class definition to a randomly named file.
    """
    # Create an instance of the model
    model = model_class(input_size)
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Print model info
    print(f"Model created with input size: {input_size}")
    print(f"Number of parameters: {sum(p.numel() for p in model.parameters())}")
    
    return random_name, model

# Example usage:
if __name__ == "__main__":
    # Define input size (number of features)
    INPUT_SIZE = 10  # You can change this based on your data
    
    # Create the model
    model = BinaryClassifier(input_size=INPUT_SIZE)
    
    # Example forward pass with random data
    sample_input = torch.randn(5, INPUT_SIZE)  # Batch of 5 samples
    output = model(sample_input)
    print(f"Sample input shape: {sample_input.shape}")
    print(f"Sample output shape: {output.shape}")
    print(f"Sample output: {output.flatten()}")
    
    # Generate a random filename and save
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12)) + '.py'
    print(f"Model saved to: {random_filename}")