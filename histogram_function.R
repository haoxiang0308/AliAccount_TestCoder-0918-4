# Função para gerar um histograma e salvar em um arquivo com nome aleatório
generate_histogram <- function(data = NULL, output_dir = ".", ...) {
  # Carregar o pacote ggplot2 se disponível, senão usar base R
  if (!require(ggplot2)) {
    use_ggplot <- FALSE
  } else {
    use_ggplot <- TRUE
  }
  
  # Gerar dados aleatórios se nenhum for fornecido
  if (is.null(data)) {
    data <- rnorm(1000, mean = 50, sd = 15)
  }
  
  # Gerar nome aleatório para o arquivo
  random_name <- paste0(sample(c(letters, LETTERS, 0:9), 12, replace = TRUE), collapse = "")
  file_path <- file.path(output_dir, paste0(random_name, ".png"))
  
  # Criar o histograma
  png(file_path, width = 800, height = 600)
  
  if (use_ggplot) {
    p <- ggplot(data.frame(x = data), aes(x = x)) +
      geom_histogram(bins = 30, fill = "lightblue", color = "black") +
      labs(title = "Histograma", x = "Valor", y = "Frequência") +
      theme_minimal()
    print(p)
  } else {
    hist(data, main = "Histograma", xlab = "Valor", ylab = "Frequência", 
         col = "lightblue", border = "black", ...)
  }
  
  dev.off()
  
  cat("Histograma salvo em:", file_path, "\n")
  return(file_path)
}

# Exemplo de uso:
# generate_histogram()