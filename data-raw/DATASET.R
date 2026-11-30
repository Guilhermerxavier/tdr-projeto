
# Script para preparar o conjunto de dados do pacote academias

# Carrega as funções do pacote
devtools::load_all()

# Organiza os dados de acessos das academias
acessos <- arrumar_acessos()

# Salva o conjunto de dados no pacote
usethis::use_data(
  acessos,
  overwrite = TRUE
)

