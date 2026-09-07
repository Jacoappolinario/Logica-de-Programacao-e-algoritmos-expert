Algoritmo "negativos_matriz"

Var
   qtdLinhas : inteiro
   qtdColunas : inteiro
   i, j : inteiro
   elementos : vetor [0..9, 0..9] de inteiro
   
Inicio
   escreva("Qual a quantidade de linhas da matriz? ")
   leia(qtdLinhas)
   
   enquanto (qtdLinhas <= 0) ou (qtdLinhas > 10) faca
      escreva("Quantidade de linhas invalida! Digite uma quantidade entre 1 e 10: ")
      leia(qtdLinhas)
   fimenquanto
   
   escreva("Qual a quantidade de colunas da matriz? ")
   leia(qtdColunas)
   
   enquanto (qtdColunas <= 0) ou (qtdColunas > 10) faca
      escreva("Quantidade de colunas invalida! Digite uma quantidade entre 1 e 10: ")
      leia(qtdColunas)
   fimenquanto
   
   para i de 0 ate qtdLinhas - 1 faca
      para j de 0 ate qtdColunas - 1 faca
         escreva("Elemento [", i, ",", j, "]: ")
         leia(elementos[i, j])
      fimpara
   fimpara
   
   escreval("VALORES NEGATIVOS:")
   para i de 0 ate qtdLinhas - 1 faca
      para j de 0 ate qtdColunas - 1 faca
         se elementos[i, j] < 0 entao
            escreval(elementos[i,j])
         fimse
      fimpara
   fimpara
   
Fimalgoritmo