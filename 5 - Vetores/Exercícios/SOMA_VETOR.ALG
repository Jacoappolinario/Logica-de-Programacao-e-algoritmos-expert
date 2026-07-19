Algoritmo "soma_vetor"

Var
   qtdNumeros : inteiro
   i : inteiro
   valores : vetor [0..9] de real
   soma : real
   media : real
   
Inicio
   escreva("Quantos numeros voce vai digitar? ")
   leia(qtdNumeros)
   
   enquanto (qtdNumeros <= 0) ou (qtdNumeros > 10) faca
      escreva("Valor inválido! Digite um valor maior que 0 e menor ou igual a 10: ")
      leia(qtdNumeros)
   fimenquanto
   
   soma <- 0.0
   
   para i de 0 ate qtdNumeros - 1 faca
      escreva("Digite um numero: ")
      leia(valores[i])
      soma <- soma + valores[i]
   fimpara
   
   media <- soma / qtdNumeros
   
   escreval
   escreva("VALORES = ")
   para i de 0 ate qtdNumeros - 1 faca
      escreva(valores[i]:3:1, "  ")
   fimpara
   
   escreval
   escreval("SOMA = ", soma:4:2)
   escreval("MEDIA = ", media:4:2)

Fimalgoritmo