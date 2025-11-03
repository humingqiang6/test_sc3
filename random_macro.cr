# Macro em Crystal que gera métodos dinamicamente
macro define_methods(*names)
  {% for name in names %}
    def {{name.id}}
      puts "Método {{name.id}} foi chamado!"
    end
  {% end %}
end

# Usando o macro para definir métodos
define_methods hello, world, crystal, programming

# Classe para demonstrar o uso dos métodos gerados
class Example
  define_methods test, example, demo
end