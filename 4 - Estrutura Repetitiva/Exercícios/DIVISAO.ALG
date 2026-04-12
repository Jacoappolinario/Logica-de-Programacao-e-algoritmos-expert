Algoritmo "divisao"

Var
   N : inteiro
   i : inteiro
   numerador : inteiro
   denominador : inteiro
   resultado : real
   
Inicio
   escreva("Quantos casos voce vai digitar? ")
   leia(N)
   
   para i de 1 ate N faca
      escreva("Entre com o numerador: ")
      leia(numerador)
      escreva("Entre com o denominador: ")
      leia(denominador)
      
      se denominador = 0 entao
         escreval("DIVISAO IMPOSSIVEL")
      senao
         resultado <- numerador * 1.0 / denominador
         escreval("DIVISAO = ", resultado:4:2)
      fimse
   fimpara

Fimalgoritmo