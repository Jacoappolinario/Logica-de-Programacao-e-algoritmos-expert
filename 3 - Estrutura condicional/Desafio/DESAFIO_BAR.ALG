Algoritmo "desafio_bar"

Var
   sexoDoCliente : caractere,
   precoCerveja, precoRefrigerante, precoEspetinhos : real
   cervejasCompradas, refrigerantesComprados, espetinhosComprados : inteiro
   valorCerveja, valorRefrigerante, valorEspetinho : real
   valorIngressoHomem, valorIngressoMulher : real
   valorTotalConsumo, valorDoCouvert, valorDoIngresso, valorTotalDaConta : real
Inicio
   precoCerveja <- 5.00
   precoRefrigerante <- 3.00
   precoEspetinhos <- 7.00
   
   valorIngressoHomem <- 10.00
   valorIngressoMulher <- 8.00
   
   valorDoCouvert <- 4.00

   escreva("Sexo: ")
   leia(sexoDoCliente)
   
   escreva("Quantidade de cervejas: ")
   leia(cervejasCompradas)
   escreva("Quantidade de refrigerantes: ")
   leia(refrigerantesComprados)
   escreva("Quantidade de espetinhos: ")
   leia(espetinhosComprados)
   
   valorCerveja <- cervejasCompradas * precoCerveja
   valorRefrigerante <- refrigerantesComprados * precoRefrigerante
   valorEspetinho <- espetinhosComprados * precoEspetinhos
   
   valorTotalConsumo <-  valorCerveja + valorRefrigerante + valorEspetinho
   
   se sexoDoCliente = "M" entao
      valorDoIngresso <- valorIngressoHomem
   senao
      se sexoDoCliente = "F" entao
         valorDoIngresso <- valorIngressoMulher
      senao
         escreval("Sexo inválido!")
      fimse
   fimse
   
   valorTotalDaConta <- valorTotalConsumo + valorDoIngresso
   
   escreval
   escreval("RELATÓRIO:")
   escreval("Consumo = R$ ", valorTotalConsumo:4:2)
   
   se valorTotalConsumo > 30 entao
      escreval("Isento de Couvert")
   senao
      valorTotalDaConta <- valorTotalDaConta + valorDoCouvert
      escreval("Couvert = R$ ", valorDoCouvert:4:2)
   fimse
   
   escreval("Ingresso = R$ ", valorDoIngresso:4:2)
   escreval
   escreva("Valor a pagar = R$ ", valorTotalDaConta:4:2)
Fimalgoritmo