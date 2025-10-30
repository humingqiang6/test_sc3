class Pessoa {
  String nome;
  int idade;
  String? endereco;

  // Construtor nomeado padrão
  Pessoa({required this.nome, required this.idade, this.endereco});

  // Construtor nomeado adicional
  Pessoa.nomeCompleto({required this.nome, required this.idade, this.endereco});

  // Método para exibir informações
  void exibirInformacoes() {
    print('Nome: $nome');
    print('Idade: $idade');
    print('Endereço: $endereco');
  }
}

// Exemplo de uso
void main() {
  // Usando o construtor nomeado padrão
  var pessoa1 = Pessoa(nome: 'João', idade: 30, endereco: 'Rua A, 123');
  pessoa1.exibirInformacoes();

  print('---');

  // Usando o construtor nomeado adicional
  var pessoa2 = Pessoa.nomeCompleto(nome: 'Maria Silva', idade: 25);
  pessoa2.exibirInformacoes();
}