Algoritmo "experiencias"

Var
   N : inteiro
   i : inteiro
   quantidadeCobaias : inteiro
   tipoCobaia : caractere
   
   totalCobaias : inteiro
   totalCoelhos : inteiro
   totalRatos : inteiro
   totalSapos : inteiro
   
   percentualCoelhos : real
   percentualRatos : real
   percentualSapos : real
   
Inicio
   escreva("Quantos casos de testes serao digitados? ")
   leia(N)
   
   enquanto N <= 0 faça
      escreval("Valor invalido. Informe um numero de casos maior que zero.")
      escreva("Informe novamente o numero de casos: ")
      leia(N)
   fimenquanto
   
   totalCobaias <- 0
   totalCoelhos <- 0
   totalRatos <- 0
   totalSapos <- 0
   
   para i de 1 ate N faca
      escreva("Quantidade de cobaias: ")
      leia(quantidadeCobaias)
      
      enquanto quantidadeCobaias <= 0 faca
         escreval("Valor invalido. A quantidade deve ser maior que zero.")
         escreva("Informe novamente a quantidade de cobaias: ")
         leia(quantidadeCobaias)
      fimenquanto
      
      escreva("Tipo de cobaia: ")
      leia(tipoCobaia)
      
      enquanto (tipoCobaia <> "C") e (tipoCobaia <> "R") e (tipoCobaia <> "S") faca
         escreval("Valor invalido. Use C (coelho), R (rato) ou S (sapo).")
         escreva("Informe novamente o tipo de cobaia: ")
         leia(tipoCobaia)
      fimenquanto
      
      totalCobaias <- totalCobaias + quantidadeCobaias
      
      escolha tipoCobaia
      caso "C"
          totalCoelhos <- totalCoelhos + quantidadeCobaias
      caso "R"
          totalRatos <- totalRatos + quantidadeCobaias
      caso "S"
          totalSapos <- totalSapos + quantidadeCobaias
      fimescolha
   fimpara
   
   percentualCoelhos <- (totalCoelhos / totalCobaias) * 100.0
   percentualRatos <- (totalRatos / totalCobaias) * 100.0
   percentualSapos <- (totalSapos / totalCobaias) * 100.0

   escreval("RELATORIO FINAL:")
   escreval("Total: ", totalCobaias, " cobaias")
   escreval("Total de coelhos: ", totalCoelhos)
   escreval("Total de ratos: ", totalRatos)
   escreval("Total de sapos: ", totalSapos)
   escreval("Percentual de coelhos: ", percentualCoelhos:4:2)
   escreval("Percentual de ratos: ", percentualRatos:4:2)
   escreval("Percentual de sapos: ", percentualSapos:4:2)

Fimalgoritmo