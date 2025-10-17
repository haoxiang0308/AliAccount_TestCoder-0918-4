import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A neural network for binary classification.
    This model takes an input tensor and outputs a probability between 0 and 1,
    representing the probability of belonging to the positive class.
    """
    def __init__(self, input_size, hidden_size1=128, hidden_size2=64, hidden_size3=32, dropout_rate=0.3):
        """
        Initialize the binary classifier model.
        
        Args:
            input_size (int): Number of input features
            hidden_size1 (int): Size of the first hidden layer
            hidden_size2 (int): Size of the second hidden layer
            hidden_size3 (int): Size of the third hidden layer
            dropout_rate (float): Dropout rate for regularization
        """
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, hidden_size3)
        self.fc4 = nn.Linear(hidden_size3, 1)  # Output layer for binary classification
        
        # Batch normalization layers
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
        self.bn3 = nn.BatchNorm1d(hidden_size3)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
    def forward(self, x):
        """
        Forward pass through the network.
        
        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size)
            
        Returns:
            torch.Tensor: Output tensor of shape (batch_size, 1) with values between 0 and 1
        """
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Third hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn3(self.fc3(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc4(x))
        
        return x

# Example usage and testing
if __name__ == "__main__":
    # Define input size (number of features)
    INPUT_SIZE = 20  # You can change this based on your specific use case
    
    # Create the model
    model = BinaryClassifier(input_size=INPUT_SIZE)
    
    # Print model architecture
    print("Binary Classification Model Architecture:")
    print(model)
    print(f"\nTotal number of parameters: {sum(p.numel() for p in model.parameters())}")
    print(f"Trainable parameters: {sum(p.numel() for p in model.parameters() if p.requires_grad)}")
    
    # Example forward pass with random data
    batch_size = 8
    sample_input = torch.randn(batch_size, INPUT_SIZE)  # Batch of 8 samples with INPUT_SIZE features each
    output = model(sample_input)
    
    print(f"\nSample input shape: {sample_input.shape}")
    print(f"Sample output shape: {output.shape}")
    print(f"Sample output values: {output.flatten()}")
    print(f"Output range: [{output.min():.4f}, {output.max():.4f}]")
    
    # Verify output is in valid probability range [0, 1]
    assert output.min() >= 0 and output.max() <= 1, "Output is not in valid probability range [0, 1]"
    print("\n✓ Model output is in valid probability range [0, 1]")