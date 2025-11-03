# Função que gera um histograma e salva em um arquivo com nome aleatório
generate_and_save_histogram <- function(data = NULL, n = 100, main = "Histograma Gerado", xlab = "Valores", ylab = "Frequência", ...) {
  # Se não for fornecido nenhum dado, gerar dados aleatórios normais
  if (is.null(data)) {
    data <- rnorm(n)
  }
  
  # Gerar um nome de arquivo aleatório
  random_name <- paste0("histogram_", 
                        format(Sys.time(), "%Y%m%d_%H%M%S"), 
                        "_", 
                        sample(1000:9999, 1), 
                        ".png")
  
  # Salvar o histograma em um arquivo PNG
  png(random_name, width = 800, height = 600)
  
  # Criar o histograma
  hist(data, 
       main = main, 
       xlab = xlab, 
       ylab = ylab, 
       col = "lightblue", 
       border = "black",
       ...)
  
  # Fechar o dispositivo gráfico
  dev.off()
  
  # Retornar o nome do arquivo salvo
  cat("Histograma salvo no arquivo:", random_name, "\n")
  return(random_name)
}

# Exemplo de uso:
# generate_and_save_histogram() # Gera dados aleatórios e salva
# generate_and_save_histogram(runif(200, min=0, max=50)) # Com dados específicos