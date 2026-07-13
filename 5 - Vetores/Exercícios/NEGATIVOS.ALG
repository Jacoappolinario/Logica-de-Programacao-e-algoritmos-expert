Algoritmo "negativos"

Var
   N : inteiro
   numerosNegativos : vetor [0..9] de inteiro
   i : inteiro
   
Inicio
   escreva("Quantos numeros voce vai digitar? ")
   leia(N)
   
   enquanto (N < 0) ou (N > 10) faca
      escreval("Valor inválido! Digite um valor maior que 0 e menor ou igual a 10: ")
      leia(N)
   fimenquanto
   
   para i de 0 ate N - 1 faca
      escreva("Digite um numero: ")
      leia(numerosNegativos[i])
   fimpara
   
   escreval("NUMEROS NEGATIVOS:")
   para i de 0 ate N - 1 faca
      se numerosNegativos[i] < 0 entao
         escreval(numerosNegativos[i])
      fimse
   fimpara

Fimalgoritmo