Algoritmo "soma_impares"

Var
   x : inteiro
   y : inteiro
   aux : inteiro
   soma : inteiro
   i : inteiro
   
Inicio
   escreval("Digite dois numeros: ")
   leia(x)
   leia(y)
   
   se x > y entao
      aux <- x
      x <- y
      y <- aux
   fimse
   
   soma <- 0
   
   para i de x + 1 ate y - 1 faca
      se (i % 2 <> 0) entao
         soma <- soma + i
      fimse
   fimpara
   
   escreval("SOMA DOS IMPARES = ", soma)

Fimalgoritmo