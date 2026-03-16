Algoritmo "pares_consecutivos"

Var
   x : inteiro
   soma : inteiro
   numeroDePares : inteiro
   contador : inteiro
Inicio
   escreva("Digite um numero inteiro: ")
   leia(x)

   enquanto x <> 0 faca
      se x % 2 <> 0 entao
         x <- x + 1
      fimse
   
      soma <- 0
      contador <- 1
      numeroDePares <- 5
      
      enquanto contador <= numeroDePares faca
         soma <- soma + x
         x <- x + 2
         contador <- contador + 1
      fimenquanto
      
      escreval("SOMA = ", soma)
      
      escreva("Digite um numero inteiro: ")
      leia(x)
      
   fimenquanto
Fimalgoritmo