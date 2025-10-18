import torch
import torch.nn as nn
import torch.nn.functional as F
import torch.optim as optim

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    This model consists of an input layer, two hidden layers, and an output layer.
    """
    def __init__(self, input_size=10):
        """
        Initialize the neural network layers.
        
        Args:
            input_size (int): Number of input features
        """
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, 64)  # First hidden layer
        self.fc2 = nn.Linear(64, 32)          # Second hidden layer
        self.fc3 = nn.Linear(32, 1)           # Output layer (single output for binary classification)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        """
        Forward pass through the network.
        
        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size)
            
        Returns:
            torch.Tensor: Output tensor of shape (batch_size, 1) with sigmoid activation
        """
        # Apply ReLU activation function to first layer
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        
        # Apply ReLU activation function to second layer
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

# Example usage and training loop
if __name__ == "__main__":
    # Create an instance of the model
    model = BinaryClassifier(input_size=10)
    
    # Define loss function and optimizer
    criterion = nn.BCELoss()  # Binary Cross Entropy Loss
    optimizer = optim.Adam(model.parameters(), lr=0.001)
    
    # Example: Create dummy data for demonstration
    batch_size = 32
    input_size = 10
    
    # Random input tensor
    inputs = torch.randn(batch_size, input_size)
    
    # Random binary labels (0 or 1)
    targets = torch.randint(0, 2, (batch_size, 1)).float()
    
    # Forward pass
    outputs = model(inputs)
    
    # Calculate loss
    loss = criterion(outputs, targets)
    
    # Print information about the model
    print(f"Model: {model}")
    print(f"Input shape: {inputs.shape}")
    print(f"Output shape: {outputs.shape}")
    print(f"Target shape: {targets.shape}")
    print(f"Loss: {loss.item():.4f}")
    
    # Example training step
    optimizer.zero_grad()  # Clear gradients
    loss.backward()        # Backpropagate
    optimizer.step()       # Update weights
    
    print("Training step completed successfully!")