import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExcecaoAleatoria {
    public static void main(String[] args) {
        // Gerar um nome de arquivo aleatório
        String caracteres = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        StringBuilder nomeArquivo = new StringBuilder();
        Random random = new Random();
        
        // Criar nome com 10 caracteres aleatórios
        for (int i = 0; i < 10; i++) {
            nomeArquivo.append(caracteres.charAt(random.nextInt(caracteres.length())));
        }
        nomeArquivo.append(".txt");
        
        System.out.println("Nome do arquivo gerado: " + nomeArquivo.toString());
        
        try {
            // Forçar uma exceção
            throw new RuntimeException("Esta é uma exceção lançada intencionalmente!");
        } catch (RuntimeException e) {
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Salvar informações da exceção em um arquivo com nome aleatório
            try (FileWriter writer = new FileWriter(nomeArquivo.toString())) {
                writer.write("Exceção capturada: " + e.getMessage() + "\n");
                writer.write("Classe da exceção: " + e.getClass().getName() + "\n");
                writer.write("Data e hora: " + java.time.LocalDateTime.now() + "\n");
                
                writer.write("Stack trace:\n");
                for (StackTraceElement element : e.getStackTrace()) {
                    writer.write(element.toString() + "\n");
                }
                
                System.out.println("Informações da exceção salvas no arquivo: " + nomeArquivo.toString());
            } catch (IOException ioException) {
                System.err.println("Erro ao escrever no arquivo: " + ioException.getMessage());
            }
        }
    }
}