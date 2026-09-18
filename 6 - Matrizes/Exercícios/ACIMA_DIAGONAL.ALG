Algoritmo "acima_diagonal"

Var
   tamanhoMatriz : inteiro
   i, j : inteiro
   somaAcimaDiagonal : inteiro
   elementos : vetor [0..9, 0..9] de inteiro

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
         
         se i < j entao
            somaAcimaDiagonal <- somaAcimaDiagonal + elementos[i, j]
         fimse
      fimpara
   fimpara
   
   somaAcimaDiagonal <- 0
   
   para i de 0 ate tamanhoMatriz - 1 faca
      para j de i + 1 ate tamanhoMatriz - 1 faca
         somaAcimaDiagonal <- somaAcimaDiagonal + elementos[i, j]
      fimpara
   fimpara
   
   escreva("SOMA DOS ELEMENTOS ACIMA DA DIAGONAL PRINCIPAL = ", somaAcimaDiagonal)
   
Fimalgoritmo