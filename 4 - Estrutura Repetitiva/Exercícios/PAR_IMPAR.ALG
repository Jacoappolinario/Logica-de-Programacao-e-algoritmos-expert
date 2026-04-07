Algoritmo "par_impar"

Var
   N : inteiro
   i : inteiro
   numero: inteiro

Inicio
   escreva("Quantos numeros voce vai digitar? ")
   leia(N)

   para i de 1 ate N faca
      escreva("Digite um numero: ")
      leia(numero)

      se numero = 0 entao
         escreval("NULO")
      senao
         se (numero % 2 = 0) entao
            se numero > 0 entao
               escreval("PAR POSITIVO")
            senao
               escreval("PAR NEGATIVO")
            fimse
         senao
            se numero > 0 entao
               escreval("IMPAR POSITIVO")
            senao
               escreval("IMPAR NEGATIVO")
            fimse
         fimse
      fimse
   fimpara

Fimalgoritmo