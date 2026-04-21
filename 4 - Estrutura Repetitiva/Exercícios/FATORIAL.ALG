Algoritmo "fatorial"

Var
   N : inteiro
   fatorial : inteiro
   i :  inteiro

Inicio
   escreva("Digite o valor de N: ")
   leia(N)
   
   enquanto (N < 0) ou (N > 15) faca
      escreval("Erro, valor deve ser entre 0 e 15!")
      escreva("Digite novamente o valor de N: ")
      leia(N)
   fimenquanto
   
   fatorial <- 1
   
   para i de 1 ate N faca
      fatorial <- fatorial * i
   fimpara
   
   escreval("FATORIAL = ", fatorial)

Fimalgoritmo
