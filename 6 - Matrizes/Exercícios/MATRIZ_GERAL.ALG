Algoritmo "matriz_geral"

Var
   tamanhoMatriz : inteiro
   i, j : inteiro
   somaPositivos : real
   elementos : vetor [0..9, 0..9] de real
   linha : inteiro
   coluna: inteiro
   
Inicio
   escreva("Qual a ordem da matriz? ")
   leia(tamanhoMatriz)
   
   enquanto (tamanhoMatriz <= 0) ou (tamanhoMatriz > 10) faca
      escreva("Tamanho de ordem invalido! Digite um tamanho entre 1 e 10: ")
      leia(tamanhoMatriz)
   fimenquanto
   
   somaPositivos <- 0
   
   para i de 0 ate tamanhoMatriz - 1 faca
      para j de 0 ate tamanhoMatriz - 1 faca
         escreva("Elemento [", i, ",", j, "]: ")
         leia(elementos[i, j])
         
         se elementos[i, j] > 0 entao
            somaPositivos <- somaPositivos + elementos[i, j]
         fimse
      fimpara
   fimpara
   
   escreval
   escreva("SOMA DOS POSITIVOS: ", somaPositivos:3:1)
   escreval

   escreval
   escreva("Escolha uma linha: ")
   leia(linha)
   
   enquanto (linha < 0) ou (linha > tamanhoMatriz - 1) faca
      escreva("Linha invalida! Digite uma linha entre 0 e ", tamanhoMatriz - 1, ": ")
      leia(linha)
   fimenquanto
   
   escreva("LINHA ESCOLHIDA: ")
   para i de 0 ate tamanhoMatriz - 1 faca
      escreva(elementos[linha, i]:3:1, " ")
   fimpara
   escreval
   
   escreval
   escreva("Escolha uma coluna: ")
   leia(coluna)

   enquanto (coluna < 0) ou (coluna > tamanhoMatriz - 1) faca
      escreva("coluna invalida! Digite uma coluna entre 0 e ", tamanhoMatriz - 1, ": ")
      leia(coluna)
   fimenquanto

   escreva("COLUNA ESCOLHIDA: ")
   para i de 0 ate tamanhoMatriz - 1 faca
      escreva(elementos[i, coluna]:3:1, " ")
   fimpara
   escreval
   
   escreval
   escreva("DIAGONAL PRINCIPAL: ")
   para i de 0 ate tamanhoMatriz - 1 faca
      escreva(elementos[i, i]:3:1, " ")
   fimpara
   escreval
   
   para i de 0 ate tamanhoMatriz - 1 faca
      para j de 0 ate tamanhoMatriz - 1 faca
         se elementos[i, j] < 0 entao
            elementos[i, j] <- elementos[i, j] * elementos[i, j]
         fimse
      fimpara
   fimpara
   
   escreval("MATRIZ ALTERADA:")
   para i de 0 ate tamanhoMatriz - 1 faca
      para j de 0 ate tamanhoMatriz - 1 faca
         escreva(elementos[i, j]:3:1, " ")
      fimpara
      escreval
   fimpara
   
Fimalgoritmo