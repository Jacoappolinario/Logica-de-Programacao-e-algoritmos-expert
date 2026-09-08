Algoritmo "cada_linha"

Var
   tamanhoMatriz : inteiro
   i, j : inteiro
   elementos : vetor [0..9, 0..9] de inteiro
   maiorPorLinha : vetor [0..9] de inteiro
   
Inicio
   escreva("Qual a ordem da matriz? ")
   leia(tamanhoMatriz)
   
   enquanto (tamanhoMatriz <= 0) ou (tamanhoMatriz > 10) faca
      escreva("Tamanho de ordem invalido! Digite um tamanho entre 1 e 10: ")
      leia(tamanhoMatriz)
   fimenquanto
   
   para i de 0 ate tamanhoMatriz - 1 faca
      para j de 0 ate tamanhoMatriz - 1 faca
         escreva("Elemento [", i, ",", j, "]: ")
         leia(elementos[i, j])
         
         se j = 0 entao
            maiorPorLinha[i] <- elementos[i, j]
         senao
            se elementos[i,j] > maiorPorLinha[i] entao
               maiorPorLinha[i] <- elementos[i, j]
            fimse
         fimse
      fimpara
   fimpara
   
   escreval("MAIOR ELEMENTO DE CADA LINHA:")
   para i de 0 ate tamanhoMatriz - 1 faca
      escreval(maiorPorLinha[i])
   fimpara
   
Fimalgoritmo