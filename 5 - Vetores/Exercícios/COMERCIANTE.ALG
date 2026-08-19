Algoritmo "comerciante"

Var
   qtdProdutos: inteiro
   i: inteiro
   
   nomesProdutos: vetor [0..9] de caractere
   precosCompra: vetor [0..9] de real
   precosVenda: vetor [0..9] de real
   
   percentualLucro: real
   qtdLucrosAbaixo10: inteiro
   qtdLucrosEntre10e20: inteiro
   qtdLucrosAcima20: inteiro
   
   valorTotalCompra: real
   valorTotalVenda: real
   valorTotalLucro: real
   
Inicio
   escreva("Serao digitados dados de quantos produtos? ")
   leia(qtdProdutos)
   
   enquanto (qtdProdutos <= 0) ou (qtdProdutos > 10) faca
      escreva("A quantidade de produtos deve estar entre 1 e 10. Digite novamente: ")
      leia(qtdProdutos)
   fimenquanto
   
   qtdLucrosAbaixo10 <- 0
   qtdLucrosEntre10e20 <- 0
   qtdLucrosAcima20 <- 0
   
   valorTotalCompra <- 0
   valorTotalVenda <- 0
   
   para i de 0 ate qtdProdutos - 1 faca
      escreval("Produto ", i + 1, ": ")
      escreva("Nome: ")
      leia(nomesProdutos[i])
      
      enquanto nomesProdutos[i] = "" faca
         escreva("O nome do produto nao pode ficar vazio. Digite novamente: ")
         leia(nomesProdutos[i])
      fimenquanto
      
      escreva("Preco de compra: ")
      leia(precosCompra[i])
      
      enquanto precosCompra[i] <= 0 faca
         escreva("O preco de compra deve ser maior que 0. Digite novamente: ")
         leia(precosCompra[i])
      fimenquanto
      
      escreva("Preco de venda: ")
      leia(precosVenda[i])
      
      enquanto precosVenda[i] <= 0 faca
         escreva("O preco de venda deve ser maior que 0. Digite novamente: ")
         leia(precosVenda[i])
      fimenquanto
      
      percentualLucro <- ((precosVenda[i] - precosCompra[i]) / precosCompra[i]) * 100
      
      se percentualLucro < 10 entao
         qtdLucrosAbaixo10 <- qtdLucrosAbaixo10 + 1
      senao
         se percentualLucro <= 20 entao
            qtdLucrosEntre10e20 <- qtdLucrosEntre10e20 + 1
         senao
            qtdLucrosAcima20 <- qtdLucrosAcima20 + 1
         fimse
      fimse
      
      valorTotalCompra <- valorTotalCompra + precosCompra[i]
      valorTotalVenda <- valorTotalVenda + precosVenda[i]
   fimpara
   
   valorTotalLucro <- valorTotalVenda - valorTotalCompra
   
   escreval
   escreval("RELATORIO: ")
   escreval("Lucro abaixo de 10%: ", qtdLucrosAbaixo10)
   escreval("Lucro entre 10% e 20%: ", qtdLucrosEntre10e20)
   escreval("Lucro acima de 20%: ", qtdLucrosAcima20)
   escreval("Valor total de compra: ", valorTotalCompra:4:2)
   escreval("Valor total de venda: ", valorTotalVenda:4:2)
   escreval("Lucro total: ", valorTotalLucro:4:2)
   
Fimalgoritmo