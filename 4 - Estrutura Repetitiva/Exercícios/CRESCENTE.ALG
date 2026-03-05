Algoritmo "crescente"

Var
   x : inteiro
   y : inteiro
Inicio
   escreval("Digite dois numeros: ")
   leia(x)
   leia(y)
   
   enquanto x <> y faca
      se x > y então
         escreval("DECRESCENTE!")
      senao
         escreval("CRESCENTE!")
      fimse
      
      escreval("Digite outros dois numeros: ")
      leia(x)
      leia(y)
   fimenquanto
Fimalgoritmo