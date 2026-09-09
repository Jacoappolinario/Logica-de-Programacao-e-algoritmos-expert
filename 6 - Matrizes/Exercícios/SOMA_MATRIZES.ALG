Algoritmo "soma_matrizes"

Var
   qtdLinhas : inteiro
   qtdColunas : inteiro
   i, j : inteiro
   elementosA : vetor [0..9, 0..9] de inteiro
   elementosB : vetor [0..9, 0..9] de inteiro
   elementosC : vetor [0..9, 0..9] de inteiro
   
Inicio
   escreva("Quantas linhas vai ter cada matriz? ")
   leia(qtdLinhas)
   
   enquanto (qtdLinhas <= 0) ou (qtdLinhas > 10) faca
      escreva("Quantidade de linhas invalida! Digite uma quantidade entre 1 e 10: ")
      leia(qtdLinhas)
   fimenquanto
   
   escreva("Quantas colunas vai ter cada matriz? ")
   leia(qtdColunas)
   
   enquanto (qtdColunas <= 0) ou (qtdColunas > 10) faca
      escreva("Quantidade de colunas invalida! Digite uma quantidade entre 1 e 10: ")
      leia(qtdColunas)
   fimenquanto
   
   escreval("Digite os valores da matriz A: ")
   para i de 0 ate qtdLinhas - 1 faca
      para j de 0 ate qtdColunas - 1 faca
         escreva("Elemento [", i, ",", j, "]: ")
         leia(elementosA[i, j])
      fimpara
   fimpara
   
   escreval("Digite os valores da matriz B: ")
   para i de 0 ate qtdLinhas - 1 faca
      para j de 0 ate qtdColunas - 1 faca
         escreva("Elemento [", i, ",", j, "]: ")
         leia(elementosB[i, j])
      fimpara
   fimpara

   para i de 0 ate qtdLinhas - 1 faca
      para j de 0 ate qtdColunas - 1 faca
         elementosC[i, j] <- elementosA[i, j] + elementosB[i, j]
      fimpara
   fimpara
   
   escreval("MATRIZ SOMA:")
   para i de 0 ate qtdLinhas - 1 faca
      para j de 0 ate qtdColunas - 1 faca
         se j > 0 entao
            escreva(" ")
         fimse

         escreva(elementosC[i, j])
      fimpara
      escreval
   fimpara

Fimalgoritmo