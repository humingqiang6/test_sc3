import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Gerar dados de exemplo para múltiplas linhas
x = np.linspace(0, 10, 100)
y1 = np.sin(x)
y2 = np.cos(x)
y3 = np.sin(x) * np.exp(-x/5)

# Criar o gráfico com múltiplas linhas
plt.figure(figsize=(10, 6))
plt.plot(x, y1, 'r-', linewidth=2, label='sin(x)')
plt.plot(x, y2, 'b--', linewidth=2, label='cos(x)')
plt.plot(x, y3, 'g:', linewidth=2, label='sin(x)*exp(-x/5)')
plt.xlabel('X')
plt.ylabel('Y')
plt.title('Gráfico com Múltiplas Linhas')
plt.legend()
plt.grid(True)

# Gerar nome de arquivo aleatório
random_name = 'plot_' + ''.join(random.choices(string.ascii_letters + string.digits, k=8)) + '.png'

# Salvar o gráfico em arquivo com nome aleatório
plt.savefig(random_name)
plt.show()

print(f'Gráfico salvo como: {random_name}')