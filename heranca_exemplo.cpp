#include <iostream>
#include <string>

// Classe base
class Veiculo {
protected:
    std::string marca;
    int ano;

public:
    // Construtor da classe base
    Veiculo(std::string m, int a) : marca(m), ano(a) {}

    // Método virtual para demonstrar polimorfismo
    virtual void exibirInfo() {
        std::cout << "Veículo - Marca: " << marca << ", Ano: " << ano << std::endl;
    }

    // Método para obter a marca
    std::string getMarca() const {
        return marca;
    }

    // Método virtual para destrutor
    virtual ~Veiculo() {}
};

// Classe derivada
class Carro : public Veiculo {
private:
    int numeroPortas;

public:
    // Construtor da classe derivada
    Carro(std::string m, int a, int portas) : Veiculo(m, a), numeroPortas(portas) {}

    // Sobrescrita do método da classe base
    void exibirInfo() override {
        std::cout << "Carro - Marca: " << marca << ", Ano: " << ano 
                  << ", Número de portas: " << numeroPortas << std::endl;
    }

    // Método específico da classe derivada
    int getNumeroPortas() const {
        return numeroPortas;
    }

    // Destrutor da classe derivada
    ~Carro() {}
};

int main() {
    // Criando objetos das classes
    Veiculo v("Generico", 2020);
    Carro c("Fiat", 2023, 4);

    // Chamando os métodos
    v.exibirInfo();
    c.exibirInfo();

    // Demonstrando acesso a método da classe base
    std::cout << "Marca do carro: " << c.getMarca() << std::endl;

    return 0;
}