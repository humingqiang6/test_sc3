# Classe base (superclasse)
class Veiculo:
    def __init__(self, marca, modelo):
        self.marca = marca
        self.modelo = modelo

    def descricao(self):
        return f"Este é um veículo da marca {self.marca}, modelo {self.modelo}"

    def tipo_combustivel(self):
        return "Combustível desconhecido"


# Classe derivada (subclasse) que herda de Veiculo
class Carro(Veiculo):
    def __init__(self, marca, modelo, portas):
        super().__init__(marca, modelo)  # Chama o construtor da superclasse
        self.portas = portas

    # Sobrescrita do método descricao da superclasse
    def descricao(self):
        return f"Este é um carro da marca {self.marca}, modelo {self.modelo} com {self.portas} portas"

    # Sobrescrita do método tipo_combustivel
    def tipo_combustivel(self):
        return "Gasolina, diesel ou elétrico"


# Classe derivada (subclasse) que herda de Veiculo
class Moto(Veiculo):
    def __init__(self, marca, modelo, cilindradas):
        super().__init__(marca, modelo)  # Chama o construtor da superclasse
        self.cilindradas = cilindradas

    # Sobrescrita do método descricao da superclasse
    def descricao(self):
        return f"Esta é uma moto da marca {self.marca}, modelo {self.modelo} com {self.cilindradas} cilindradas"

    # Sobrescrita do método tipo_combustivel
    def tipo_combustivel(self):
        return "Gasolina"


# Exemplo de uso das classes
carro = Carro("Toyota", "Corolla", 4)
moto = Moto("Honda", "CB500", 500)

print(carro.descricao())
print(carro.tipo_combustivel())
print()
print(moto.descricao())
print(moto.tipo_combustivel())