Algoritmo "negativos"

Var
   qtdNumeros : inteiro
   numeros : vetor [0..9] de inteiro
   i : inteiro
   
Inicio
   escreva("Quantos numeros voce vai digitar? ")
   leia(qtdNumeros)
   
   enquanto (qtdNumeros <= 0) ou (qtdNumeros > 10) faca
      escreval("Valor inválido! Digite um valor maior que 0 e menor ou igual a 10: ")
      leia(qtdNumeros)
   fimenquanto
   
   para i de 0 ate qtdNumeros - 1 faca
      escreva("Digite um numero: ")
      leia(numeros[i])
   fimpara
   
   escreval("NUMEROS NEGATIVOS:")
   para i de 0 ate qtdNumeros - 1 faca
      se numeros[i] < 0 entao
         escreval(numeros[i])
      fimse
   fimpara

Fimalgoritmo