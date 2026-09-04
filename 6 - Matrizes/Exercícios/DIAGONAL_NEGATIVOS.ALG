Algoritmo "diagonal_negativos"

Var
   tamanhoMatriz : inteiro
   i, j : inteiro
   quantidadeNegativos : inteiro
   elementos : vetor [0..9, 0..9] de inteiro
   
Inicio
   escreva("Qual a ordem da matriz? ")
   leia(tamanhoMatriz)
   
   enquanto (tamanhoMatriz <= 0) ou (tamanhoMatriz > 10) faca
      escreva("Tamanho de ordem invalido! Digite um tamanho entre 1 e 10: ")
      leia(tamanhoMatriz)
   fimenquanto
   
   quantidadeNegativos <- 0
   
   para i de 0 ate tamanhoMatriz - 1 faca
      para j de 0 ate tamanhoMatriz - 1 faca
         escreva("Elemento [", i, ",", j, "]: ")
         leia(elementos[i, j])
         
         se elementos[i, j] < 0 entao
            quantidadeNegativos <- quantidadeNegativos + 1
         fimse
      fimpara
   fimpara
   
   escreval("DIAGONAL PRINCIPAL:")
   para i de 0 ate tamanhoMatriz - 1 faca
      escreva(elementos[i, i], " ")
   fimpara
   
   escreval
   escreval("QUANTIDADE DE NEGATIVOS = ", quantidadeNegativos)
   
Fimalgoritmo