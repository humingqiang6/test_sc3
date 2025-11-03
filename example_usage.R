# Exemplo de uso da função generate_and_save_histogram

# Carregar a função
source("histogram_function.R")

# Exemplo 1: Gerar histograma com dados aleatórios normais (padrão)
cat("Exemplo 1: Gerando histograma com dados normais aleatórios\n")
histogram_file1 <- generate_and_save_histogram()

# Exemplo 2: Gerar histograma com dados uniformes
cat("\nExemplo 2: Gerando histograma com dados uniformes\n")
histogram_file2 <- generate_and_save_histogram(runif(200, min=0, max=50))

# Exemplo 3: Gerar histograma com dados personalizados
cat("\nExemplo 3: Gerando histograma com dados específicos\n")
dados_especificos <- c(rep(1, 10), rep(2, 20), rep(3, 30), rep(4, 20), rep(5, 10))
histogram_file3 <- generate_and_save_histogram(dados_especificos, main="Histograma com Dados Personalizados", xlab="Valores", ylab="Frequência")

cat("\nArquivos gerados:\n")
cat("-", histogram_file1, "\n")
cat("-", histogram_file2, "\n")
cat("-", histogram_file3, "\n")