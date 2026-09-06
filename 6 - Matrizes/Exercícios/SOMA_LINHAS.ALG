Algoritmo "soma_linhas"

Var
   qtdLinhas : inteiro
   qtdColunas : inteiro
   i, j : inteiro
   elementos : vetor [0..9, 0..9] de real
   somaLinha : real
   resultadoSoma : vetor [0..9] de real
Inicio
   escreva("Qual a quantidade de linhas da matriz? ")
   leia(qtdLinhas)
   
   enquanto (qtdLinhas <= 0) ou (qtdLinhas > 10) faca
      escreva("Quantidade de linhas invalida! Digite uma quantidade entre 1 e 10:")
      leia(qtdLinhas)
   fimenquanto
   
   escreva("Qual a quantidade de colunas da matriz? ")
   leia(qtdColunas)
   
   enquanto (qtdColunas <= 0) ou (qtdColunas > 10) faca
      escreva("Quantidade de colunas invalida! Digite uma quantidade entre 1 e 10:")
      leia(qtdColunas)
   fimenquanto
   
   para i de 0 ate qtdLinhas - 1 faca
      somaLinha <- 0
      escreval("Digite os elementos da ", i + 1, "a. linha:")
      para j de 0 ate qtdColunas - 1 faca
         leia(elementos[i,j])
         
         somaLinha <- somaLinha + elementos[i, j]
      fimpara
      resultadoSoma[i] <- somaLinha
   fimpara
   
   escreval("VETOR GERADO:")
   para i de 0 ate qtdLinhas - 1 faca
      escreval(resultadoSoma[i]:3:1)
   fimpara

Fimalgoritmo