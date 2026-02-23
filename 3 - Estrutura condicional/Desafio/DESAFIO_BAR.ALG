Algoritmo "desafio_bar"
// Autor: Jacó Apolinário
// Data: 18/02/2026
// Descrição: Sistema para calcular a conta de um cliente em um bar,
// considerando consumo, ingresso e possível cobrança de couvert.

Const
   // Preços dos produtos
   PRECO_CERVEJA = 5.00
   PRECO_REFRIGERANTE = 3.00
   PRECO_ESPETINHO = 7.00
   
   // Valores de ingresso
   VALOR_INGRESSO_HOMEM = 10.00
   VALOR_INGRESSO_MULHER = 8.00
   
   // Valor fixo adicional
   VALOR_COUVERT = 4.00
Var
   // Dados do cliente
   sexoDoCliente : caractere,

   // Quantidade de produtos
   cervejasCompradas : inteiro
   refrigerantesComprados : inteiro
   espetinhosComprados : inteiro
   
   // Subtotais
   subtotalCervejas : real
   subtotalRefrigerantes : real
   subtotalEspetinhos : real
   
   // Totais
   totalConsumo : real
   valorIngresso : real
   totalConta : real
Inicio
   escreva("Sexo: ")
   leia(sexoDoCliente)
   
   enquanto (sexoDoCliente <> "M") e (sexoDoCliente <> "F") faca
      escreval("Sexo inválido! Digite apenas M ou F.")
      escreva("Sexo: ")
      leia(sexoDoCliente)
   fimenquanto
   
   escreva("Quantidade de cervejas: ")
   leia(cervejasCompradas)
   escreva("Quantidade de refrigerantes: ")
   leia(refrigerantesComprados)
   escreva("Quantidade de espetinhos: ")
   leia(espetinhosComprados)
   
   se sexoDoCliente = "M" entao
      valorIngresso <- VALOR_INGRESSO_HOMEM
   senao
      valorIngresso <- VALOR_INGRESSO_MULHER
   fimse
   
   subtotalCervejas <- cervejasCompradas * PRECO_CERVEJA
   subtotalRefrigerantes <- refrigerantesComprados * PRECO_REFRIGERANTE
   subtotalEspetinhos <- espetinhosComprados * PRECO_ESPETINHO
   
   totalConsumo <-  subtotalCervejas + subtotalRefrigerantes + subtotalEspetinhos
   totalConta <- valorIngresso + totalConsumo
   
   escreval
   escreval("RELATÓRIO:")
   escreval("Consumo = R$ ", totalConsumo:4:2)
   
   se totalConsumo > 30 entao
      escreval("Isento de Couvert")
   senao
      totalConta <- totalConta + VALOR_COUVERT
      escreval("Couvert = R$ ", VALOR_COUVERT:4:2)
   fimse
   
   escreval("Ingresso = R$ ", valorIngresso:4:2)
   escreval
   escreva("Valor a pagar = R$ ", totalConta:4:2)
Fimalgoritmo