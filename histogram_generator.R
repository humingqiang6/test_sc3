# Função para gerar um histograma e salvar em um arquivo com nome aleatório
generate_histogram <- function(data = NULL, output_dir = ".", ...) {
  # Carregar o ggplot2 se estiver disponível, senão usar base R
  if (!require(ggplot2)) {
    use_ggplot <- FALSE
  } else {
    use_ggplot <- TRUE
  }
  
  # Gerar dados aleatórios se nenhum for fornecido
  if (is.null(data)) {
    data <- rnorm(1000, mean = 50, sd = 15)
  }
  
  # Gerar nome de arquivo aleatório
  random_name <- paste0(sample(c(letters, LETTERS, 0:9), 12, replace = TRUE), collapse = "")
  file_path <- file.path(output_dir, paste0(random_name, ".png"))
  
  # Criar o histograma
  if (use_ggplot) {
    p <- ggplot(data.frame(x = data), aes(x = x)) +
      geom_histogram(bins = 30, fill = "lightblue", color = "black", ...) +
      labs(title = "Histograma", x = "Valor", y = "Frequência") +
      theme_minimal()
    
    # Salvar o gráfico
    ggsave(file_path, plot = p, width = 8, height = 6)
  } else {
    # Usar base R se ggplot2 não estiver disponível
    png(file_path, width = 800, height = 600)
    hist(data, main = "Histograma", xlab = "Valor", ylab = "Frequência", 
         col = "lightblue", border = "black", ...)
    dev.off()
  }
  
  cat("Histograma salvo em:", file_path, "\n")
  return(file_path)
}

# Exemplo de uso:
# generate_histogram()
# generate_histogram(rnorm(500), output_dir = "/workspace")