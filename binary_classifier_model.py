import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A PyTorch neural network model for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First hidden layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second hidden layer
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer (single output for binary classification)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

def create_random_filename():
    """Generate a random filename for the model script."""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"model_{random_string}.py"

def save_model_to_random_file():
    """Save the model class to a randomly named file."""
    # Generate a random filename
    random_filename = create_random_filename()
    
    # The content to write to the file
    model_code = '''import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A PyTorch neural network model for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First hidden layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second hidden layer
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer (single output for binary classification)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

# Example usage:
if __name__ == "__main__":
    # Create an instance of the model with input size of 10
    model = BinaryClassifier(input_size=10)
    
    # Create a random input tensor (batch_size=5, input_size=10)
    sample_input = torch.randn(5, 10)
    
    # Forward pass
    output = model(sample_input)
    
    print(f"Model output shape: {output.shape}")
    print(f"Model output: {output.flatten()}")
    print("Binary classifier model created successfully!")
'''
    
    # Write the model code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(model_code)
    
    print(f"Binary classifier model saved to: {random_filename}")
    return random_filename

# Example usage of the model creation
if __name__ == "__main__":
    filename = save_model_to_random_file()
    
    # Example of how to use the model
    # Create an instance of the model with input size of 10
    model = BinaryClassifier(input_size=10)
    
    # Create a random input tensor (batch_size=5, input_size=10)
    sample_input = torch.randn(5, 10)
    
    # Forward pass
    output = model(sample_input)
    
    print(f"Model output shape: {output.shape}")
    print(f"Model output: {output.flatten()}")
    print("Binary classifier model created successfully!")