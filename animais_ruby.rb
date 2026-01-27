class Animal
  def initialize(nome)
    @nome = nome
  end

  def fazer_som
    "Som genérico do animal"
  end

  def descricao
    "#{@nome} é um animal"
  end
end

class Cachorro < Animal
  def initialize(nome, raca)
    super(nome)
    @raca = raca
  end

  def fazer_som
    "Au au!"
  end

  def descricao
    "#{@nome} é um cachorro da raça #{@raca}"
  end

  def buscar_bolinha
    "#{@nome} está buscando a bolinha!"
  end
end

# Exemplo de uso
cachorro = Cachorro.new("Rex", "Labrador")
puts cachorro.descricao
puts cachorro.fazer_som
puts cachorro.buscar_bolinha

animal = Animal.new("Generico")
puts animal.descricao
puts animal.fazer_som