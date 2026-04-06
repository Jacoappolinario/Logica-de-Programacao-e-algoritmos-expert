Algoritmo "dentro_fora"

Var
   N : inteiro
   i : inteiro
   X : inteiro
   quantidadeDentro : inteiro
   quantidadeFora : inteiro
   
Inicio
   escreva("Quantos numeros voce vai digitar? ")
   leia(N)
   
   quantidadeDentro <- 0
   quantidadeFora <- 0
   
   para i de 1 ate N faca
      escreva("Digite um nunmero: ")
      leia(X)
      
      se (x >= 10) e (x <= 20) entao
         quantidadeDentro <- quantidadeDentro + 1
      senao
         quantidadeFora <- quantidadeFora + 1
      fimse
   fimpara
   
   escreval(quantidadeDentro, " DENTRO")
   escreval(quantidadeFora, " FORA")

Fimalgoritmo