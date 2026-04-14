<?php

/**
 * Classe de exemplo com propriedades e métodos mágicos do PHP
 */
class MagicClass2697e5296f32ce75
{
    private array $data = [];
    private string $prefix = 'magic_';

    /**
     * Método mágico __construct
     */
    public function __construct(array $initialData = [])
    {
        $this->data = $initialData;
        echo "Objeto criado com sucesso!\n";
    }

    /**
     * Método mágico __set - intercepta atribuição de propriedades inexistentes
     */
    public function __set(string $name, mixed $value): void
    {
        $this->data[$this->prefix . $name] = $value;
        echo "Propriedade '{$name}' definida com valor: {$value}\n";
    }

    /**
     * Método mágico __get - intercepta leitura de propriedades inexistentes
     */
    public function __get(string $name): mixed
    {
        $key = $this->prefix . $name;
        if (array_key_exists($key, $this->data)) {
            return $this->data[$key];
        }
        echo "Propriedade '{$name}' não existe!\n";
        return null;
    }

    /**
     * Método mágico __isset - verifica se propriedade está definida
     */
    public function __isset(string $name): bool
    {
        $key = $this->prefix . $name;
        return isset($this->data[$key]);
    }

    /**
     * Método mágico __unset - remove propriedade
     */
    public function __unset(string $name): void
    {
        $key = $this->prefix . $name;
        unset($this->data[$key]);
        echo "Propriedade '{$name}' removida!\n";
    }

    /**
     * Método mágico __call - intercepta chamadas de métodos inexistentes
     */
    public function __call(string $name, array $arguments): mixed
    {
        echo "Método '{$name}' chamado com argumentos: " . implode(', ', $arguments) . "\n";
        return "Resultado dinâmico do método {$name}";
    }

    /**
     * Método mágico __toString - retorna representação em string do objeto
     */
    public function __toString(): string
    {
        return "MagicClass2697e5296f32ce75 com " . count($this->data) . " propriedades";
    }

    /**
     * Método mágico __invoke - permite chamar o objeto como função
     */
    public function __invoke(string $action): string
    {
        return "Objeto invocado com ação: {$action}";
    }

    /**
     * Método mágico __clone - executado quando o objeto é clonado
     */
    public function __clone(): void
    {
        echo "Objeto clonado!\n";
    }

    /**
     * Método mágico __debugInfo - personaliza output do var_dump
     */
    public function __debugInfo(): array
    {
        return [
            'propriedades' => count($this->data),
            'dados' => $this->data
        ];
    }
}

// Exemplo de uso
$obj = new MagicClass2697e5296f32ce75(['magic_nome' => 'Teste']);
$obj->idade = 25;
echo $obj->idade . "\n";
echo $obj->nome . "\n";
echo ($obj->idade ? 'Existe' : 'Não existe') . "\n";
unset($obj->idade);
echo $obj->metodoDinamico('arg1', 'arg2') . "\n";
echo $obj . "\n";
echo $obj('executar') . "\n";
$clone = clone $obj;
var_dump($obj);
