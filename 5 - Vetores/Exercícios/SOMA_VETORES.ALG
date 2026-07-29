Algoritmo "soma_vetores"

Var
   qtdValores : inteiro
   i : inteiro
   vetorA : vetor [0..9] de inteiro
   vetorB : vetor [0..9] de inteiro
   vetorC : vetor [0..9] de inteiro
Inicio
   escreva("Quantos valores vai ter cada vetor? ")
   leia(qtdValores)
   
   enquanto (qtdValores <= 0) ou (qtdValores > 10) faca
      escreva("Valor invalido! Digite um valor entre 1 e 10: ")
      leia(qtdValores)
   fimenquanto
   
   escreval("Digite os valores do vetor A: ")
   para i de 0 ate qtdValores - 1 faca
      leia(vetorA[i])
   fimpara
   
   escreval("Digite os valores do vetor B: ")
   para i de 0 ate qtdValores - 1 faca
      leia(vetorB[i])
      vetorC[i] <- vetorA[i] + vetorB[i]
   fimpara
   
   escreval("VETOR RESULTANTE:")
   para i de 0 ate qtdValores - 1 faca
      escreval(vetorC[i])
   fimpara
   
Fimalgoritmo