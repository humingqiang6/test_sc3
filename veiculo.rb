# Classe base (superclasse)
class Veiculo
  def initialize(marca, modelo)
    @marca = marca
    @modelo = modelo
  end

  def descricao
    "Este é um veículo da marca #{@marca}, modelo #{@modelo}"
  end

  def tipo_combustivel
    "Combustível desconhecido"
  end
end

# Classe derivada (subclasse) que herda de Veiculo
class Carro < Veiculo
  def initialize(marca, modelo, portas)
    super(marca, modelo)  # Chama o construtor da superclasse
    @portas = portas
  end

  # Sobrescrita do método descricao da superclasse
  def descricao
    "Este é um carro da marca #{@marca}, modelo #{@modelo} com #{@portas} portas"
  end

  # Sobrescrita do método tipo_combustivel
  def tipo_combustivel
    "Gasolina, diesel ou elétrico"
  end
end

# Classe derivada (subclasse) que herda de Veiculo
class Moto < Veiculo
  def initialize(marca, modelo, cilindradas)
    super(marca, modelo)  # Chama o construtor da superclasse
    @cilindradas = cilindradas
  end

  # Sobrescrita do método descricao da superclasse
  def descricao
    "Esta é uma moto da marca #{@marca}, modelo #{@modelo} com #{@cilindradas} cilindradas"
  end

  # Sobrescrita do método tipo_combustivel
  def tipo_combustivel
    "Gasolina"
  end
end

# Exemplo de uso das classes
carro = Carro.new("Toyota", "Corolla", 4)
moto = Moto.new("Honda", "CB500", 500)

puts carro.descricao
puts carro.tipo_combustivel
puts
puts moto.descricao
puts moto.tipo_combustivel