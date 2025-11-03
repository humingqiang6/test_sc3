// Enum com casos associados (Associated Values)
enum Resultado<T> {
    case sucesso(T)
    case falha(String)
    case carregando(Progresso)
}

struct Progresso {
    let atual: Int
    let total: Int
}

// Exemplo de uso
let resultado1 = Resultado.sucesso("Operação concluída com sucesso!")
let resultado2 = Resultado.falha("Erro de conexão")
let resultado3 = Resultado.carregando(Progresso(atual: 50, total: 100))

// Demonstração de como extrair os valores
switch resultado1 {
case .sucesso(let valor):
    print("Sucesso: \(valor)")
case .falha(let mensagem):
    print("Falha: \(mensagem)")
case .carregando(let progresso):
    print("Carregando: \(progresso.atual)/\(progresso.total)")
}