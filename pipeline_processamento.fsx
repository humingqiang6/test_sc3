open System

// Função que processa dados usando pipeline
let processarDadosPipeline (dados: int list) : int list =
    dados
    |> List.filter (fun x -> x > 0)
    |> List.map (fun x -> x * 2)
    |> List.sort
    |> List.rev

// Função para gerar nome aleatório baseado em GUID
let gerarNomeAleatorio () : string =
    sprintf "processamento_%s.txt" (Guid.NewGuid().ToString().Substring(0, 8))

// Função principal que processa dados e salva em arquivo
let processarESalvar dados =
    let resultado = processarDadosPipeline dados
    let nomeArquivo = gerarNomeAleatorio ()
    
    // Salvar resultado em arquivo
    System.IO.File.WriteAllLines(
        nomeArquivo,
        [yield $"Processamento realizado em: {DateTime.Now}";
         yield "";
         yield "Resultados:";
         for valor in resultado do
             yield string valor]
    
    printfn "Dados processados e salvos em: %s" nomeArquivo
    printfn "Total de elementos processados: %d" (List.length resultado)
    printfn "Primeiro elemento: %d" (List.head resultado)
    
    nomeArquivo, resultado

// Exemplo de uso
[<EntryPoint>]
let main argv =
    let dadosEntrada = [1; -5; 3; 7; -2; 9; 0; 4; 6; -8; 2]
    
    printfn "Dados de entrada: %A" dadosEntrada
    printfn ""
    
    let nomeArquivo, resultado = processarESalvar dadosEntrada
    
    printfn ""
    printfn "Conteúdo do arquivo %s:" nomeArquivo
    printfn "%s" (System.IO.File.ReadAllText(nomeArquivo))
    
    0