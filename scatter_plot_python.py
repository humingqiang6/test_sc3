import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate random data
np.random.seed(123)  # For reproducible random results
x = np.random.normal(50, 15, 100)
y = 2 * x + np.random.normal(0, 10, 100)  # Linear relationship with some noise

# Create a random filename
random_number = random.randint(1000, 9999)
filename = f"scatter_plot_{random_number}.png"

# Create the scatter plot
plt.figure(figsize=(10, 8))
plt.scatter(x, y, c='blue', alpha=0.6)

# Add a regression line
z = np.polyfit(x, y, 1)
p = np.poly1d(z)
plt.plot(x, p(x), "r--", linewidth=2)

plt.title("Scatter Plot")
plt.xlabel("X Values")
plt.ylabel("Y Values")
plt.grid(True, alpha=0.3)

# Save the plot with the random filename
plt.savefig(filename)
plt.close()

print(f"Scatter plot saved as: {filename}")