Algoritmo "abaixo_da_media"

Var
   qtdElementos : inteiro
   soma : real
   i : inteiro
   elementos : vetor [0..9] de real
   media : real
   
Inicio
   escreva("Quantos elementos vai ter o vetor? ")
   leia(qtdElementos)
   
   enquanto (qtdElementos <= 0) ou (qtdElementos > 10) faca
      escreva("Quantidade invalida! Digite uma quantidade entre 1 e 10: ")
      leia(qtdElementos)
   fimenquanto
   
   soma <- 0
   
   para i de 0 ate qtdElementos - 1 faca
      escreva("Digite um numero: ")
      leia(elementos[i])
      soma <- soma + elementos[i]
   fimpara
   
   media <- soma / qtdElementos

   escreval
   escreval("MEDIA DO VETOR = ", media:5:3)
   
   escreval("ELEMENTOS ABAIXO DA MEDIA:")
   para i de 0 ate qtdElementos - 1 faca
      se elementos[i] < media entao
         escreval(elementos[i]:3:1)
      fimse
   fimpara
   
Fimalgoritmo