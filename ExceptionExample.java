import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExceptionExample {
    public static void main(String[] args) {
        // Gerar um nome de arquivo aleatório
        String fileName = "output_" + Math.abs(new Random().nextInt()) + ".txt";
        
        try {
            // Forçar uma exceção
            throw new RuntimeException("Esta é uma exceção lançada intencionalmente!");
        } catch (RuntimeException e) {
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Salvar a informação da exceção em um arquivo com nome aleatório
            try (FileWriter writer = new FileWriter(fileName)) {
                writer.write("Exceção lançada e capturada:\n");
                writer.write("Mensagem: " + e.getMessage() + "\n");
                writer.write("Tipo: " + e.getClass().getSimpleName() + "\n");
                writer.write("Data: " + new java.util.Date() + "\n");
                
                System.out.println("Exceção salva no arquivo: " + fileName);
            } catch (IOException ioException) {
                System.out.println("Erro ao salvar arquivo: " + ioException.getMessage());
            }
        }
    }
}