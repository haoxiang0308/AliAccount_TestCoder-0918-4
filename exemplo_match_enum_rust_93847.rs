// Definição de um enum para demonstrar o uso de match
enum Status {
    Concluido,
    Pendente,
    Erro,
    Processando(String),
}

// Função que demonstra o uso de match com diferentes valores do enum
fn tratar_status(status: Status) -> String {
    match status {
        Status::Concluido => "Operação concluída com sucesso!".to_string(),
        Status::Pendente => "Aguardando processamento...".to_string(),
        Status::Erro => "Ocorreu um erro na operação.".to_string(),
        Status::Processando(mensagem) => format!("Em processamento: {}", mensagem),
    }
}

fn main() {
    // Exemplos de uso do match com diferentes valores do enum
    let status1 = Status::Concluido;
    let status2 = Status::Pendente;
    let status3 = Status::Erro;
    let status4 = Status::Processando("Carregando dados...".to_string());

    println!("{}", tratar_status(status1));
    println!("{}", tratar_status(status2));
    println!("{}", tratar_status(status3));
    println!("{}", tratar_status(status4));

    // Demonstração de como usar match com Option<T>
    let valores: Vec<Option<i32>> = vec![Some(10), None, Some(25), None, Some(5)];

    for valor in valores {
        match valor {
            Some(numero) => println!("Valor encontrado: {}", numero),
            None => println!("Nenhum valor encontrado"),
        }
    }

    // Demonstração de como usar match com Result<T, E>
    let resultados: Vec<Result<i32, &str>> = vec![
        Ok(42),
        Err("Erro de divisão por zero"),
        Ok(100),
        Err("Erro de memória insuficiente"),
    ];

    for resultado in resultados {
        match resultado {
            Ok(valor) => println!("Resultado bem-sucedido: {}", valor),
            Err(erro) => println!("Ocorreu um erro: {}", erro),
        }
    }
}