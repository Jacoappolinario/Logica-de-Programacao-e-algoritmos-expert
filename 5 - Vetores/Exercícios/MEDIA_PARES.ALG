Algoritmo "media_pares"

Var
   qtdElementos : inteiro
   i : inteiro
   somaPares : inteiro
   qtdPares : inteiro
   elementos : vetor [0..9] de inteiro
   mediaPares : real
   
Inicio
   escreva("Quantos elementos vai ter o vetor? ")
   leia(qtdElementos)
   
   enquanto (qtdElementos <= 0) ou (qtdElementos > 10) faca
      escreva("Quantidade invalida! Digite um quantidade entre 1 e 10: ")
      leia(qtdElementos)
   fimenquanto
   
   somaPares <- 0
   qtdPares <- 0
   
   para i de 0 ate qtdElementos - 1 faca
      escreva("Digite um numero: ")
      leia(elementos[i])
      
      se elementos[i] % 2 = 0 entao
         somaPares <- somaPares + elementos[i]
         qtdPares <- qtdPares + 1
      fimse
   fimpara
   
   se qtdPares > 0 entao
      mediaPares <- somaPares / qtdPares
      escreval("MEDIA DOS PARES = ", mediaPares:3:1)
   senao
      escreval("NENHUM NUMERO PAR")
   fimse

Fimalgoritmo