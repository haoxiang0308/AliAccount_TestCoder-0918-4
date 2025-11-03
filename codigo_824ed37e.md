# Exemplos de Blocos de Código com Destaque de Sintaxe

Aqui estão exemplos de blocos de código em diferentes linguagens com destaque de sintaxe:

## Python

```python
def hello_world():
    """
    Função que imprime 'Olá, Mundo!' na tela
    """
    print("Olá, Mundo!")
    
    # Exemplo de loop
    for i in range(5):
        print(f"Número: {i}")
    
    # Exemplo de lista com compreensão
    quadrados = [x**2 for x in range(10) if x % 2 == 0]
    print(f"Quadrados pares: {quadrados}")

# Chamada da função
hello_world()
```

## JavaScript

```javascript
// Função para calcular o fatorial de um número
function factorial(n) {
    if (n <= 1) {
        return 1;
    }
    return n * factorial(n - 1);
}

// Exemplo de uso
const number = 5;
console.log(`Fatorial de ${number} é ${factorial(number)}`);

// Exemplo de manipulação de array
const fruits = ['maçã', 'banana', 'laranja'];
const uppercaseFruits = fruits.map(fruit => fruit.toUpperCase());
console.log(uppercaseFruits);

// Exemplo de arrow function
const soma = (a, b) => a + b;
console.log(`Soma de 3 + 4 = ${soma(3, 4)}`);
```

## HTML

```html
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Exemplo HTML</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f0f0f0;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        h1 {
            color: #333;
            text-align: center;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Exemplo de Página HTML</h1>
        <p>Este é um parágrafo de exemplo.</p>
        <ul>
            <li>Item 1</li>
            <li>Item 2</li>
            <li>Item 3</li>
        </ul>
        <button onclick="alert('Botão clicado!')">Clique aqui</button>
    </div>
</body>
</html>
```

## CSS

```css
/* Estilos para cabeçalhos */
h1 {
    color: #2c3e50;
    font-size: 2.5em;
    text-align: center;
    margin-bottom: 20px;
}

/* Estilos para botões */
.btn {
    display: inline-block;
    padding: 10px 20px;
    background-color: #3498db;
    color: white;
    text-decoration: none;
    border-radius: 5px;
    transition: background-color 0.3s ease;
}

.btn:hover {
    background-color: #2980b9;
}

/* Estilos para containers */
.container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 20px;
}

/* Estilos para listas */
ul, ol {
    margin: 15px 0;
    padding-left: 20px;
}

li {
    margin: 5px 0;
}

/* Media query para dispositivos móveis */
@media (max-width: 768px) {
    .container {
        padding: 10px;
    }
    
    h1 {
        font-size: 2em;
    }
}
```

## Java

```java
import java.util.ArrayList;
import java.util.List;

public class ExemploJava {
    
    // Método para calcular o quadrado de um número
    public static int quadrado(int numero) {
        return numero * numero;
    }
    
    // Classe interna para representar um ponto
    static class Ponto {
        private int x, y;
        
        public Ponto(int x, int y) {
            this.x = x;
            this.y = y;
        }
        
        public int getX() { return x; }
        public int getY() { return y; }
        
        @Override
        public String toString() {
            return String.format("Ponto(%d, %d)", x, y);
        }
    }
    
    public static void main(String[] args) {
        // Exemplo de uso do método quadrado
        int num = 5;
        System.out.println("Quadrado de " + num + " é: " + quadrado(num));
        
        // Exemplo de uso de coleções
        List<Ponto> pontos = new ArrayList<>();
        pontos.add(new Ponto(1, 2));
        pontos.add(new Ponto(3, 4));
        pontos.add(new Ponto(5, 6));
        
        // Exibindo os pontos
        for (Ponto p : pontos) {
            System.out.println(p);
        }
    }
}
```

## C++

```cpp
#include <iostream>
#include <vector>
#include <string>

// Template para encontrar o máximo entre dois valores
template<typename T>
T maximo(T a, T b) {
    return (a > b) ? a : b;
}

class Pessoa {
private:
    std::string nome;
    int idade;
    
public:
    Pessoa(std::string n, int i) : nome(n), idade(i) {}
    
    void apresentar() const {
        std::cout << "Olá, meu nome é " << nome << " e tenho " << idade << " anos." << std::endl;
    }
    
    int getIdade() const { return idade; }
    std::string getNome() const { return nome; }
};

int main() {
    // Exemplo de uso do template
    int maior = maximo(10, 20);
    std::cout << "Maior entre 10 e 20: " << maior << std::endl;
    
    // Exemplo de uso da classe
    Pessoa pessoa1("João", 25);
    pessoa1.apresentar();
    
    // Exemplo de vetor
    std::vector<int> numeros = {1, 2, 3, 4, 5};
    std::cout << "Números: ";
    for (int n : numeros) {
        std::cout << n << " ";
    }
    std::cout << std::endl;
    
    return 0;
}
```

## Conclusão

Esses são exemplos de blocos de código em diferentes linguagens de programação com destaque de sintaxe adequado para Markdown. Cada linguagem tem sua sintaxe específica e convenções que são respeitadas pelo mecanismo de destaque de código.