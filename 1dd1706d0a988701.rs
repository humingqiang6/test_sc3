// Exemplo de uso de match em Rust para lidar com diferentes valores de enum

#[derive(Debug)]
enum Valor {
    Numero(i32),
    Texto(String),
    Booleano(bool),
    Nenhum,
}

fn processar_valor(valor: Valor) -> String {
    match valor {
        Valor::Numero(n) => format!("Recebi um número: {}", n),
        Valor::Texto(s) => format!("Recebi um texto: '{}'", s),
        Valor::Booleano(b) => format!("Recebi um booleano: {}", b),
        Valor::Nenhum => "Recebi nenhum valor".to_string(),
    }
}

fn main() {
    // Testando diferentes valores de enum
    let valores = vec![
        Valor::Numero(42),
        Valor::Texto("Olá, Rust!".to_string()),
        Valor::Booleano(true),
        Valor::Nenhum,
    ];

    for valor in valores {
        println!("{}", processar_valor(valor));
    }

    // Exemplo de match com Option
    let opcoes: Vec<Option<i32>> = vec![Some(5), None, Some(10)];
    
    for opcao in opcoes {
        match opcao {
            Some(valor) => println!("Valor encontrado: {}", valor),
            None => println!("Nenhum valor"),
        }
    }

    // Exemplo de match com Result
    let resultados: Vec<Result<i32, &str>> = vec![Ok(20), Err("Erro!"), Ok(30)];
    
    for resultado in resultados {
        match resultado {
            Ok(valor) => println!("Resultado bem-sucedido: {}", valor),
            Err(erro) => println!("Erro encontrado: {}", erro),
        }
    }
}