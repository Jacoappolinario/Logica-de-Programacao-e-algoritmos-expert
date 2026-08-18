Algoritmo "numeros_pares"

Var
   qtdNumeros : inteiro
   i : inteiro
   numeros : vetor [0..9] de inteiro
   qtdPares : inteiro
   
Inicio
   escreva("Quantos numeros voce vai digitar? ")
   leia(qtdNumeros)

   enquanto (qtdNumeros <= 0) ou (qtdNumeros > 10) faca
      escreva("Valor inválido! Digite um valor entre 1 e 10: ")
      leia(qtdNumeros)
   fimenquanto
   
   para i de 0 ate qtdNumeros - 1 faca
      escreva("Digite um numero: ")
      leia(numeros[i])
   fimpara
   
   qtdPares <- 0
   
   escreval
   escreval("NUMEROS PARES:")
   para i de 0 ate qtdNumeros - 1 faca
      se numeros[i] % 2 = 0 entao
         escreva(numeros[i], "  ")
         qtdPares <- qtdPares + 1
      fimse
   fimpara
   
   escreval
   escreval
   escreval("QUANTIDADE DE PARES = ", qtdPares)
   
Fimalgoritmo